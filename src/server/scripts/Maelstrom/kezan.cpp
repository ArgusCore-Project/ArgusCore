/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

// Kezan (map 648, zone 4737), the goblin starting zone. Most of the zone is world DB content (quests, phases, SmartAI);
// this file holds the vehicle and event parts of the main quest chain that SmartAI cannot express.

#include "ScriptMgr.h"
#include "Containers.h"
#include "CrossPartitionGuard.h"
#include "DB2Stores.h"
#include "DB2Structure.h"
#include "GameObject.h"
#include "GameTime.h"
#include "MotionMaster.h"
#include "MoveSplineInit.h"
#include "ObjectAccessor.h"
#include "PhasingHandler.h"
#include "Player.h"
#include "ScriptedCreature.h"
#include "ScriptedEscortAI.h"
#include "SpellInfo.h"
#include "SpellScript.h"
#include "TaskScheduler.h"
#include "TemporarySummon.h"
#include "Vehicle.h"
#include "World.h"

#include <algorithm>
#include <array>
#include <list>
#include <vector>

namespace
{
// Map Partitioning: `action(a, b)` runs at once when this thread may touch both objects, otherwise at the serial barrier
// with both found again by GUID (dropped if either has left the world by then). The action captures values only.
template <typename Action>
void DoWithPair(WorldObject* a, WorldObject* b, Action action)
{
    if (!Trinity::MapPartitioning::GuardAndDeferCrossPartitionPair(a->GetMap(), a, b, false, action))
        action(a, b);
}

// `caster` casts `spellId` at `target`, on the thread that may touch both
void CastAt(Unit* caster, Unit* target, uint32 spellId)
{
    DoWithPair(caster, target, [spellId](WorldObject* self, WorldObject* other)
    {
        self->ToUnit()->CastSpell(other->ToUnit(), spellId, true);
    });
}

// A creature of `entry` near `searcher` that `owner` summoned
Creature* FindSummonOf(WorldObject* searcher, uint32 entry, ObjectGuid const& owner, float range)
{
    std::list<Creature*> creatures;
    searcher->GetCreatureListWithEntryInGrid(creatures, entry, range);
    for (Creature* creature : creatures)
        if (TempSummon* summon = creature->ToTempSummon())
            if (summon->GetSummonerGUID() == owner)
                return creature;
    return nullptr;
}

// The first player sitting in `vehicle`
Player* GetPlayerPassenger(Unit* vehicle)
{
    if (Vehicle* kit = vehicle->GetVehicleKit())
        for (auto const& [seatId, seat] : kit->Seats)
            if (seat.Passenger.Guid.IsPlayer())
                return ObjectAccessor::GetPlayer(*vehicle, seat.Passenger.Guid);
    return nullptr;
}
}

/*######
## Rolling with my Homies (14071)
######*/

enum RollingWithMyHomies
{
    QUEST_ROLLING_WITH_MY_HOMIES            = 14071,
    QUEST_THE_NEW_YOU                       = 14109,
    QUEST_THE_NEW_YOU_FEMALE                = 14110,
    OBJECTIVE_IZZY_PICKED_UP                = 265516,
    OBJECTIVE_ACE_PICKED_UP                 = 265517,
    OBJECTIVE_GOBBER_PICKED_UP              = 265518,

    NPC_HOT_ROD                             = 34840,
    NPC_IZZY                                = 34890,
    NPC_ACE                                 = 34892,
    NPC_GOBBER                              = 34954,
    NPC_ACE_SUMMON                          = 34957,
    NPC_GOBBER_SUMMON                       = 34958,
    NPC_IZZY_SUMMON                         = 34959,

    SPELL_GENERIC_INVISIBILITY_DETECTION_1  = 49416,
    SPELL_GENERIC_INVISIBILITY_DETECTION_2  = 49417,
    SPELL_GENERIC_INVISIBILITY_DETECTION_3  = 60922,
    SPELL_SUMMON_ACE                        = 66597,
    SPELL_SUMMON_GOBBER                     = 66599,
    SPELL_SUMMON_IZZY                       = 66600,
    SPELL_RESUMMON_ACE                      = 66644,
    SPELL_RESUMMON_GOBBER                   = 66645,
    SPELL_RESUMMON_IZZY                     = 66646,
    SPELL_HOT_ROD_KNOCKBACK                 = 66301,

    // Client area triggers (radius 15, phase 378) around each homie; a sniff credits the pick up on entering them
    AREATRIGGER_ACE                         = 5497,
    AREATRIGGER_GOBBER                      = 5498,
    AREATRIGGER_IZZY                        = 5499,

    SOUND_HOT_ROD_RADIO                     = 23406
};

struct HomieData
{
    uint32 StaticEntry;
    uint32 SummonEntry;
    uint32 ObjectiveId;
    uint32 SummonSpell;
    uint32 ResummonSpell;
    uint32 DetectionSpell;
    uint32 AreaTriggerId;
    int8 Seat;
};

std::array<HomieData, 3> const Homies =
{ {
    { NPC_ACE,    NPC_ACE_SUMMON,    OBJECTIVE_ACE_PICKED_UP,    SPELL_SUMMON_ACE,    SPELL_RESUMMON_ACE,
      SPELL_GENERIC_INVISIBILITY_DETECTION_1, AREATRIGGER_ACE, 1 },
    { NPC_GOBBER, NPC_GOBBER_SUMMON, OBJECTIVE_GOBBER_PICKED_UP, SPELL_SUMMON_GOBBER, SPELL_RESUMMON_GOBBER,
      SPELL_GENERIC_INVISIBILITY_DETECTION_2, AREATRIGGER_GOBBER, 2 },
    { NPC_IZZY,   NPC_IZZY_SUMMON,   OBJECTIVE_IZZY_PICKED_UP,   SPELL_SUMMON_IZZY,   SPELL_RESUMMON_IZZY,
      SPELL_GENERIC_INVISIBILITY_DETECTION_3, AREATRIGGER_IZZY, 3 }
} };

// As on a retail sniff (12.1.7.71586): the homies ride along until The New You is handed in, then they are gone for good
bool HasDoneTheNewYou(Player const* player)
{
    return player->GetQuestStatus(QUEST_THE_NEW_YOU) == QUEST_STATUS_REWARDED
        || player->GetQuestStatus(QUEST_THE_NEW_YOU_FEMALE) == QUEST_STATUS_REWARDED;
}

bool HomiesRideAlong(Player const* player)
{
    return player->GetQuestStatus(QUEST_ROLLING_WITH_MY_HOMIES) == QUEST_STATUS_REWARDED && !HasDoneTheNewYou(player);
}

HomieData const* GetHomieBySummon(uint32 summonEntry)
{
    for (HomieData const& homie : Homies)
        if (homie.SummonEntry == summonEntry)
            return &homie;
    return nullptr;
}

void RemountMookDisguise(Player* player);

// 34840 - Hot Rod (summoned and boarded through the Keys to the Hot Rod, 66393)
struct npc_kezan_hot_rod : public ScriptedAI
{
    npc_kezan_hot_rod(Creature* creature) : ScriptedAI(creature) { }

    void OnCharmed(bool /*isNew*/) override { }

    void PassengerBoarded(Unit* passenger, int8 /*seatId*/, bool apply) override
    {
        Player* player = passenger->ToPlayer();
        if (!player)
            return;

        // Getting in or out of the car drops the Mook Disguise off the player: put it back on at once
        RemountMookDisguise(player);

        if (!apply)
        {
            // The homies get out with the driver
            _driverGuid.Clear();
            for (HomieData const& homie : Homies)
                if (Creature* summon = FindSummonOf(me, homie.SummonEntry, player->GetGUID(), 50.0f))
                    if (summon->GetVehicleBase() == me)
                        DoWithPair(me, summon, [](WorldObject* /*car*/, WorldObject* target)
                        {
                            target->ToCreature()->ExitVehicle();
                        });
            return;
        }

        _driverGuid = player->GetGUID();
        bool rideAlong = HomiesRideAlong(player);
        for (HomieData const& homie : Homies)
        {
            if (Creature* summon = FindSummonOf(me, homie.SummonEntry, player->GetGUID(), 50.0f))
            {
                if (!rideAlong && HasDoneTheNewYou(player))
                {
                    DoWithPair(me, summon, [](WorldObject* /*car*/, WorldObject* target)
                    {
                        target->ToCreature()->DespawnOrUnsummon();
                    });
                    continue;
                }

                // Picked up earlier: back into the car, on their own seat
                int8 seat = homie.Seat;
                DoWithPair(me, summon, [seat](WorldObject* car, WorldObject* target)
                {
                    target->ToCreature()->EnterVehicle(car->ToUnit(), seat);
                });
            }
            else if (rideAlong)
            {
                uint32 resummonSpell = homie.ResummonSpell;
                DoWithPair(me, player, [resummonSpell](WorldObject* /*car*/, WorldObject* target)
                {
                    target->ToPlayer()->CastSpell(target, resummonSpell, true);
                });
            }
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (_driverGuid.IsEmpty())
            return;

        // Kezan citizens in front of a moving car jump out of the way. A retail sniff casts the knockback ten times a
        // second for as long as the player drives (from a periodic aura the 7.3.5 data does not have); at 14 yards a
        // second a slower check lets the car drive through a citizen between two casts.
        if (_knockbackTimer <= diff)
        {
            if (me->isMoving())
                DoCastSelf(SPELL_HOT_ROD_KNOCKBACK, true);
            _knockbackTimer = HotRodKnockbackInterval;
        }
        else
            _knockbackTimer -= diff;
    }

private:
    static constexpr uint32 HotRodKnockbackInterval = 100;

    ObjectGuid _driverGuid;
    uint32 _knockbackTimer = HotRodKnockbackInterval;
};

// 66299 - Radio
class spell_kezan_hot_rod_radio : public SpellScript
{
    void HandleHit(SpellEffIndex /*effIndex*/)
    {
        if (Player* player = GetCaster()->GetCharmerOrOwnerPlayerOrPlayerItself())
            GetCaster()->PlayDistanceSound(SOUND_HOT_ROD_RADIO, player);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_kezan_hot_rod_radio::HandleHit, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

enum RobbingHoods
{
    QUEST_ROBBING_HOODS                     = 14121,
    NPC_HIRED_LOOTER                        = 35234,
    SPELL_ROBBING_HOODS_CREATE_STOLEN_LOOT  = 67041
};

// 66301 - Rolling with my Homies: Hot Rod - Knockback
// Robbing Hoods asks the player to "run over Hired Looters and get their Stolen Loot", and the client has the spell for it:
// Robbing Hoods: Create Stolen Loot (67041, create item 47530 on the looter's enemy). A Hired Looter the car hits while
// its driver is on the quest hands over its Stolen Loot and dies. Reconstructed: the retail sniff has no run-over (that
// player killed the looters with spells), so the moment of the hand-over and the looter dying are our choice.
class spell_kezan_hot_rod_knockback : public SpellScript
{
    void HandleHit(SpellEffIndex /*effIndex*/)
    {
        Creature* looter = GetHitCreature();
        if (!looter || looter->GetEntry() != NPC_HIRED_LOOTER || !looter->IsAlive())
            return;

        Player* driver = GetPlayerPassenger(GetCaster()->ToUnit());
        if (!driver || driver->GetQuestStatus(QUEST_ROBBING_HOODS) != QUEST_STATUS_INCOMPLETE)
            return;

        DoWithPair(looter, driver, [](WorldObject* self, WorldObject* other)
        {
            Unit* looter = self->ToUnit();
            if (!looter->IsAlive())
                return;
            looter->CastSpell(other->ToUnit(), SPELL_ROBBING_HOODS_CREATE_STOLEN_LOOT, true);
            looter->KillSelf();
        });
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_kezan_hot_rod_knockback::HandleHit, EFFECT_0, SPELL_EFFECT_KNOCK_BACK);
    }
};

enum KajaCola
{
    SPELL_KAJA_COLA_BUFF                    = 70483,
    SPELL_KAJA_COLA_TOSS_EMPTY              = 70486,

    // The ideas a goblin yells after a Kaja'Cola: two blocks of broadcast texts. The five the retail sniff shows
    // (37334, 37341, 37350, 37356, 37422) all fall in them.
    BROADCAST_KAJA_COLA_IDEA_FIRST          = 37326,
    BROADCAST_KAJA_COLA_IDEA_LAST           = 37365,
    BROADCAST_KAJA_COLA_IDEA_2_FIRST        = 37413,
    BROADCAST_KAJA_COLA_IDEA_2_LAST         = 37429
};

// 70478 - Kaja'Cola (drunk from the Kaja'Cola item, 49884)
// On a retail sniff (12.1.7.71586) the drink gives the 10 min Kaja'Cola buff, tosses the empty can and the player yells
// a random idea.
class spell_kezan_kaja_cola : public AuraScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_KAJA_COLA_BUFF, SPELL_KAJA_COLA_TOSS_EMPTY });
    }

    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Unit* target = GetTarget();
        target->CastSpell(target, SPELL_KAJA_COLA_BUFF, true);
        target->CastSpell(target, SPELL_KAJA_COLA_TOSS_EMPTY, true);

        uint32 const firstBlock = BROADCAST_KAJA_COLA_IDEA_LAST - BROADCAST_KAJA_COLA_IDEA_FIRST + 1;
        uint32 const secondBlock = BROADCAST_KAJA_COLA_IDEA_2_LAST - BROADCAST_KAJA_COLA_IDEA_2_FIRST + 1;
        uint32 pick = urand(0, firstBlock + secondBlock - 1);
        uint32 textId = pick < firstBlock ? BROADCAST_KAJA_COLA_IDEA_FIRST + pick : BROADCAST_KAJA_COLA_IDEA_2_FIRST + pick - firstBlock;
        // Retail sends it as a monster yell from the player, not as a player's own yell
        target->Unit::Talk(textId, CHAT_MSG_MONSTER_YELL, sWorld->getFloatConfig(CONFIG_LISTEN_RANGE_YELL), target);
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(spell_kezan_kaja_cola::HandleApply, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
    }
};

// 5497 - Ace, 5498 - Gobber, 5499 - Izzy: the homie is picked up when the player drives the Hot Rod into the trigger
// around them. Runs from the area trigger packet handler, which never overlaps a map update, so no partition guard.
class at_kezan_homie_pick_up : public AreaTriggerScript
{
public:
    at_kezan_homie_pick_up() : AreaTriggerScript("at_kezan_homie_pick_up") { }

    bool OnTrigger(Player* player, AreaTriggerEntry const* areaTrigger) override
    {
        if (player->GetQuestStatus(QUEST_ROLLING_WITH_MY_HOMIES) != QUEST_STATUS_INCOMPLETE)
            return false;

        Unit* car = player->GetVehicleBase();
        if (!car || car->GetEntry() != NPC_HOT_ROD)
            return false;

        for (HomieData const& homie : Homies)
        {
            if (homie.AreaTriggerId != areaTrigger->ID)
                continue;

            if (player->IsQuestObjectiveComplete(QUEST_ROLLING_WITH_MY_HOMIES, homie.ObjectiveId)
                || FindSummonOf(player, homie.SummonEntry, player->GetGUID(), 50.0f))
                return true;

            player->RemoveAurasDueToSpell(homie.DetectionSpell);
            player->CastSpell(player, homie.SummonSpell, true);
            return true;
        }
        return false;
    }
};

// 34957 - Ace, 34958 - Gobber, 34959 - Izzy: the homie the player picked up, credits the pick up and gets in the car.
// As on a retail sniff (12.1.7.71586): each has a seat of its own (Ace 1, Gobber 2, Izzy 3) and, while seated, chatters
// with a random one-shot emote every few seconds (median 5 s). When the player gets out they get out too, follow the
// player and fight the player's target; back in the car they are passive again.
std::array<Emote, 13> const HomieChatterEmotes =
{ {
    EMOTE_ONESHOT_YES, EMOTE_ONESHOT_TALK, EMOTE_ONESHOT_LAUGH, EMOTE_ONESHOT_POINT, EMOTE_ONESHOT_NO, EMOTE_ONESHOT_QUESTION,
    EMOTE_ONESHOT_EXCLAMATION, EMOTE_ONESHOT_DANCE, EMOTE_ONESHOT_SPELL_CAST_OMNI, EMOTE_ONESHOT_WAVE, EMOTE_ONESHOT_DODGE,
    EMOTE_ONESHOT_BEG, EMOTE_ONESHOT_ROAR
} };

struct npc_kezan_homie_summon : public ScriptedAI
{
    npc_kezan_homie_summon(Creature* creature) : ScriptedAI(creature) { }

    void IsSummonedBy(WorldObject* summoner) override
    {
        Player* player = summoner->ToPlayer();
        if (!player)
            return;

        _ownerGuid = player->GetGUID();
        me->SetReactState(REACT_PASSIVE);

        uint32 entry = me->GetEntry();
        DoWithPair(me, player, [entry](WorldObject* /*self*/, WorldObject* target)
        {
            Player* player = target->ToPlayer();
            if (player->GetQuestStatus(QUEST_ROLLING_WITH_MY_HOMIES) == QUEST_STATUS_INCOMPLETE)
                player->KilledMonsterCredit(entry);
        });

        HomieData const* homie = GetHomieBySummon(entry);
        if (!homie)
            return;

        Unit* car = player->GetVehicleBase();
        if (car && car->GetEntry() == NPC_HOT_ROD)
        {
            int8 seat = homie->Seat;
            DoWithPair(me, car, [seat](WorldObject* self, WorldObject* target)
            {
                self->ToCreature()->EnterVehicle(target->ToUnit(), seat);
            });
            return;
        }

        // Summoned again outside the car (after Necessary Roughness and as Fourth and Goal starts): walk with the player
        DoWithPair(me, player, [](WorldObject* self, WorldObject* target)
        {
            Creature* homie = self->ToCreature();
            homie->GetMotionMaster()->MoveFollow(target->ToUnit(), PET_FOLLOW_DIST, homie->GetFollowAngle());
        });
    }

    void UpdateAI(uint32 diff) override
    {
        bool seated = me->GetVehicleBase() != nullptr;
        if (seated != _seated)
        {
            _seated = seated;
            if (seated)
                GotIn();
            else
                GotOut();
        }

        if (_seated)
        {
            if (_chatterTimer <= diff)
            {
                me->HandleEmoteCommand(Trinity::Containers::SelectRandomContainerElement(HomieChatterEmotes));
                _chatterTimer = urand(3000, 7000);
            }
            else
                _chatterTimer -= diff;
            return;
        }

        // Out of the car: help the player
        if (!me->GetVictim())
            if (Player* owner = ObjectAccessor::GetPlayer(*me, _ownerGuid))
                if (Unit* victim = owner->GetVictim())
                    if (me->IsValidAttackTarget(victim))
                    {
                        // On a retail sniff (12.1.7.71586) one homie calls out as the player takes on a deadbeat (three of
                        // four fights). The chance per homie is our choice: the sniff shows one line per fight at most.
                        if (victim->GetEntry() != _lastVictimEntry)
                        {
                            _lastVictimEntry = victim->GetEntry();
                            if (roll_chance_i(33))
                                Talk(SAY_HOMIE_FIGHT, owner);
                        }

                        DoWithPair(me, victim, [](WorldObject* self, WorldObject* target)
                        {
                            if (!self->ToCreature()->GetVictim())
                                self->ToCreature()->AI()->AttackStart(target->ToUnit());
                        });
                    }

        UpdateVictim();
    }

private:
    void GotIn()
    {
        me->SetReactState(REACT_PASSIVE);
        _chatterTimer = urand(3000, 7000);
        if (Unit* victim = me->GetVictim())
            DoWithPair(me, victim, [](WorldObject* self, WorldObject* /*target*/)
            {
                self->ToCreature()->AttackStop();
            });
    }

    void GotOut()
    {
        me->SetReactState(REACT_AGGRESSIVE);
        if (Player* owner = ObjectAccessor::GetPlayer(*me, _ownerGuid))
            DoWithPair(me, owner, [](WorldObject* self, WorldObject* target)
            {
                Creature* homie = self->ToCreature();
                homie->GetMotionMaster()->MoveFollow(target->ToUnit(), PET_FOLLOW_DIST, homie->GetFollowAngle());
            });
    }

    static constexpr uint8 SAY_HOMIE_FIGHT = 1;

    ObjectGuid _ownerGuid;
    bool _seated = false;
    uint32 _chatterTimer = 0;
    uint32 _lastVictimEntry = 0;
};

/*######
## Life of the Party (14113, 14153)
######*/

enum LifeOfTheParty
{
    QUEST_LIFE_OF_THE_PARTY_MALE    = 14113,
    QUEST_LIFE_OF_THE_PARTY_FEMALE  = 14153,

    NPC_PARTYGOER_CREDIT            = 35175,
    NPC_PARTYGOER_OTHER             = 35186,

    SPELL_HAPPY_PARTYGOER           = 66916,
    SPELL_COSMETIC_STUN             = 46957,
    SPELL_COSMETIC_DRUNKEN          = 55664,
    SPELL_FIREWORKS_BLUE            = 66917,
    SPELL_FIREWORKS_GREEN           = 66918,
    SPELL_FIREWORKS_RED             = 66919,
    SPELL_SUMMON_DISCO_BALL         = 66930,
    SPELL_SUMMON_BUCKET             = 66931,
    SPELL_VOMIT                     = 43391,
    SPELL_PC_BUBBLY                 = 75122,
    SPELL_PC_DANCE                  = 75123,
    SPELL_PC_HORS_DOEUVRES          = 75124,

    SPELL_DRINK                     = 66909,
    SPELL_BUCKET                    = 66910,
    SPELL_DANCE                     = 66911,
    SPELL_FIREWORKS                 = 66912,
    SPELL_FOOD                      = 66913,

    SPELL_NEED_DRINK                = 75042,
    SPELL_NEED_BUCKET               = 75044,
    SPELL_NEED_DANCE                = 75046,
    SPELL_NEED_FIREWORKS            = 75048,
    SPELL_NEED_FOOD                 = 75050,

    TALK_NEED_DANCE                 = 0,
    TALK_NEED_BUCKET                = 1,
    TALK_NEED_DRINK                 = 2,
    TALK_NEED_FIREWORKS             = 3,
    TALK_NEED_FOOD                  = 4,
    TALK_DRINK                      = 5,
    TALK_BUCKET                     = 6,
    TALK_DANCE                      = 7,
    TALK_FIREWORKS                  = 8,
    TALK_FOOD                       = 9,

    ITEM_PARTYGOER_DRUMSTICK        = 2202,
    ITEM_PARTYGOER_GLASS            = 2718,
    ITEM_PARTYGOER_FIREWORK         = 9701
};

// As on a retail sniff (12.1.7.71586): while waiting each need has its own animation and held item (a glass for bubbly,
// a drumstick for hors d'oeuvres, a firework to cheer with; dancing empty-handed; the one who needs a bucket stands dazed
// and drunk). Once happy, the partygoer keeps it
// for about 4 s and then stops; a served one casts its thank-you spell on the player (bubbly, dance, hors d'oeuvres),
// and the one handed a bucket throws up into it, stunned, for those 4 s.
struct PartygoerNeed
{
    uint32 FixSpell;
    uint32 NeedAura;
    uint8 NeedTalk;
    uint8 ThanksTalk;
    Emote NeedEmoteState;
    uint32 HeldItem;
    uint32 ThanksSpell;
    SpellCustomErrors WrongButtonError;
};

std::array<PartygoerNeed, 5> const PartygoerNeeds =
{ {
    { SPELL_DRINK, SPELL_NEED_DRINK, TALK_NEED_DRINK, TALK_DRINK,
        EMOTE_STATE_EAT_NO_SHEATHE, ITEM_PARTYGOER_GLASS, SPELL_PC_BUBBLY, SPELL_CUSTOM_ERROR_PARTYGOER_MORE_BUBBLY },
    { SPELL_BUCKET, SPELL_NEED_BUCKET, TALK_NEED_BUCKET, TALK_BUCKET,
        EMOTE_ONESHOT_NONE, 0, 0, SPELL_CUSTOM_ERROR_PARTYGOER_NEED_BUCKET },
    { SPELL_DANCE, SPELL_NEED_DANCE, TALK_NEED_DANCE, TALK_DANCE,
        EMOTE_STATE_DANCE, 0, SPELL_PC_DANCE, SPELL_CUSTOM_ERROR_PARTYGOER_WANT_TO_DANCE },
    { SPELL_FIREWORKS, SPELL_NEED_FIREWORKS, TALK_NEED_FIREWORKS, TALK_FIREWORKS,
        EMOTE_STATE_READY1H, ITEM_PARTYGOER_FIREWORK, 0, SPELL_CUSTOM_ERROR_PARTYGOER_WANT_FIREWORKS },
    { SPELL_FOOD, SPELL_NEED_FOOD, TALK_NEED_FOOD, TALK_FOOD,
        EMOTE_STATE_EAT_NO_SHEATHE, ITEM_PARTYGOER_DRUMSTICK, SPELL_PC_HORS_DOEUVRES, SPELL_CUSTOM_ERROR_PARTYGOER_WANT_APPETIZER }
} };

// 35175, 35186 - Kezan Partygoer: wants one of five things; the party ensemble's matching button makes it happy for a
// while. A spawn starts with the need its spawn data gives it (the aura it already carries), later ones are random.
struct npc_kezan_partygoer : public ScriptedAI
{
    npc_kezan_partygoer(Creature* creature) : ScriptedAI(creature) { }

    void Reset() override
    {
        _scheduler.CancelAll();
        ApplyNeed(true);
    }

    void ApplyNeed(bool keepSpawnNeed = false)
    {
        me->RemoveAurasDueToSpell(SPELL_HAPPY_PARTYGOER);

        Optional<uint8> spawnNeed;
        for (uint8 i = 0; i < PartygoerNeeds.size(); ++i)
        {
            if (!me->HasAura(PartygoerNeeds[i].NeedAura))
                continue;

            // Only one need at a time: keep the first one found and drop any other
            if (keepSpawnNeed && !spawnNeed)
                spawnNeed = i;
            else
                me->RemoveAurasDueToSpell(PartygoerNeeds[i].NeedAura);
        }

        _need = spawnNeed ? *spawnNeed : uint8(urand(0, PartygoerNeeds.size() - 1));
        PartygoerNeed const& need = PartygoerNeeds[_need];
        if (!me->HasAura(need.NeedAura))
            DoCastSelf(need.NeedAura, true);
        me->SetEmoteState(need.NeedEmoteState);
        me->SetVirtualItem(0, need.HeldItem);
        if (need.NeedAura == SPELL_NEED_BUCKET)
        {
            DoCastSelf(SPELL_COSMETIC_STUN, true);
            DoCastSelf(SPELL_COSMETIC_DRUNKEN, true);
        }

        _scheduler.Schedule(10s, 120s, [this](TaskContext context)
        {
            Talk(PartygoerNeeds[_need].NeedTalk);
            context.Repeat(10s, 120s);
        });
    }

    void SpellHit(WorldObject* caster, SpellInfo const* spellInfo) override
    {
        if (me->HasAura(SPELL_HAPPY_PARTYGOER))
            return;

        PartygoerNeed const& need = PartygoerNeeds[_need];
        if (spellInfo->Id != need.FixSpell)
            return;

        Player* player = caster->ToPlayer();
        if (!player || (player->GetQuestStatus(QUEST_LIFE_OF_THE_PARTY_MALE) != QUEST_STATUS_INCOMPLETE
            && player->GetQuestStatus(QUEST_LIFE_OF_THE_PARTY_FEMALE) != QUEST_STATUS_INCOMPLETE))
            return;

        _scheduler.CancelAll();
        me->RemoveAurasDueToSpell(need.NeedAura);
        me->RemoveAurasDueToSpell(SPELL_COSMETIC_STUN);
        me->RemoveAurasDueToSpell(SPELL_COSMETIC_DRUNKEN);
        Talk(need.ThanksTalk, player);
        DoCastSelf(SPELL_HAPPY_PARTYGOER, true);

        if (spellInfo->Id == SPELL_BUCKET)
        {
            me->SetEmoteState(EMOTE_STATE_STUN);
            DoCastSelf(SPELL_SUMMON_BUCKET, true);
            DoCastSelf(SPELL_VOMIT, true);
        }
        else if (spellInfo->Id == SPELL_DANCE)
            DoCastSelf(SPELL_SUMMON_DISCO_BALL, true);

        uint32 thanksSpell = need.ThanksSpell;
        DoWithPair(me, player, [thanksSpell](WorldObject* self, WorldObject* target)
        {
            if (thanksSpell)
                self->ToCreature()->CastSpell(target, thanksSpell, true);
            target->ToPlayer()->KilledMonsterCredit(NPC_PARTYGOER_CREDIT);
        });

        _scheduler.Schedule(4s, [this](TaskContext /*context*/)
        {
            me->SetEmoteState(EMOTE_ONESHOT_NONE);
        });

        _scheduler.Schedule(30s, [this](TaskContext /*context*/)
        {
            ApplyNeed();
        });
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
    }

private:
    TaskScheduler _scheduler;
    uint8 _need = 0;
};

enum PiratePartyCrasher
{
    NPC_PIRATE_PARTY_CRASHER        = 35200,
    NPC_PANICKED_PARTYGOER          = 35202,
    NPC_KTC_WAITER                  = 48805,
    NPC_KTC_WAITRESS                = 48806,
    SPELL_SWASHBUCKLING_SLICE       = 75361,
    SAY_PIRATE_AGGRO                = 0
};

// 35200 - Pirate Party Crasher: as on a retail sniff (12.1.7.71586), the pirates fight the guests (partygoers 35202,
// waiters 48805 and waitresses 48806), who fight back, hitting them with Swashbuckling Slice every 12-20 s (median 14 s).
// Two run a loop round the party (their waypoint path; they fight no one). The ones at the entrance keep coming: each runs
// in through the door along one of the retail routes, vanishes in the party and comes back later. None of them aggro
// on players; they only fight a player who attacks them.
struct npc_kezan_pirate_party_crasher : public ScriptedAI
{
    npc_kezan_pirate_party_crasher(Creature* creature) : ScriptedAI(creature) { }

    static constexpr float GuestSearchRange = 8.0f;
    static constexpr float EntranceMinX = -8420.0f;
    static constexpr uint32 PointRouteBase = 1;

    void JustAppeared() override
    {
        _scheduler.CancelAll();
        _aggroTalked = false;
        _route = nullptr;
        if (IsRunner())
            return;

        if (me->GetHomePosition().GetPositionX() > EntranceMinX)
        {
            // Retail: one arrives every 10-50 s; stagger them so they do not all run in together
            me->SetVisible(false);
            _route = &Trinity::Containers::SelectRandomContainerElement(EntranceRoutes);
            _scheduler.Schedule(5s, 60s, [this](TaskContext /*context*/)
            {
                me->SetVisible(true);
                me->SetWalk(false);
                MoveToRoutePoint(0);
            });
            return;
        }

        ScheduleGuestSearch();
    }

    void MoveToRoutePoint(uint32 index)
    {
        Position dest = (*_route)[index];
        dest.m_positionX += frand(-2.0f, 2.0f);
        dest.m_positionY += frand(-2.0f, 2.0f);
        me->GetMotionMaster()->MovePoint(PointRouteBase + index, dest);
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type != POINT_MOTION_TYPE || !_route || id < PointRouteBase)
            return;

        uint32 next = id - PointRouteBase + 1;
        if (next < _route->size())
        {
            MoveToRoutePoint(next);
            return;
        }

        // Route done, in the middle of the party: vanish and come back from the entrance later (our choice: 30-60 s)
        _route = nullptr;
        me->DespawnOrUnsummon(500ms, Seconds(urand(30, 60)));
    }

    bool IsRunner() const { return me->GetDefaultMovementType() == WAYPOINT_MOTION_TYPE; }

    // No aggro by sight: the guests are picked through the guest search, players only when they attack
    void MoveInLineOfSight(Unit* /*who*/) override { }

    void ScheduleGuestSearch()
    {
        _scheduler.Schedule(1s, 3s, [this](TaskContext context)
        {
            if (!me->IsInCombat())
                if (Creature* guest = FindGuest(GuestSearchRange, false))
                    DoWithPair(me, guest, [](WorldObject* self, WorldObject* target)
                    {
                        self->ToCreature()->AI()->AttackStart(target->ToUnit());
                    });
            context.Repeat(1s, 3s);
        });
    }

    Creature* FindGuest(float range, bool randomPick) const
    {
        std::vector<Creature*> candidates;
        Creature* best = nullptr;
        float bestDist = range;
        for (uint32 entry : { uint32(NPC_PANICKED_PARTYGOER), uint32(NPC_KTC_WAITER), uint32(NPC_KTC_WAITRESS) })
        {
            std::list<Creature*> guests;
            me->GetCreatureListWithEntryInGrid(guests, entry, range);
            for (Creature* guest : guests)
            {
                if (!guest->IsAlive() || !me->IsValidAttackTarget(guest))
                    continue;
                candidates.push_back(guest);
                float dist = me->GetDistance(guest);
                if (dist < bestDist)
                {
                    bestDist = dist;
                    best = guest;
                }
            }
        }
        if (randomPick && !candidates.empty())
            return Trinity::Containers::SelectRandomContainerElement(candidates);
        return best;
    }

    void JustEngagedWith(Unit* who) override
    {
        if (!_aggroTalked && who->GetTypeId() == TYPEID_PLAYER)
        {
            Talk(SAY_PIRATE_AGGRO, who);
            _aggroTalked = true;
        }

        _combatScheduler.CancelAll();
        _combatScheduler.Schedule(3s, 8s, [this](TaskContext context)
        {
            DoCastVictim(SPELL_SWASHBUCKLING_SLICE);
            context.Repeat(12s, 20s);
        });
    }

    void EnterEvadeMode(EvadeReason why) override
    {
        _combatScheduler.CancelAll();
        ScriptedAI::EnterEvadeMode(why);
        // An entrance pirate pulled off its route: vanish and come back later rather than walk back to the entrance
        if (me->GetHomePosition().GetPositionX() > EntranceMinX && !IsRunner())
            me->DespawnOrUnsummon(2s, Seconds(urand(30, 60)));
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
        if (!UpdateVictim())
            return;

        _combatScheduler.Update(diff);
    }

private:
    // Retail routes (sniff) from the entrance through the door into the party
    using Route = std::vector<Position>;
    static inline std::array<Route, 3> const EntranceRoutes =
    { {
        { { -8381.6f, 1346.9f, 102.1f }, { -8411.4f, 1335.4f, 102.3f }, { -8444.9f, 1325.3f, 101.7f }, { -8453.9f, 1354.7f, 102.0f },
          { -8473.7f, 1381.1f, 101.8f }, { -8508.2f, 1377.3f, 101.8f } },
        { { -8381.6f, 1346.9f, 102.1f }, { -8411.4f, 1335.4f, 102.3f }, { -8435.7f, 1328.9f, 101.8f }, { -8458.8f, 1313.4f, 101.8f },
          { -8482.9f, 1309.0f, 101.8f } },
        { { -8381.6f, 1346.9f, 102.1f }, { -8411.2f, 1333.3f, 102.3f }, { -8443.4f, 1329.4f, 101.8f }, { -8462.5f, 1366.3f, 101.8f },
          { -8482.8f, 1382.5f, 101.8f } }
    } };

    Route const* _route = nullptr;

    TaskScheduler _scheduler;
    TaskScheduler _combatScheduler;
    bool _aggroTalked = false;
};

// 35185 - Kezan Partygoer (in the KTC Headquarters pool): as on a retail sniff (12.1.7.71586), the swimmers keep
// swimming about the pool at one depth (z 98.9), at walking speed, about 6 yd at a time with hardly a pause. They move
// in straight lines inside the pool's bounds, as no ground path leads through the water.
struct npc_kezan_pool_partygoer : public ScriptedAI
{
    npc_kezan_pool_partygoer(Creature* creature) : ScriptedAI(creature) { }

    static constexpr float PoolMinX = -8496.0f;
    static constexpr float PoolMaxX = -8469.0f;
    static constexpr float PoolMinY = 1329.0f;
    static constexpr float PoolMaxY = 1360.0f;
    static constexpr float SwimZ = 98.9f;
    static constexpr uint32 PointSwim = 1;

    void JustAppeared() override
    {
        me->SetWalk(true);
        _scheduler.Schedule(500ms, 2s, [this](TaskContext /*context*/)
        {
            SwimOn();
        });
    }

    void SwimOn()
    {
        Position dest = me->GetPosition();
        float dist = frand(3.0f, 10.0f);
        float angle = frand(0.0f, 2.0f * float(M_PI));
        float x = std::clamp(dest.GetPositionX() + dist * std::cos(angle), PoolMinX, PoolMaxX);
        float y = std::clamp(dest.GetPositionY() + dist * std::sin(angle), PoolMinY, PoolMaxY);
        me->GetMotionMaster()->MovePoint(PointSwim, x, y, SwimZ, false);
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type != POINT_MOTION_TYPE || id != PointSwim)
            return;

        _scheduler.Schedule(100ms, 1500ms, [this](TaskContext /*context*/)
        {
            SwimOn();
        });
    }

    bool OnGossipHello(Player* /*player*/) override
    {
        me->HandleEmoteCommand(Trinity::Containers::SelectRandomContainerElement(PoolPartygoerGossipEmotes));
        return false;
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
    }

private:
    static constexpr std::array<Emote, 4> PoolPartygoerGossipEmotes =
        { EMOTE_ONESHOT_TALK, EMOTE_ONESHOT_WAVE, EMOTE_ONESHOT_EXCLAMATION, EMOTE_ONESHOT_QUESTION };

    TaskScheduler _scheduler;
};

// 35202 - Kezan Partygoer (Pirate Party Crashers), 35236 - Kezan Partygoer (the party on fire): as on a retail sniff
// (12.1.7.71586), the guests keep running about in panic within about 8 yd, with a new short dash every second or so
// (35202 median 0.8 s, 35236 0.5 s). 35202 cowers through its emote state; 35236 through its cower aura (78087).
struct npc_kezan_panicked_partygoer : public ScriptedAI
{
    static constexpr uint32 NPC_PANICKED_PARTYGOER_PIRATES = 35202;

    npc_kezan_panicked_partygoer(Creature* creature) : ScriptedAI(creature) { }

    static constexpr float PanicRadius = 8.0f;

    void JustAppeared() override
    {
        if (me->GetEntry() == NPC_PANICKED_PARTYGOER_PIRATES)
            me->SetEmoteState(EMOTE_STATE_COWER);
        me->SetWalk(false);
        _scheduler.Schedule(500ms, 1500ms, [this](TaskContext context)
        {
            if (!me->IsInCombat())
            {
                Position dest = me->GetHomePosition();
                me->MovePosition(dest, frand(0.0f, PanicRadius), frand(0.0f, 2.0f * float(M_PI)));
                me->GetMotionMaster()->MovePoint(0, dest);
            }
            context.Repeat(600ms, 1200ms);
        });
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
        UpdateVictim();
    }

private:
    TaskScheduler _scheduler;
};

// 66909 - Bubbly, 66910 - Bucket, 66911 - Dance, 66912 - Fireworks, 66913 - Hors D'oeuvres
// As on a retail sniff (12.1.7.71586): the button only works on a partygoer that wants exactly that. Any other wish
// names what the partygoer wants instead; no partygoer, one that is already happy, or a guest who wants nothing says
// "This goblin is all partied out!".
class spell_kezan_life_of_the_party_serve : public SpellScript
{
    SpellCastResult CheckCast()
    {
        Unit* target = GetExplTargetUnit();
        Creature* partygoer = target ? target->ToCreature() : nullptr;
        if (partygoer && (partygoer->GetEntry() == NPC_PARTYGOER_CREDIT || partygoer->GetEntry() == NPC_PARTYGOER_OTHER)
            && !partygoer->HasAura(SPELL_HAPPY_PARTYGOER))
        {
            for (PartygoerNeed const& need : PartygoerNeeds)
            {
                if (!partygoer->HasAura(need.NeedAura))
                    continue;

                if (need.FixSpell == GetSpellInfo()->Id)
                    return SPELL_CAST_OK;

                SetCustomCastResultMessage(need.WrongButtonError);
                return SPELL_FAILED_CUSTOM_ERROR;
            }
        }

        SetCustomCastResultMessage(SPELL_CUSTOM_ERROR_GOBLIN_IS_PARTIED_OUT);
        return SPELL_FAILED_CUSTOM_ERROR;
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_kezan_life_of_the_party_serve::CheckCast);
    }
};

// 66912 - Fireworks
class spell_kezan_fireworks : public SpellScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_FIREWORKS_BLUE, SPELL_FIREWORKS_GREEN, SPELL_FIREWORKS_RED });
    }

    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        GetCaster()->CastSpell(GetCaster(), RAND(SPELL_FIREWORKS_BLUE, SPELL_FIREWORKS_GREEN, SPELL_FIREWORKS_RED), true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_kezan_fireworks::HandleScript, EFFECT_1, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

/*######
## The Uninvited Guest (14116): the first fiery boulder of A Bazillion Macaroons?!
######*/

enum BazillionMacaroons
{
    SPELL_SUMMON_FIERY_BOULDER_CASTER   = 70473,
    SPELL_FIERY_BOULDER_FIRST           = 70472
};

// As on a retail sniff (12.1.7.71586): as 14116 is rewarded the player summons the Fiery Boulder Caster (37748, SmartAI)
// above the KTC Headquarters, which drops the first boulder on the roof and is gone 5.6 s later. Both spells target a
// nearby entry that no data names and no creature stands at either spot, so they are given the sniffed positions.
Position const FieryBoulderCasterPos = { -8431.653f, 1350.7379f, 129.11885f };
Position const FieryBoulderImpactPos = { -8423.976f, 1358.7188f, 117.70623f };

void DesummonHomies(Player* player);

// 14109, 14110 - The New You (male, female): the homies leave as it is handed in (retail sniff: destroyed right after the reward)
class quest_kezan_the_new_you : public QuestScript
{
public:
    quest_kezan_the_new_you() : QuestScript("quest_kezan_the_new_you") { }

    void OnQuestStatusChange(Player* player, Quest const* /*quest*/, QuestStatus /*oldStatus*/, QuestStatus newStatus) override
    {
        if (newStatus == QUEST_STATUS_REWARDED)
            DesummonHomies(player);
    }
};

// 14116 - The Uninvited Guest
static constexpr uint32 NPC_UNINVITED_GUEST_GALLYWIX = 35222;

class quest_kezan_the_uninvited_guest : public QuestScript
{
public:
    quest_kezan_the_uninvited_guest() : QuestScript("quest_kezan_the_uninvited_guest") { }

    void OnQuestStatusChange(Player* player, Quest const* /*quest*/, QuestStatus /*oldStatus*/, QuestStatus newStatus) override
    {
        if (newStatus != QUEST_STATUS_REWARDED)
            return;

        // Retail: Gallywix laughs at the hand-in, then the first fiery boulder falls
        if (Creature* gallywix = player->FindNearestCreature(NPC_UNINVITED_GUEST_GALLYWIX, 30.0f))
            gallywix->HandleEmoteCommand(EMOTE_ONESHOT_LAUGH);
        player->CastSpell(player, SPELL_SUMMON_FIERY_BOULDER_CASTER, true);
    }
};

// 70473 - A Bazillion Macaroons?!: Summon Fiery Boulder Caster, 70472 - A Bazillion Macaroons?!: Fiery Boulder
class spell_kezan_first_fiery_boulder : public SpellScript
{
    void SetDest(SpellDestination& dest)
    {
        dest.Relocate(GetSpellInfo()->Id == SPELL_SUMMON_FIERY_BOULDER_CASTER ? FieryBoulderCasterPos : FieryBoulderImpactPos);
    }

    void Register() override
    {
        OnDestinationTargetSelect += SpellDestinationTargetSelectFn(spell_kezan_first_fiery_boulder::SetDest, EFFECT_0, TARGET_DEST_NEARBY_ENTRY);
    }
};

/*######
## The Great Bank Heist (14122)
######*/

enum GreatBankHeist
{
    NPC_FBOK_VAULT                  = 35486,

    SPELL_VAULT_CRACKING_TOOLSET    = 67476,
    SPELL_BLASTCRACKERS             = 67508,
    SPELL_KAJAMITE_DRILL            = 67522,
    SPELL_EAR_O_SCOPE               = 67524,
    SPELL_INFINIFOLD_LOCKPICK       = 67525,
    SPELL_AMAZING_G_RAY             = 67526,
    SPELL_POWER_CORRECT             = 67493,
    SPELL_POWER_INCORRECT           = 67494,
    SPELL_TIMER                     = 67502,
    SPELL_VAULT_CRACKED             = 67492,
    SPELL_BUNNY_DRILL_AURA          = 67495,
    SPELL_BUNNY_EXPLOSIVES_AURA     = 67496,
    SPELL_BUNNY_LISTEN_AURA         = 67497,
    SPELL_BUNNY_LOCKPICK_AURA       = 67498,
    SPELL_BUNNY_G_RAY_AURA          = 67499,

    TALK_VAULT_CLEAR                = 0,
    TALK_VAULT_INTRO_1              = 1,
    TALK_VAULT_INTRO_2              = 2,
    TALK_VAULT_INTRO_3              = 3,
    TALK_VAULT_INTRO_4              = 4,
    TALK_VAULT_CORRECT              = 5,
    TALK_VAULT_TIMED_OUT            = 6,
    TALK_VAULT_INCORRECT            = 7,
    TALK_VAULT_USE_BLASTCRACKERS    = 8,
    TALK_VAULT_USE_EAR_O_SCOPE      = 9,
    TALK_VAULT_USE_LOCKPICK         = 10,
    TALK_VAULT_USE_DRILL            = 11,
    TALK_VAULT_USE_G_RAY            = 12,
    TALK_VAULT_SUCCESS              = 13
};

// Aura: the vault shows the wanted tool as an aura on itself (the vehicle frame) next to the text
struct VaultStep
{
    uint32 Spell;
    uint32 Aura;
    uint8 Talk;
};

std::array<VaultStep, 5> const VaultSteps =
{ {
    { SPELL_BLASTCRACKERS,       SPELL_BUNNY_EXPLOSIVES_AURA, TALK_VAULT_USE_BLASTCRACKERS },
    { SPELL_KAJAMITE_DRILL,      SPELL_BUNNY_DRILL_AURA,      TALK_VAULT_USE_DRILL         },
    { SPELL_EAR_O_SCOPE,         SPELL_BUNNY_LISTEN_AURA,     TALK_VAULT_USE_EAR_O_SCOPE   },
    { SPELL_INFINIFOLD_LOCKPICK, SPELL_BUNNY_LOCKPICK_AURA,   TALK_VAULT_USE_LOCKPICK      },
    { SPELL_AMAZING_G_RAY,       SPELL_BUNNY_G_RAY_AURA,      TALK_VAULT_USE_G_RAY         }
} };

// 67555 - The Great Bank Heist: Vault Interact
class spell_kezan_great_bank_heist_vault_interact : public SpellScript
{
    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player || player->GetVehicle())
            return;

        if (TempSummon* vault = player->SummonCreature(NPC_FBOK_VAULT, player->GetPosition(), TEMPSUMMON_MANUAL_DESPAWN, 0s, 0, 0,
            player->GetGUID()))
            player->CastSpell(vault, SPELL_VAULT_CRACKING_TOOLSET, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_kezan_great_bank_heist_vault_interact::HandleScript, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

// 35486 - First Bank of Kezan Vault: asks for a random tool every few seconds, ten right answers crack it
struct npc_kezan_first_bank_vault : public ScriptedAI
{
    npc_kezan_first_bank_vault(Creature* creature) : ScriptedAI(creature) { }

    void OnCharmed(bool /*isNew*/) override { }

    void PassengerBoarded(Unit* passenger, int8 /*seatId*/, bool apply) override
    {
        if (!apply)
        {
            _scheduler.CancelAll();
            _playerGuid.Clear();
            me->DespawnOrUnsummon(2s);
            return;
        }

        Player* player = passenger->ToPlayer();
        if (!player || !_playerGuid.IsEmpty())
            return;

        _playerGuid = player->GetGUID();
        // The power bar counts the right answers (+10 each, 67493). The template's UNIT_FLAG2_REGENERATE_POWER refilled it on its
        // own, so one right answer found it full and cracked the vault.
        me->RemoveUnitFlag2(UNIT_FLAG2_REGENERATE_POWER);
        me->SetMaxPower(POWER_MANA, 100);
        me->SetPower(POWER_MANA, 0);
        me->SetControlled(true, UNIT_STATE_ROOT);

        // Timings as on a retail sniff (12.1.7.71586)
        _scheduler
            .Schedule(1s, [this](TaskContext /*context*/) { VaultTalk(TALK_VAULT_INTRO_1); })
            .Schedule(7s, [this](TaskContext /*context*/) { VaultTalk(TALK_VAULT_INTRO_2); })
            .Schedule(16s, [this](TaskContext /*context*/) { VaultTalk(TALK_VAULT_INTRO_3); })
            .Schedule(24s, [this](TaskContext /*context*/) { VaultTalk(TALK_VAULT_INTRO_4); })
            .Schedule(26s, [this](TaskContext /*context*/) { NextStep(); });
    }

    void NextStep()
    {
        _waitingForTool = false;
        _scheduler.Schedule(1s, [this](TaskContext /*context*/)
        {
            Player* player = GetPlayer();
            if (!player)
                return;

            _step = urand(0, VaultSteps.size() - 1);
            DoCastSelf(VaultSteps[_step].Aura, true);
            VaultTalk(VaultSteps[_step].Talk);
            CastAt(me, player, SPELL_TIMER);
            _waitingForTool = true;

            _scheduler.Schedule(5s, [this](TaskContext /*context*/)
            {
                me->RemoveAurasDueToSpell(VaultSteps[_step].Aura);
                VaultTalk(TALK_VAULT_TIMED_OUT);
                NextStep();
            });
        });
    }

    void SpellHit(WorldObject* caster, SpellInfo const* spellInfo) override
    {
        if (!_waitingForTool || caster->GetGUID() != _playerGuid)
            return;

        bool isTool = false;
        for (VaultStep const& step : VaultSteps)
            if (step.Spell == spellInfo->Id)
                isTool = true;
        if (!isTool)
            return;

        _scheduler.CancelAll();
        _waitingForTool = false;
        me->RemoveAurasDueToSpell(VaultSteps[_step].Aura);
        if (Player* player = caster->ToPlayer())
            DoWithPair(me, player, [](WorldObject* /*self*/, WorldObject* target)
            {
                target->ToPlayer()->RemoveAurasDueToSpell(SPELL_TIMER);
            });

        if (spellInfo->Id != VaultSteps[_step].Spell)
        {
            VaultTalk(TALK_VAULT_INCORRECT);
            DoCastSelf(SPELL_POWER_INCORRECT, true);
            NextStep();
            return;
        }

        VaultTalk(TALK_VAULT_CORRECT);
        DoCastSelf(SPELL_POWER_CORRECT, true);
        if (me->GetPower(POWER_MANA) < 100)
        {
            NextStep();
            return;
        }

        VaultTalk(TALK_VAULT_SUCCESS);
        if (Player* player = caster->ToPlayer())
        {
            CastAt(me, player, SPELL_VAULT_CRACKED);
            DoWithPair(me, player, [](WorldObject* /*self*/, WorldObject* target)
            {
                target->ToPlayer()->KilledMonsterCredit(NPC_FBOK_VAULT);
            });
        }
        me->KillSelf();
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
    }

private:
    Player* GetPlayer() const { return ObjectAccessor::GetPlayer(*me, _playerGuid); }

    void VaultTalk(uint8 id)
    {
        Player* player = GetPlayer();
        if (!player)
            return;

        Talk(id, player);
        Talk(TALK_VAULT_CLEAR, player);
    }

    TaskScheduler _scheduler;
    ObjectGuid _playerGuid;
    uint8 _step = 0;
    bool _waitingForTool = false;
};

/*######
## Waltz Right In (14123)
######*/

enum WaltzRightIn
{
    NPC_MOOK_DISGUISE                   = 48925,
    SPELL_HOBART_CAP_OF_MOOK_FOOLERY    = 67435
};

// 67435 - Hobart's Ingenious Cap of Mook Foolery: the mook disguise rides the player, who gets its vehicle id
class spell_kezan_hobart_cap_of_mook_foolery : public AuraScript
{
    void SpawnDisguise(Unit* target, uint32 vehicleId)
    {
        if (!target->IsInWorld() || !target->IsAlive())
            return;

        if (Creature* disguise = ObjectAccessor::GetCreature(*target, _disguiseGUID))
        {
            // Seated, still boarding (the ride aura is on the player from the moment it asks for the seat), or waiting to board
            if (disguise->GetVehicleBase() == target || target->HasAura(VEHICLE_SPELL_RIDE_HARDCODED, disguise->GetGUID())
                || GameTime::GetGameTimeMS() - _summonedAtMs < 3000)
                return;
            DoWithPair(target, disguise, [](WorldObject* /*owner*/, WorldObject* summon) { summon->ToCreature()->DespawnOrUnsummon(); });
        }
        _disguiseGUID.Clear();

        // A saved cap is re-applied at login before the player is in the world: the vehicle kit was skipped then
        if (!target->GetVehicleKit() && !target->CreateVehicleKit(vehicleId, 0))
            return;

        if (Creature* disguise = target->SummonCreature(NPC_MOOK_DISGUISE, target->GetPosition(), TEMPSUMMON_MANUAL_DESPAWN))
        {
            _disguiseGUID = disguise->GetGUID();
            _summonedAtMs = GameTime::GetGameTimeMS();
            // Boarding in the same update as the summon and the player's new vehicle id sometimes reached the client in an order it
            // dropped (the mook then stood where it was made). Board a moment later. (Hiding it until seated broke boarding.)
            // Seat 0: the seat of vehicle 1362 is not one a passenger may pick on its own, so "any seat" finds none.
            ObjectGuid targetGUID = target->GetGUID();
            disguise->m_Events.AddEventAtOffset([disguise, targetGUID]()
            {
                Unit* owner = ObjectAccessor::GetUnit(*disguise, targetGUID);
                if (owner && owner->IsInWorld() && owner->GetVehicleKit() && !disguise->GetVehicleBase())
                    disguise->EnterVehicle(owner, 0);
            }, 250ms);
        }
    }

    void AfterApply(AuraEffect const* aurEff, AuraEffectHandleModes /*mode*/)
    {
        SpawnDisguise(GetTarget(), aurEff->GetMiscValue());
    }

public:
    // Called from outside the aura's hooks, so GetTarget()/GetEffect() are not usable here: the caller passes both
    void Remount(Unit* target, uint32 vehicleId)
    {
        _summonedAtMs = 0;
        SpawnDisguise(target, vehicleId);
    }

private:

    // Every 5 s tick: put the mook back if it is missing (after login, or if it was lost)
    void OnTick(AuraEffect const* /*aurEff*/)
    {
        if (AuraEffect const* vehicleEffect = GetEffect(EFFECT_1))
            SpawnDisguise(GetTarget(), vehicleEffect->GetMiscValue());
    }

    void AfterRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Unit* target = GetTarget();
        Creature* disguise = ObjectAccessor::GetCreature(*target, _disguiseGUID);
        if (!disguise)
            disguise = FindSummonOf(target, NPC_MOOK_DISGUISE, target->GetGUID(), 100.0f);
        if (disguise)
            DoWithPair(target, disguise, [](WorldObject* /*owner*/, WorldObject* summon) { summon->ToCreature()->DespawnOrUnsummon(); });
        _disguiseGUID.Clear();
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(spell_kezan_hobart_cap_of_mook_foolery::AfterApply, EFFECT_1, SPELL_AURA_SET_VEHICLE_ID,
            AURA_EFFECT_HANDLE_REAL);
        AfterEffectRemove += AuraEffectRemoveFn(spell_kezan_hobart_cap_of_mook_foolery::AfterRemove, EFFECT_1, SPELL_AURA_SET_VEHICLE_ID,
            AURA_EFFECT_HANDLE_REAL);
        OnEffectPeriodic += AuraEffectPeriodicFn(spell_kezan_hobart_cap_of_mook_foolery::OnTick, EFFECT_2, SPELL_AURA_PERIODIC_TRIGGER_SPELL);
    }

    ObjectGuid _disguiseGUID;
    uint32 _summonedAtMs = 0;
};

void RemountMookDisguise(Player* player)
{
    if (Aura* cap = player->GetAura(SPELL_HOBART_CAP_OF_MOOK_FOOLERY))
        if (AuraEffect const* vehicleEffect = cap->GetEffect(EFFECT_1))
            if (spell_kezan_hobart_cap_of_mook_foolery* script = cap->GetScript<spell_kezan_hobart_cap_of_mook_foolery>())
                script->Remount(player, vehicleEffect->GetMiscValue());
}

/*######
## Liberate the Kaja'mite (14124)
######*/

enum LiberateTheKajamite
{
    QUEST_LIBERATE_THE_KAJAMITE = 14124,
    GO_KAJAMITE_DEPOSIT         = 195488,
    GO_KAJAMITE_CHUNK           = 195492
};

// 67682 - Kablooey Bombs: blows a Kaja'mite Deposit into three lootable chunks
class spell_kezan_kablooey_bombs : public SpellScript
{
    void HandleOpen(SpellEffIndex effIndex)
    {
        PreventHitDefaultEffect(effIndex);

        Player* player = GetCaster()->ToPlayer();
        GameObject* deposit = GetHitGObj();
        if (!player || !deposit || deposit->GetEntry() != GO_KAJAMITE_DEPOSIT || !deposit->isSpawned()
            || player->GetQuestStatus(QUEST_LIBERATE_THE_KAJAMITE) != QUEST_STATUS_INCOMPLETE)
            return;

        for (float offset : { -1.0f, 0.0f, 1.0f })
            player->SummonGameObject(GO_KAJAMITE_CHUNK, deposit->GetPositionX() - 1.0f, deposit->GetPositionY() + offset,
                deposit->GetPositionZ() + 1.0f, 0.0f, QuaternionData(), 60s, GO_SUMMON_TIMED_DESPAWN);

        // The deposit is a world spawn: hide it for a while instead of deleting it
        deposit->DespawnOrUnsummon(0ms, 30s);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_kezan_kablooey_bombs::HandleOpen, EFFECT_0, SPELL_EFFECT_ACTIVATE_OBJECT);
    }
};

/*######
## Kezan Citizen
######*/

// 35063, 35075 - Kezan Citizen
// In the streets they move as their spawn says (some wander, the groups stand) and 35063 shouts at a Hot Rod that runs
// them over. As on a retail sniff (12.1.7.71586), the
// crowd in the stands of the football pitch stays in place: every few seconds (median 5 s) each plays a one-shot emote
// (cheer, jeer, point, dance, roar, ...), and most now and then (median 18 s) throw a Kaja'Cola can onto the field. The
// citizens on the field carry Panicked Citizen Invis (90636), are hidden until Deathwing comes and do nothing here.
enum KezanCitizen
{
    SPELL_THROW_KAJA_COLA_CAN       = 75133,
    SPELL_PANICKED_CITIZEN_INVIS    = 90636
};

Position const KezanStadiumCenter = { -8268.4f, 1486.9f, 42.0f };
float constexpr KezanStadiumRadius = 65.0f;
float constexpr KezanStandsMinZ = 39.0f;
float constexpr KezanStandsMaxZ = 47.0f;

// The emotes of the crowd, weighted by how often the sniff shows each
struct CrowdEmote
{
    Emote EmoteId;
    double Weight;
};

std::array<CrowdEmote, 13> const KezanCrowdEmotes =
{ {
    { EMOTE_ONESHOT_EXCLAMATION, 180.0 }, { EMOTE_ONESHOT_POINT, 155.0 }, { EMOTE_ONESHOT_CHEER, 153.0 },
    { EMOTE_ONESHOT_RUDE, 137.0 }, { EMOTE_ONESHOT_DANCE, 135.0 }, { EMOTE_ONESHOT_ROAR, 125.0 },
    { EMOTE_ONESHOT_TALK, 106.0 }, { EMOTE_ONESHOT_EAT_NO_SHEATHE, 98.0 }, { EMOTE_ONESHOT_LAUGH, 28.0 },
    { EMOTE_ONESHOT_QUESTION, 28.0 }, { EMOTE_ONESHOT_NO, 23.0 }, { EMOTE_ONESHOT_CHICKEN, 20.0 }, { EMOTE_ONESHOT_YES, 16.0 }
} };

struct npc_kezan_citizen : public ScriptedAI
{
    npc_kezan_citizen(Creature* creature) : ScriptedAI(creature) { }

    void JustAppeared() override
    {
        if (me->HasAura(SPELL_PANICKED_CITIZEN_INVIS))
            return;

        Position const& home = me->GetHomePosition();
        _inStands = home.GetExactDist2d(KezanStadiumCenter) <= KezanStadiumRadius
            && home.GetPositionZ() >= KezanStandsMinZ && home.GetPositionZ() <= KezanStandsMaxZ;

        if (_inStands)
        {
            me->GetMotionMaster()->MoveIdle();
            _scheduler.Schedule(1500ms, 8500ms, [this](TaskContext context)
            {
                me->HandleEmoteCommand(Trinity::Containers::SelectRandomWeightedContainerElement(KezanCrowdEmotes,
                    [](CrowdEmote const& emote) { return emote.Weight; })->EmoteId);
                context.Repeat(1500ms, 8500ms);
            });
            _scheduler.Schedule(5s, 35s, [this](TaskContext context)
            {
                DoCastSelf(SPELL_THROW_KAJA_COLA_CAN);
                context.Repeat(5s, 35s);
            });
        }
    }

    bool OnGossipHello(Player* /*player*/) override
    {
        // As before for 35075 (SmartAI): talk, wave, exclamation or question, and the gossip menu opens as usual
        static std::array<Emote, 4> const GossipEmotes =
            { EMOTE_ONESHOT_TALK, EMOTE_ONESHOT_WAVE, EMOTE_ONESHOT_EXCLAMATION, EMOTE_ONESHOT_QUESTION };
        me->HandleEmoteCommand(Trinity::Containers::SelectRandomContainerElement(GossipEmotes));
        return false;
    }

    void SpellHit(WorldObject* caster, SpellInfo const* spellInfo) override
    {
        if (spellInfo->Id != SPELL_HOT_ROD_KNOCKBACK || !caster->IsUnit())
            return;

        // Both citizens (35063, 35075) shout these lines on a retail sniff (12.1.7.71586)
        if (roll_chance_i(50))
            Talk(urand(0, 7), caster->ToUnit()->GetCharmerOrOwnerPlayerOrPlayerItself());

        _hitScheduler.CancelAll();
        // Back to the spawn point; a wandering spawn takes up its random movement there again
        _hitScheduler.Schedule(3s, [this](TaskContext /*context*/)
        {
            me->GetMotionMaster()->MoveTargetedHome();
        });
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
        _hitScheduler.Update(diff);
        ScriptedAI::UpdateAI(diff);
    }

private:
    TaskScheduler _scheduler;
    TaskScheduler _hitScheduler;
    bool _inStands = false;
};

/*######
## 447 (14125)
######*/

enum FourFourSeven
{
    NPC_GASBOT                  = 37598,
    NPC_OVERLOADED_GENERATOR    = 37561,
    NPC_STOVE_LEAK              = 37590,
    NPC_SMOLDERING_BED          = 37594,

    SPELL_OVERLOADED_GENERATOR_MASTER   = 70223,
    SPELL_SUMMON_OVERLOADED_GENERATOR   = 70198,
    SPELL_DESPAWN_OVERLOADED_GENERATOR  = 70220,
    SPELL_STOVE_LEAK_MASTER             = 70239,
    SPELL_SUMMON_STOVE_LEAK             = 70241,
    SPELL_DESPAWN_STOVE_LEAK            = 70240,
    SPELL_SMOLDERING_BED_MASTER         = 70247,
    SPELL_SUMMON_SMOLDERING_BED         = 70249,
    SPELL_DESPAWN_SMOLDERING_BED        = 70248,

    SPELL_GASBOT_GAS_STREAM     = 70256,
    SPELL_GASBOT_EXPLOSION      = 70259,
    SPELL_GASBOT_SCRIPTCAST     = 70260,
    NPC_CLAIMS_ADJUSTER         = 37602,
    TALK_CLAIMS_ADJUSTER_BOOM   = 0,
    SPELL_GASBOT_MASTER         = 70254,

    POINT_GASBOT_HEADQUARTERS   = 1,

    QUEST_447                   = 14125,
    OBJECTIVE_447_GENERATOR     = 266731,
    OBJECTIVE_447_STOVE         = 266732,
    OBJECTIVE_447_BED           = 266733
};

// Where retail creates the gasbot and the route it walks into the KTC Headquarters (12.1.7.71586, about 15 s at walk speed)
Position const GasbotStartPos = { -8424.346f, 1328.0365f, 102.042694f, 1.5708f };
std::array<Position, 4> const GasbotRoute =
{ {
    { -8424.217f, 1341.3385f, 102.41634f },
    { -8424.147f, 1346.4358f, 104.529816f },
    { -8424.134f, 1354.3507f, 104.653f },
    { -8423.947f, 1364.1791f, 104.669014f }
} };

// 70253 - 447: AICast Gasbot Master (cast by the Gasbot Control Panel)
class spell_kezan_summon_gasbot : public SpellScript
{
    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        // Retail: the panel does nothing until the generator, the stove and the bed are done (a first use shows only this
        // cast); then the old gasbot goes, the Master aura goes on and the gasbot comes
        Player* caster = GetCaster()->ToPlayer();
        if (!caster)
            return;

        for (uint32 objectiveId : { OBJECTIVE_447_GENERATOR, OBJECTIVE_447_STOVE, OBJECTIVE_447_BED })
            if (!caster->IsQuestObjectiveComplete(QUEST_447, objectiveId))
                return;

        if (Creature* oldGasbot = FindSummonOf(caster, NPC_GASBOT, caster->GetGUID(), 100.0f))
            oldGasbot->DespawnOrUnsummon();

        // 447: Summon Gasbot (70252) targets a nearby entry no data confirms, so the gasbot is summoned directly
        caster->SummonCreature(NPC_GASBOT, GasbotStartPos, TEMPSUMMON_TIMED_DESPAWN, 60s);
        caster->CastSpell(caster, SPELL_GASBOT_MASTER, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_kezan_summon_gasbot::HandleScript, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

// 70223 - 447: Overloaded Generator Master, 70239 - 447: Stove Leak Master, 70247 - 447: Smoldering Bed Master
// Forced on the player by the Defective Generator, Leaky Stove and Flammable Bed: the player despawns the fire they set before
// and summons it again, as on a retail sniff (12.1.7.71586)
class spell_kezan_447_master : public AuraScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_SUMMON_OVERLOADED_GENERATOR, SPELL_DESPAWN_OVERLOADED_GENERATOR, SPELL_SUMMON_STOVE_LEAK,
            SPELL_DESPAWN_STOVE_LEAK, SPELL_SUMMON_SMOLDERING_BED, SPELL_DESPAWN_SMOLDERING_BED });
    }

    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Unit* target = GetTarget();
        switch (GetId())
        {
            case SPELL_OVERLOADED_GENERATOR_MASTER:
                target->CastSpell(target, SPELL_DESPAWN_OVERLOADED_GENERATOR, true);
                target->CastSpell(target, SPELL_SUMMON_OVERLOADED_GENERATOR, true);
                break;
            case SPELL_STOVE_LEAK_MASTER:
                target->CastSpell(target, SPELL_DESPAWN_STOVE_LEAK, true);
                target->CastSpell(target, SPELL_SUMMON_STOVE_LEAK, true);
                break;
            case SPELL_SMOLDERING_BED_MASTER:
                target->CastSpell(target, SPELL_DESPAWN_SMOLDERING_BED, true);
                target->CastSpell(target, SPELL_SUMMON_SMOLDERING_BED, true);
                break;
            default:
                break;
        }
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(spell_kezan_447_master::HandleApply, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
    }
};

// 70220 - 447: Despawn Overloaded Generator, 70240 - 447: Despawn Stove Leak, 70248 - 447: Despawn Smoldering Bed
class spell_kezan_447_despawn : public SpellScript
{
    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        uint32 entry = 0;
        switch (GetSpellInfo()->Id)
        {
            case SPELL_DESPAWN_OVERLOADED_GENERATOR: entry = NPC_OVERLOADED_GENERATOR; break;
            case SPELL_DESPAWN_STOVE_LEAK:           entry = NPC_STOVE_LEAK; break;
            case SPELL_DESPAWN_SMOLDERING_BED:       entry = NPC_SMOLDERING_BED; break;
            default: return;
        }

        Creature* target = GetHitCreature();
        if (!target || target->GetEntry() != entry || !target->IsSummon())
            return;

        if (target->ToTempSummon()->GetSummonerGUID() == GetCaster()->GetGUID())
            target->DespawnOrUnsummon();
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_kezan_447_despawn::HandleScript, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

// 37598 - Gasbot: walks into the KTC Headquarters spraying gas and blows it up
struct npc_kezan_gasbot : public ScriptedAI
{
    npc_kezan_gasbot(Creature* creature) : ScriptedAI(creature) { }

    void IsSummonedBy(WorldObject* summoner) override
    {
        _playerGuid = summoner->GetGUID();
        me->SetReactState(REACT_PASSIVE);
        DoCastSelf(SPELL_GASBOT_GAS_STREAM, true);
        me->SetWalk(true);
        _scheduler.Schedule(800ms, [this](TaskContext /*context*/) { MoveToNode(0); });
    }

    // Straight lines through the doorway, node by node, as the retail spline points go
    void MoveToNode(uint32 node)
    {
        me->GetMotionMaster()->MovePoint(POINT_GASBOT_HEADQUARTERS + node, GasbotRoute[node], false);
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type != POINT_MOTION_TYPE || id < POINT_GASBOT_HEADQUARTERS || _done)
            return;

        uint32 node = id - POINT_GASBOT_HEADQUARTERS;
        if (node + 1 < GasbotRoute.size())
        {
            MoveToNode(node + 1);
            return;
        }

        _done = true;
        // As on retail: the explosion (visual 30109), then 70260 "Gasbot Scriptcast to Character", the credit, and the Claims
        // Adjuster's yell about 0.1 s later
        DoCastSelf(SPELL_GASBOT_EXPLOSION, true);
        DoCastSelf(SPELL_GASBOT_SCRIPTCAST, true);
        if (Player* player = ObjectAccessor::GetPlayer(*me, _playerGuid))
            DoWithPair(me, player, [](WorldObject* /*self*/, WorldObject* target)
            {
                target->ToPlayer()->KilledMonsterCredit(NPC_GASBOT);
            });
        _scheduler.Schedule(150ms, [this](TaskContext /*context*/)
        {
            Player* player = ObjectAccessor::GetPlayer(*me, _playerGuid);
            Creature* adjuster = me->FindNearestCreature(NPC_CLAIMS_ADJUSTER, 80.0f);
            if (player && adjuster && adjuster->IsAIEnabled())
                DoWithPair(me, adjuster, [player](WorldObject* /*self*/, WorldObject* target)
                {
                    target->ToCreature()->AI()->Talk(TALK_CLAIMS_ADJUSTER_BOOM, player);
                });
        });
        me->DespawnOrUnsummon(3s);
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
    }

private:
    TaskScheduler _scheduler;
    ObjectGuid _playerGuid;
    bool _done = false;
};

/*######
## Necessary Roughness (24502), Fourth and Goal (24503, 28414)
######*/

enum KezanFootball
{
    QUEST_NECESSARY_ROUGHNESS           = 24502,
    QUEST_FOURTH_AND_GOAL               = 24503,
    QUEST_FOURTH_AND_GOAL_2             = 28414,

    NPC_BILGEWATER_BUCCANEER            = 37179,
    NPC_BILGEWATER_BUCCANEER_2          = 37213,
    NPC_STEAMWHEEDLE_SHARK              = 37114,
    NPC_FOURTH_AND_GOAL_TARGET          = 37203,

    SPELL_DESPAWN_SHARKS                = 69987,
    SPELL_SUMMON_BILGWATER_BUCCANEER_2  = 70075,
    SPELL_DEATHWINGS_ATTACK             = 66858,
    SPELL_DEATHWING_SOUND_4             = 69988,
    SPELL_CHARACTER_EARTHQUAKE          = 90615,
    NPC_ELM_BUNNY_INFINITE_X2_5         = 42196,
    SPELL_THROW_FOOTBOMB                = 69993,
    SPELL_KICK_FOOTBOMB                 = 70052,
    SPELL_SUMMON_DEATHWING              = 66322,
    SPELL_PERMANENT_FEIGN_DEATH         = 29266,

    POINT_SHARK_WALK                    = 1
};

// Where retail creates the field-goal shredder (12.1.7.71586): on the tee, facing the smokestacks
Position const FourthAndGoalStartPos = { -8250.97f, 1484.26f, 41.421425f, 3.1549275f };

// Necessary Roughness: Summon Steamwheedle Shark 000 to 007 and where each put its shark on a retail sniff (12.1.7.71586).
// Their target (46, nearby entry) names a creature no data confirms, so the script summons the sharks itself.
uint32 constexpr SUMMON_PROPERTIES_STEAMWHEEDLE_SHARK = 942;

struct SharkSummon
{
    uint32 SpellId;
    Position Pos;
};

std::array<SharkSummon, 8> const SharkSummons =
{ {
    { 69971, { -8281.1455f, 1490.3729f, 43.447678f, 6.0836840f } },
    { 69976, { -8273.561f, 1484.4583f, 42.82412f, 6.2743964f } },
    { 69977, { -8287.892f, 1487.7021f, 43.7884f, 6.1903162f } },
    { 69978, { -8294.476f, 1474.72f, 44.151875f, 0.2155963f } },
    { 69979, { -8294.427f, 1493.6301f, 44.244316f, 6.0704536f } },
    { 69980, { -8288.43f, 1479.9913f, 43.77529f, 0.1134595f } },
    { 69981, { -8280.856f, 1477.532f, 43.249065f, 0.2217436f } },
    { 69982, { -8294.911f, 1484.9073f, 44.2247f, 6.2685380f } }
} };
// 24503, 28414 - Fourth and Goal
class quest_kezan_fourth_and_goal : public QuestScript
{
public:
    quest_kezan_fourth_and_goal() : QuestScript("quest_kezan_fourth_and_goal") { }

    void OnQuestStatusChange(Player* player, Quest const* /*quest*/, QuestStatus /*oldStatus*/, QuestStatus newStatus) override
    {
        switch (newStatus)
        {
            case QUEST_STATUS_INCOMPLETE:
                // As on a retail sniff (12.1.7.71586): accepted in the Necessary Roughness shredder, the player goes straight
                // from it into the field-goal shredder created on the tee (spell_kezan_summon_fourth_and_goal_shredder)
                player->CastSpell(player, SPELL_SUMMON_BILGWATER_BUCCANEER_2, true);
                break;
            case QUEST_STATUS_COMPLETE:
                player->CastSpell(player, SPELL_SUMMON_DEATHWING, true);
                break;
            default:
                break;
        }
    }
};

// 70075 - Fourth and Goal: Summon Bilgewater Buccaneer
// Its destination is the caster; retail creates the shredder on the tee whatever the player's seat, so it is put there
class spell_kezan_summon_fourth_and_goal_shredder : public SpellScript
{
    void SetDest(SpellDestination& dest)
    {
        dest.Relocate(FourthAndGoalStartPos);
    }

    void Register() override
    {
        OnDestinationTargetSelect += SpellDestinationTargetSelectFn(spell_kezan_summon_fourth_and_goal_shredder::SetDest, EFFECT_0,
            TARGET_DEST_CASTER);
    }
};

// 37179, 37213: boss whisper to the player as the shredder is boarded (Necessary Roughness, Fourth and Goal)
uint8 constexpr SAY_SHREDDER_BOARDED = 0;

// As on a retail sniff (12.1.7.71586): the homies leave as the player boards a football shredder (they cast Mark Master as
// Desummoned, 80929, a dummy) and are summoned again when Necessary Roughness is done and as Fourth and Goal starts. Ace
// then rides on seat 1 of the Fourth and Goal shredder, and 2 s after Deathwing put the player out Izzy and Ace speak.
int8 constexpr FOURTH_AND_GOAL_ACE_SEAT = 1;
uint8 constexpr SAY_HOMIE_DEATHWING = 2;

void DesummonHomies(Player* player)
{
    for (HomieData const& homie : Homies)
        if (Creature* summon = FindSummonOf(player, homie.SummonEntry, player->GetGUID(), 100.0f))
            DoWithPair(player, summon, [](WorldObject* /*self*/, WorldObject* target)
            {
                target->ToCreature()->DespawnOrUnsummon();
            });
}

void ResummonHomies(Player* player)
{
    if (!HomiesRideAlong(player))
        return;

    for (HomieData const& homie : Homies)
        player->CastSpell(player, homie.ResummonSpell, true);
}

void HomieTalk(Player* player, uint32 summonEntry, uint8 textId)
{
    if (Creature* summon = FindSummonOf(player, summonEntry, player->GetGUID(), 50.0f))
        DoWithPair(player, summon, [textId](WorldObject* self, WorldObject* target)
        {
            target->ToCreature()->AI()->Talk(textId, self);
        });
}

// Aura vision 1, as SPELL_AURA_DETECT_AMORE with misc value 1 sets it
PlayerFieldByte2Flags constexpr FourthAndGoalAuraVision = PlayerFieldByte2Flags(1 << 0);

// 37179, 37213 - Bilgewater Buccaneer: the shredder of Necessary Roughness (with its sharks) and of Fourth and Goal
struct npc_kezan_bilgewater_buccaneer : public ScriptedAI
{
    npc_kezan_bilgewater_buccaneer(Creature* creature) : ScriptedAI(creature) { }

    void OnCharmed(bool /*isNew*/) override { }

    void IsSummonedBy(WorldObject* summoner) override
    {
        // 70075 has no ride spell of its own. Retail seats the player with 70065, whose third effect is aura vision 1
        // (SPELL_AURA_DETECT_AMORE): it makes the client draw the arrow above the Fourth And Goal Target (the visual of its
        // aura 70086). Cast here, 70065 left the camera off the seat and the kicks without credit (2026-12-21), so the
        // player boards as before and gets the aura vision of 70065 directly, until leaving the shredder.
        Player* player = summoner->ToPlayer();
        if (!player)
            return;

        Talk(SAY_SHREDDER_BOARDED, player);
        DoWithPair(me, player, [](WorldObject* /*self*/, WorldObject* target)
        {
            DesummonHomies(target->ToPlayer());
        });

        if (me->GetEntry() != NPC_BILGEWATER_BUCCANEER_2)
            return;

        DoWithPair(me, player, [](WorldObject* self, WorldObject* target)
        {
            Player* player = target->ToPlayer();
            player->EnterVehicle(self->ToUnit());
            player->AddAuraVision(FourthAndGoalAuraVision);
            ResummonHomies(player);

            ObjectGuid shredderGuid = self->GetGUID();
            player->m_Events.AddEventAtOffset([player, shredderGuid]()
            {
                Unit* shredder = player->GetVehicleBase();
                if (!shredder || shredder->GetGUID() != shredderGuid)
                    return;

                if (Creature* ace = FindSummonOf(player, NPC_ACE_SUMMON, player->GetGUID(), 50.0f))
                    DoWithPair(shredder, ace, [](WorldObject* vehicle, WorldObject* homie)
                    {
                        homie->ToCreature()->EnterVehicle(vehicle->ToUnit(), FOURTH_AND_GOAL_ACE_SEAT);
                    });
            }, 1s);
        });
    }

    void PassengerBoarded(Unit* passenger, int8 /*seatId*/, bool apply) override
    {
        Player* player = passenger->ToPlayer();
        if (!player)
            return;

        if (apply)
        {
            me->SetControlled(true, UNIT_STATE_ROOT);
            return;
        }

        if (me->GetEntry() == NPC_BILGEWATER_BUCCANEER_2 && !player->HasAuraType(SPELL_AURA_DETECT_AMORE))
            player->RemoveAuraVision(FourthAndGoalAuraVision);

        me->DespawnOrUnsummon(1s);
    }
};

// 70016 - Bilgewater Buccaneer (the player rides the Necessary Roughness shredder)
// As on a retail sniff (12.1.7.71586): 5 s after boarding the eight sharks appear (Summon Steamwheedle Shark 000 to 007);
// leaving the shredder clears them (69987). Throw Footbomb (69992, 69993) only hits what has the same creator as its caster
// (SPELL_ATTR8_ONLY_TARGET_IF_SAME_CREATOR), so shredder (70015) and sharks all have the player as creator.
// This hangs on the ride aura, not on the shredder's PassengerBoarded: the seat charms the shredder
// before boarding is reported, so its AI is then the generic vehicle AI and the script hears nothing.
class spell_kezan_necessary_roughness_ride : public AuraScript
{
    void AfterApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/) const
    {
        Player* player = Object::ToPlayer(GetCaster());
        if (!player || player->GetQuestStatus(QUEST_NECESSARY_ROUGHNESS) != QUEST_STATUS_INCOMPLETE)
            return;

        ObjectGuid shredderGuid = GetTarget()->GetGUID();
        player->m_Events.AddEventAtOffset([player, shredderGuid]()
        {
            if (!player->GetVehicleBase() || player->GetVehicleBase()->GetGUID() != shredderGuid
                || player->GetQuestStatus(QUEST_NECESSARY_ROUGHNESS) != QUEST_STATUS_INCOMPLETE)
                return;

            // The shredder's SummonProperties (3090) make it only visible to its summoner, but a vehicle summon is made public
            // here. Its footbombs (69993) may only hit what it can see, and the sharks are private to the player, so the
            // shredder is made the player's private object as well.
            Unit* shredder = player->GetVehicleBase();
            if (!shredder->IsPrivateObject())
            {
                shredder->SetPrivateObjectOwner(player->GetGUID());
                shredder->UpdateObjectVisibility();
            }

            // As the summon spells would: summoned by the player, only visible to the player, the player as creator
            SummonPropertiesEntry const* properties = sSummonPropertiesStore.LookupEntry(SUMMON_PROPERTIES_STEAMWHEEDLE_SHARK);
            for (SharkSummon const& summon : SharkSummons)
                if (TempSummon* shark = player->GetMap()->SummonCreature(NPC_STEAMWHEEDLE_SHARK, summon.Pos, properties, 0ms, player,
                    summon.SpellId, 0, player->GetGUID()))
                    shark->SetCreatorGUID(player->GetGUID());
        }, 5s);
    }

    void AfterRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/) const
    {
        if (Unit* caster = GetCaster())
            caster->CastSpell(caster, SPELL_DESPAWN_SHARKS, true);
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(spell_kezan_necessary_roughness_ride::AfterApply, EFFECT_0, SPELL_AURA_CONTROL_VEHICLE,
            AURA_EFFECT_HANDLE_REAL);
        AfterEffectRemove += AuraEffectRemoveFn(spell_kezan_necessary_roughness_ride::AfterRemove, EFFECT_0, SPELL_AURA_CONTROL_VEHICLE,
            AURA_EFFECT_HANDLE_REAL);
    }
};

// 37114 - Steamwheedle Shark: walks at the player's shredder until a footbomb hits it
// As on a retail sniff (12.1.7.71586): from its spawn each shark walks straight at the player in a fighting stance (emote
// state 438) at 1.34 to 1.54 yards a second and stops 10 yards short. A hit footbomb stops it where it is, it drops in
// Permanent Feign Death (29266) and is gone 6.5 s later. When the last one is down the player clears the rest (69987).
float constexpr SharkWalkSpeed = 1.42f;
float constexpr SharkStopDistance = 10.0f;

struct npc_kezan_steamwheedle_shark : public ScriptedAI
{
    npc_kezan_steamwheedle_shark(Creature* creature) : ScriptedAI(creature) { }

    void JustAppeared() override
    {
        me->SetReactState(REACT_PASSIVE);
        me->SetUninteractible(true);
    }

    // Runs before JustAppeared (on the first update), so JustAppeared must not reset the motion
    void IsSummonedBy(WorldObject* summoner) override
    {
        Player* player = summoner->ToPlayer();
        if (!player || _hit)
            return;

        float dist = me->GetExactDist2d(player);
        if (dist <= SharkStopDistance)
            return;

        float angle = player->GetAbsoluteAngle(me);
        Position dest(player->GetPositionX() + SharkStopDistance * std::cos(angle),
            player->GetPositionY() + SharkStopDistance * std::sin(angle), player->GetPositionZ());
        me->UpdateGroundPositionZ(dest.m_positionX, dest.m_positionY, dest.m_positionZ);

        me->SetEmoteState(EMOTE_STATE_ATTACK_UNARMED);
        me->SetWalk(true);
        me->GetMotionMaster()->MovePoint(POINT_SHARK_WALK, dest, true, {}, SharkWalkSpeed);
    }

    void SpellHit(WorldObject* caster, SpellInfo const* spellInfo) override
    {
        if (spellInfo->Id != SPELL_THROW_FOOTBOMB || _hit || !caster->IsUnit())
            return;

        _hit = true;
        me->SetEmoteState(EMOTE_ONESHOT_NONE);
        me->GetMotionMaster()->Clear();
        me->StopMoving();
        me->SetControlled(true, UNIT_STATE_ROOT);
        DoCastSelf(SPELL_PERMANENT_FEIGN_DEATH, true);
        me->DespawnOrUnsummon(6500ms);

        if (Player* player = caster->IsPlayer() ? caster->ToPlayer() : GetPlayerPassenger(caster->ToUnit()))
        {
            ObjectGuid sharkGuid = me->GetGUID();
            DoWithPair(me, player, [sharkGuid](WorldObject* /*self*/, WorldObject* target)
            {
                Player* player = target->ToPlayer();
                player->KilledMonsterCredit(NPC_STEAMWHEEDLE_SHARK, sharkGuid);
                if (player->GetQuestStatus(QUEST_NECESSARY_ROUGHNESS) == QUEST_STATUS_COMPLETE)
                {
                    player->CastSpell(player, SPELL_DESPAWN_SHARKS, true);
                    ResummonHomies(player);
                }
            });
        }
    }

    void JustReachedHome() override { }

    void UpdateAI(uint32 /*diff*/) override { }

private:
    bool _hit = false;
};

// 37203 - Fourth And Goal Target: the footbomb kicked through the smokestacks
struct npc_kezan_fourth_and_goal_target : public ScriptedAI
{
    npc_kezan_fourth_and_goal_target(Creature* creature) : ScriptedAI(creature) { }

    void InitializeAI() override
    {
        me->setActive(true);
    }

    void SpellHit(WorldObject* caster, SpellInfo const* spellInfo) override
    {
        if (spellInfo->Id != SPELL_KICK_FOOTBOMB || !caster->IsUnit())
            return;

        if (Player* player = caster->IsPlayer() ? caster->ToPlayer() : GetPlayerPassenger(caster->ToUnit()))
        {
            ObjectGuid targetGuid = me->GetGUID();
            DoWithPair(me, player, [targetGuid](WorldObject* /*self*/, WorldObject* target)
            {
                target->ToPlayer()->KilledMonsterCredit(NPC_FOURTH_AND_GOAL_TARGET, targetGuid);
            });
        }
    }

    void JustReachedHome() override { }
};

// 48572 - Deathwing: flies over the pitch when Fourth and Goal is complete (66322, only visible to the summoner)
// SummonProperties 3080 ignores the summoner's phase, so the summon has no phase at all. The player stands in a Kezan
// chapter phase (phase_area 378 to 383) without the default phase and cannot see a phaseless creature: the trace of a test
// (2026-12-06) found the summon cast OK and no Deathwing the player could see. He takes the summoner's phase instead.
// Flight from a retail sniff (2026-12-21): he appears east of the pitch, flies over it westward and up, attacks the bunny
// in the western sky (66858) on a loop back, roars (69988) above the pitch, then leaves east. When he turns to leave the
// player's character feels the earthquake (90615) and is put out of the shredder. Each leg is one catmull-rom spline at
// 50 yards a second; legs start at the sniffed point the previous one ended on.
Position const FourthAndGoalDeathwingSpawn = { -8178.59f, 1482.14f, 83.99894f };

std::array<Position, 1> const DeathwingLeg1 = { { { -8307.88f, 1483.6702f, 137.1013f } } };
std::array<Position, 2> const DeathwingLeg2 = { { { -8357.739f, 1482.9305f, 150.9125f }, { -8544.15f, 1481.06f, 276.202f } } };
std::array<Position, 6> const DeathwingLeg3 =
{ {
    { -8562.12f, 1483.93f, 283.795f },
    { -8644.45f, 1499.07f, 312.923f },
    { -8707.98f, 1559.36f, 312.923f },
    { -8689.69f, 1657.08f, 312.923f },
    { -8565.21f, 1675.97f, 285.023f },
    { -8311.69f, 1501.69f, 93.4831f }
} };
std::array<Position, 4> const DeathwingLeg4 =
{ {
    { -8262.02f, 1468.5f, 93.7929f },
    { -8140.4f, 1405.29f, 89.0123f },
    { -7904.96f, 1380.62f, 89.0123f },
    { -7736.61f, 1402.56f, 89.0123f }
} };

float constexpr DeathwingFlightSpeed = 50.0f;

// Sounds of the flyover, all played to the player alone (the sniff has them as object sounds of the player). The crowd
// cheers the score as he is summoned, he roars as legs 1 and 2 start and as he attacks (the fourth roar is 69988), and the
// crowd screams every 3 seconds from the third second on, the last time as he leaves.
enum FourthAndGoalSounds
{
    SOUND_CROWD_CHEER       = 8574,
    SOUND_DEATHWING_ROAR_1  = 23227,
    SOUND_DEATHWING_ROAR_2  = 23228,
    SOUND_DEATHWING_ROAR_3  = 23229,
    SOUND_CROWD_SCREAM_1    = 14556,
    SOUND_CROWD_SCREAM_3    = 14558,
    SOUND_CROWD_SCREAM_4    = 14559
};

std::array<uint32, 8> const DeathwingCrowdScreams =
{
    SOUND_CROWD_SCREAM_3, SOUND_CROWD_SCREAM_3, SOUND_CROWD_SCREAM_1, SOUND_CROWD_SCREAM_3,
    SOUND_CROWD_SCREAM_3, SOUND_CROWD_SCREAM_1, SOUND_CROWD_SCREAM_4, SOUND_CROWD_SCREAM_3
};

enum FourthAndGoalDeathwing
{
    SAY_DEATHWING_SUN_HAS_SET   = 0,    // yell as he turns west over the pitch (leg 2)
    SAY_DEATHWING_MOUNT_KAJARO  = 1,    // boss whisper to the player as he comes back (end of leg 3)

    POINT_DEATHWING_LEG_1 = 1,
    POINT_DEATHWING_LEG_2,
    POINT_DEATHWING_LEG_3,
    POINT_DEATHWING_LEG_4
};

// 66322 - Fourth and Goal: Summon Deathwing
// The spell's destination is a nearby entry (the bunny of `conditions`), but retail creates him east of the pitch.
class spell_kezan_summon_deathwing : public SpellScript
{
    void SetDest(SpellDestination& dest)
    {
        dest.Relocate(FourthAndGoalDeathwingSpawn);
    }

    void Register() override
    {
        OnDestinationTargetSelect += SpellDestinationTargetSelectFn(spell_kezan_summon_deathwing::SetDest, EFFECT_0, TARGET_DEST_NEARBY_ENTRY);
    }
};

struct npc_kezan_fourth_and_goal_deathwing : public ScriptedAI
{
    npc_kezan_fourth_and_goal_deathwing(Creature* creature) : ScriptedAI(creature) { }

    void IsSummonedBy(WorldObject* summoner) override
    {
        PhasingHandler::InheritPhaseShift(me, summoner);
        me->UpdateObjectVisibility();
        // The loop of leg 3 takes him about 450 yards from the pitch, out of the cells updated around the player: without
        // this his spline stops there, leg 3 never ends and the player is never put out of the shredder
        me->setActive(true);

        _summonerGuid = summoner->GetGUID();
        me->SetReactState(REACT_PASSIVE);
        me->SetCanFly(true);
        me->SetDisableGravity(true);
        PlaySound(SOUND_CROWD_CHEER);
        _scheduler.Schedule(1500ms, [this](TaskContext /*context*/)
        {
            PlaySound(SOUND_DEATHWING_ROAR_1);
            Fly(DeathwingLeg1, POINT_DEATHWING_LEG_1);
        });
        _scheduler.Schedule(3s, [this](TaskContext context)
        {
            PlaySound(DeathwingCrowdScreams[context.GetRepeatCounter()]);
            if (context.GetRepeatCounter() + 1 < DeathwingCrowdScreams.size())
                context.Repeat(3s);
        });
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type != EFFECT_MOTION_TYPE)
            return;

        switch (id)
        {
            case POINT_DEATHWING_LEG_1:
                Talk(SAY_DEATHWING_SUN_HAS_SET);
                PlaySound(SOUND_DEATHWING_ROAR_2);
                Fly(DeathwingLeg2, POINT_DEATHWING_LEG_2);
                break;
            case POINT_DEATHWING_LEG_2:
                PlaySound(SOUND_DEATHWING_ROAR_3);
                DoCastAOE(SPELL_DEATHWINGS_ATTACK, true);
                Fly(DeathwingLeg3, POINT_DEATHWING_LEG_3);
                break;
            case POINT_DEATHWING_LEG_3:
                if (Player* player = ObjectAccessor::GetPlayer(*me, _summonerGuid))
                    Talk(SAY_DEATHWING_MOUNT_KAJARO, player);
                DoCastSelf(SPELL_DEATHWING_SOUND_4, true);
                _scheduler.Schedule(1200ms, [this](TaskContext /*context*/)
                {
                    PlaySound(SOUND_CROWD_SCREAM_4);
                    Fly(DeathwingLeg4, POINT_DEATHWING_LEG_4);
                    _scheduler.Schedule(800ms, [this](TaskContext /*context*/)
                    {
                        ReleasePlayer();
                    });
                });
                break;
            case POINT_DEATHWING_LEG_4:
                me->DespawnOrUnsummon();
                break;
            default:
                break;
        }
    }

    void JustReachedHome() override { }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
    }

private:
    template <size_t N>
    void Fly(std::array<Position, N> const& points, uint32 pointId)
    {
        me->GetMotionMaster()->LaunchMoveSpline([&points](Movement::MoveSplineInit& init)
        {
            // The first point is replaced by the current position when the spline is launched
            Movement::PointsArray path(1);
            for (Position const& point : points)
                path.emplace_back(point.GetPositionX(), point.GetPositionY(), point.GetPositionZ());
            init.MovebyPath(path);
            init.SetSmooth();
            init.SetFly();
            init.SetVelocity(DeathwingFlightSpeed);
        }, pointId);
    }

    void PlaySound(uint32 soundKitId)
    {
        Player* player = ObjectAccessor::GetPlayer(*me, _summonerGuid);
        if (!player)
            return;

        DoWithPair(me, player, [soundKitId](WorldObject* /*self*/, WorldObject* target)
        {
            Player* player = target->ToPlayer();
            player->PlayObjectSound(soundKitId, player->GetGUID(), player);
        });
    }

    void ReleasePlayer()
    {
        Player* player = ObjectAccessor::GetPlayer(*me, _summonerGuid);
        if (!player)
            return;

        DoWithPair(me, player, [](WorldObject* /*self*/, WorldObject* target)
        {
            Player* player = target->ToPlayer();
            player->CastSpell(player, SPELL_CHARACTER_EARTHQUAKE, true);
            if (Unit* shredder = player->GetVehicleBase())
                if (shredder->GetEntry() == NPC_BILGEWATER_BUCCANEER_2)
                {
                    if (Vehicle* kit = shredder->GetVehicleKit())
                        if (Unit* ace = kit->GetPassenger(FOURTH_AND_GOAL_ACE_SEAT))
                            DoWithPair(shredder, ace, [](WorldObject* /*vehicle*/, WorldObject* homie)
                            {
                                homie->ToUnit()->ExitVehicle();
                            });
                    player->ExitVehicle();
                }

            player->m_Events.AddEventAtOffset([player]()
            {
                HomieTalk(player, NPC_IZZY_SUMMON, SAY_HOMIE_DEATHWING);
                HomieTalk(player, NPC_ACE_SUMMON, SAY_HOMIE_DEATHWING);
            }, 2150ms);
        });
    }

    ObjectGuid _summonerGuid;
    TaskScheduler _scheduler;
};

// 70051 - Kick Footbomb (the kick: a missile, 70052, along the shredder's aim)
// A kick aimed between the smokestacks comes down on the Fourth And Goal Target. On retail the footbomb flies into the
// arrow, vanishes there and Deathwing appears (player report). Here the shredder's aim is the client's, and the trace of a
// test (2026-12-06) showed every kick leaving at the upper pitch limit of vehicle 579 (45 degrees) and coming down 150 yards
// past and above the target, which the missile would only meet at about 32 degrees; the target has no
// CREATURE_TYPE_FLAG_COLLIDE_WITH_MISSILES to stop it on the way. So a kick whose line passes within
// KickAimTolerance of the target lands on it, whatever its pitch. Reconstructed: the exact retail rule is not known (no
// sniff); crediting every kick without the footbomb going anywhere near the target would be wrong.
float constexpr KickAimTolerance = 12.0f;

class spell_kezan_kick_footbomb_launch : public SpellScript
{
    void HandleBeforeCast()
    {
        WorldLocation const* dest = GetExplTargetDest();
        if (!dest)
            return;

        Unit* caster = GetCaster();
        Creature* target = caster->FindNearestCreature(NPC_FOURTH_AND_GOAL_TARGET, 250.0f);
        if (!target)
            return;

        // The aim line runs from the kicker to where the client put the footbomb down
        Position const& src = *caster;
        float aim = src.GetAbsoluteAngle(dest);
        float toTarget = src.GetAbsoluteAngle(target);
        float diff = Position::NormalizeOrientation(toTarget - aim);
        float targetDist = src.GetExactDist2d(target);
        if (std::cos(diff) <= 0.0f || std::fabs(targetDist * std::sin(diff)) > KickAimTolerance)
            return;

        SetExplTargetDest(WorldLocation(target->GetMapId(), target->GetPositionX(), target->GetPositionY(), target->GetPositionZ(),
            dest->GetOrientation()));
    }

    void Register() override
    {
        BeforeCast += SpellCastFn(spell_kezan_kick_footbomb_launch::HandleBeforeCast);
    }
};

// 70052 - Kick Footbomb (where the kicked footbomb comes down)
// Scores when it comes down on the Fourth And Goal Target (spell_kezan_kick_footbomb_launch puts a well aimed kick there).
// The area search of the spell also hits the target (npc_kezan_fourth_and_goal_target); this credits from the landing
// point itself, so the kick does not depend on that search finding the uninteractible, invisible target.
class spell_kezan_kick_footbomb : public SpellScript
{
    void HandleAfterCast() const
    {
        Unit* caster = GetCaster();
        WorldLocation const* dest = GetExplTargetDest();
        if (!dest)
            return;

        Creature* goal = caster->FindNearestCreature(NPC_FOURTH_AND_GOAL_TARGET, 250.0f);
        if (!goal || goal->GetExactDist(dest) > 5.0f)
            return;

        Player* player = caster->IsPlayer() ? caster->ToPlayer() : GetPlayerPassenger(caster);
        if (!player)
            return;

        DoWithPair(caster, player, [](WorldObject* /*self*/, WorldObject* target)
        {
            target->ToPlayer()->KilledMonsterCredit(NPC_FOURTH_AND_GOAL_TARGET);
        });
    }

    void Register() override
    {
        AfterCast += SpellCastFn(spell_kezan_kick_footbomb::HandleAfterCast);
    }
};

// 69987 - Necessary Roughness: Despawn Summoned Steamwheedle Sharks
class spell_kezan_despawn_sharks : public SpellScript
{
    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        if (Creature* shark = GetHitCreature())
            if (TempSummon* summon = shark->ToTempSummon())
                if (summon->GetSummonerGUID() == GetCaster()->GetGUID())
                    shark->DespawnOrUnsummon();
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_kezan_despawn_sharks::HandleScript, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

/*######
## Life Savings (14126)
######*/

enum LifeSavings
{
    NPC_SASSY_HARDWRENCH        = 37680,

    SPELL_LIFE_SAVINGS_COMPLETE = 91847,
    SPELL_LIFE_SAVINGS_TELEPORT = 74100,
    SPELL_LIFE_SAVINGS_HOT_ROD_RAM = 70329,
    SPELL_HOT_ROD_SKID          = 70325,
    NPC_ELM_BUNNY               = 24110,

    MOVIE_LIFE_SAVINGS          = 22,

    TALK_SASSY_GO_AROUND        = 0,
    TALK_SASSY_OUT_OF_THE_WAY   = 1,
    TALK_SASSY_DOUBLE_CROSSED   = 2
};

// Hot Rod's road from the KTC Headquarters to the docks, as on a retail sniff (12.1.7.71586): where the car was each time it
// re-pathed (about once a second at 20 yd/s), then the one spline it drives from the bridge to the dock at 25 yd/s, then
// the short step it takes as it skids
uint32 constexpr END_HOT_ROD_BRIDGE_NODE = 21;
std::array<Position, 51> const EndHotRodPath =
{ {
    { -8396.06f, 1338.49f, 102.06f }, { -8382.98f, 1347.78f, 102.07f }, { -8368.05f, 1348.14f, 100.89f }, { -8347.83f, 1340.45f, 91.76f },
    { -8328.63f, 1327.72f, 87.37f }, { -8316.21f, 1318.87f, 87.48f }, { -8297.37f, 1308.05f, 78.29f }, { -8286.53f, 1302.99f, 68.20f },
    { -8268.33f, 1296.75f, 54.28f }, { -8240.51f, 1292.18f, 40.05f }, { -8225.65f, 1291.57f, 34.95f }, { -8202.14f, 1291.81f, 29.76f },
    { -8180.63f, 1294.63f, 26.80f }, { -8156.42f, 1296.73f, 23.66f }, { -8141.87f, 1295.05f, 21.52f }, { -8125.40f, 1319.49f, 18.32f },
    { -8120.09f, 1336.60f, 17.35f }, { -8121.74f, 1351.33f, 17.70f }, { -8121.17f, 1366.30f, 21.27f }, { -8121.26f, 1381.50f, 23.59f },
    { -8114.97f, 1419.55f, 15.91f }, { -8108.86f, 1457.72f, 9.97f }, { -8121.10f, 1472.69f, 10.54f }, { -8122.35f, 1499.94f, 11.04f },
    { -8104.85f, 1530.19f, 9.54f }, { -8095.60f, 1572.19f, 9.04f }, { -8095.10f, 1604.19f, 8.79f }, { -8094.35f, 1641.44f, 9.54f },
    { -8101.60f, 1686.19f, 14.79f }, { -8112.35f, 1697.94f, 18.79f }, { -8124.35f, 1710.19f, 27.04f }, { -8133.85f, 1725.94f, 33.04f },
    { -8137.10f, 1736.44f, 34.79f }, { -8137.85f, 1745.69f, 35.29f }, { -8134.10f, 1759.44f, 34.04f }, { -8126.35f, 1771.19f, 31.54f },
    { -8113.10f, 1783.69f, 28.54f }, { -8101.35f, 1795.19f, 31.29f }, { -8085.35f, 1821.19f, 39.29f }, { -8070.60f, 1822.94f, 42.79f },
    { -8055.60f, 1822.19f, 43.04f }, { -8040.60f, 1822.44f, 41.79f }, { -8024.60f, 1821.69f, 35.54f }, { -8000.85f, 1821.19f, 24.79f },
    { -7976.60f, 1829.94f, 14.04f }, { -7956.85f, 1834.69f, 9.79f }, { -7934.60f, 1834.94f, 6.54f }, { -7902.35f, 1836.19f, 5.29f },
    { -7885.85f, 1835.69f, 4.79f }, { -7849.34f, 1841.15f, 7.61f }, { -7850.13f, 1841.50f, 7.50f }
} };
uint32 constexpr END_HOT_ROD_SKID_NODE = 49;
static_assert(END_HOT_ROD_SKID_NODE + 2 == 51, "skid node is the second-last node of EndHotRodPath");

// 37676 - Hot Rod: Sassy drives the player to the docks, where Gallywix is waiting. As on a retail sniff (12.1.7.71586): two legs,
// each one smooth spline (20 yd/s to the bridge, 25 yd/s from there to the dock) with no stop between them. The player
// carries the ram aura for the whole ride (citizens and villa mooks in the way get knocked aside). At the dock the car skids,
// and 1.6 s later Sassy and the player are set down beside it.
struct npc_kezan_end_hot_rod : public ScriptedAI
{
    static constexpr uint32 POINT_BRIDGE = 1;
    static constexpr uint32 POINT_DOCK = 2;

    npc_kezan_end_hot_rod(Creature* creature) : ScriptedAI(creature) { }

    void EnterEvadeMode(EvadeReason /*why*/) override { }
    void OnCharmed(bool /*isNew*/) override { }

    void PassengerBoarded(Unit* passenger, int8 /*seatId*/, bool apply) override
    {
        if (!passenger->IsPlayer())
            return;

        if (!apply)
        {
            passenger->RemoveAurasDueToSpell(SPELL_LIFE_SAVINGS_HOT_ROD_RAM);
            return;
        }

        if (_rideStarted)
            return;

        _rideStarted = true;
        me->SetReactState(REACT_PASSIVE);
        // Retail's moves for this car carry the Steering spline flag (the client turns the car's nose along the curve)
        me->SetNpcFlag2(UNIT_NPC_FLAG_2_STEERING);
        passenger->CastSpell(passenger, SPELL_LIFE_SAVINGS_HOT_ROD_RAM, true);
        DriveLeg(POINT_BRIDGE, 0, END_HOT_ROD_BRIDGE_NODE, 20.0f);
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type != EFFECT_MOTION_TYPE)
            return;

        if (id == POINT_BRIDGE)
        {
            // Retail: both lines at the bridge, and the car drives straight on to the dock, faster
            SassyTalk(TALK_SASSY_GO_AROUND);
            SassyTalk(TALK_SASSY_OUT_OF_THE_WAY);
            // Retail sends this leg as one parabolic spline (gravity 72.75, from 24775 of 26258 ms): the car leaps the gap to the dock
            DriveLeg(POINT_DOCK, END_HOT_ROD_BRIDGE_NODE + 1, END_HOT_ROD_SKID_NODE, 25.0f, 72.75f, 24775.0f / 26258.0f);
        }
        else if (id == POINT_DOCK)
        {
            // The car skids at the bunny on the dock as Sassy sees Gallywix
            if (Creature* bunny = me->FindNearestCreature(NPC_ELM_BUNNY, 50.0f))
                CastAt(me, bunny, SPELL_HOT_ROD_SKID);
            SassyTalk(TALK_SASSY_DOUBLE_CROSSED);
            me->GetMotionMaster()->MovePoint(0, EndHotRodPath[END_HOT_ROD_SKID_NODE + 1], false);

            _scheduler.Schedule(1600ms, [this](TaskContext /*task*/)
            {
                if (Vehicle* kit = me->GetVehicleKit())
                    kit->RemoveAllPassengers();
                // Our choice: retail data does not show what happens to the empty car
                me->DespawnOrUnsummon(3s);
            });
        }
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
    }

private:
    void DriveLeg(uint32 pointId, uint32 firstNode, uint32 lastNode, float speed, float jumpGravity = 0.0f, float jumpStart = 0.0f)
    {
        Movement::PointsArray points;
        points.emplace_back(me->GetPositionX(), me->GetPositionY(), me->GetPositionZ());
        for (uint32 i = firstNode; i <= lastNode; ++i)
            points.emplace_back(EndHotRodPath[i].GetPositionX(), EndHotRodPath[i].GetPositionY(), EndHotRodPath[i].GetPositionZ());

        me->GetMotionMaster()->LaunchMoveSpline([points = std::move(points), speed, jumpGravity, jumpStart](Movement::MoveSplineInit& init)
        {
            init.MovebyPath(points);
            init.SetWalk(false);
            init.SetVelocity(speed);
            if (jumpGravity > 0.0f)
                init.SetParabolicVerticalAcceleration(jumpGravity, jumpStart);
        }, pointId, MOTION_PRIORITY_NORMAL, EFFECT_MOTION_TYPE);
    }

    void SassyTalk(uint8 id)
    {
        Vehicle* kit = me->GetVehicleKit();
        if (!kit)
            return;

        Creature* sassy = nullptr;
        for (auto const& [seatId, seat] : kit->Seats)
            if (seat.Passenger.Guid.GetEntry() == NPC_SASSY_HARDWRENCH)
                sassy = ObjectAccessor::GetCreature(*me, seat.Passenger.Guid);

        if (!sassy || !sassy->IsAIEnabled())
            return;

        Player* player = GetPlayerPassenger(me);
        DoWithPair(me, sassy, [id, playerGuid = player ? player->GetGUID() : ObjectGuid::Empty](WorldObject* /*self*/, WorldObject* target)
        {
            Creature* sassy = target->ToCreature();
            sassy->AI()->Talk(id, ObjectAccessor::GetPlayer(*sassy, playerGuid));
        });
    }

    TaskScheduler _scheduler;
    bool _rideStarted = false;
};

// Life Savings: Quest Complete (91847) plays the movie of the yacht's escape; the player wakes up on the Lost Isles
// The Fiery Boulder bunnies (43359) of the burning party hang over the volcano, 150-600 yd from where the later Kezan quests
// are done; on retail they rain boulders on the whole zone. Their grids would only load with a player within about 100 yd,
// so load them as a player enters Kezan; the bunnies keep themselves active from then on (SmartAI SET_ACTIVE).
class player_kezan_fire_rain : public PlayerScript
{
public:
    player_kezan_fire_rain() : PlayerScript("player_kezan_fire_rain") { }

    static constexpr uint32 MAP_KEZAN = 648;
    static constexpr uint32 ZONE_KEZAN = 4737;

    void OnUpdateZone(Player* player, uint32 newZone, uint32 /*newArea*/) override
    {
        if (newZone != ZONE_KEZAN || !player->IsInWorld() || player->GetMapId() != MAP_KEZAN)
            return;

        Map* map = player->GetMap();
        // Loading a grid is a map-wide write: never from a partition worker
        if (map->CurrentFanOutShardForThisMap())
            return;

        for (Position const& pos : FireRainGridAnchors)
            if (!map->IsGridLoaded(pos.GetPositionX(), pos.GetPositionY()))
                map->LoadGrid(pos.GetPositionX(), pos.GetPositionY());
    }

private:
    // One point in each grid that holds fire rain bunnies
    static inline std::array<Position, 2> const FireRainGridAnchors =
    { {
        { -8600.0f, 1400.0f, 0.0f },
        { -8600.0f, 1620.0f, 0.0f }
    } };
};

class player_kezan_life_savings : public PlayerScript
{
public:
    player_kezan_life_savings() : PlayerScript("player_kezan_life_savings") { }

    void OnMovieComplete(Player* player, uint32 movieId) override
    {
        if (movieId != MOVIE_LIFE_SAVINGS || !player->HasAura(SPELL_LIFE_SAVINGS_COMPLETE))
            return;

        player->RemoveAurasDueToSpell(SPELL_LIFE_SAVINGS_COMPLETE);
        player->CastSpell(player, SPELL_LIFE_SAVINGS_TELEPORT, true);
    }
};

void AddSC_kezan()
{
    // Rolling with my Homies
    RegisterCreatureAI(npc_kezan_hot_rod);
    RegisterSpellScript(spell_kezan_hot_rod_radio);
    RegisterSpellScript(spell_kezan_hot_rod_knockback);
    new at_kezan_homie_pick_up();
    RegisterCreatureAI(npc_kezan_homie_summon);
    RegisterCreatureAI(npc_kezan_citizen);

    // Life of the Party
    RegisterCreatureAI(npc_kezan_partygoer);
    RegisterCreatureAI(npc_kezan_panicked_partygoer);
    RegisterCreatureAI(npc_kezan_pool_partygoer);
    RegisterCreatureAI(npc_kezan_pirate_party_crasher);
    RegisterSpellScript(spell_kezan_life_of_the_party_serve);
    RegisterSpellScript(spell_kezan_fireworks);

    // The Great Bank Heist, Waltz Right In, Liberate the Kaja'mite
    RegisterSpellScript(spell_kezan_great_bank_heist_vault_interact);
    RegisterCreatureAI(npc_kezan_first_bank_vault);
    RegisterSpellScript(spell_kezan_hobart_cap_of_mook_foolery);
    RegisterSpellScript(spell_kezan_kablooey_bombs);

    // 447
    RegisterSpellScript(spell_kezan_summon_gasbot);
    RegisterSpellScript(spell_kezan_447_master);
    RegisterSpellScript(spell_kezan_447_despawn);
    RegisterCreatureAI(npc_kezan_gasbot);

    // Necessary Roughness, Fourth and Goal
    new quest_kezan_fourth_and_goal();
    RegisterCreatureAI(npc_kezan_bilgewater_buccaneer);
    RegisterCreatureAI(npc_kezan_steamwheedle_shark);
    RegisterCreatureAI(npc_kezan_fourth_and_goal_target);
    RegisterCreatureAI(npc_kezan_fourth_and_goal_deathwing);
    RegisterSpellScript(spell_kezan_summon_deathwing);
    new quest_kezan_the_new_you();
    new quest_kezan_the_uninvited_guest();
    RegisterSpellScript(spell_kezan_first_fiery_boulder);
    RegisterSpellScript(spell_kezan_kaja_cola);
    RegisterSpellScript(spell_kezan_summon_fourth_and_goal_shredder);
    RegisterSpellScript(spell_kezan_despawn_sharks);
    RegisterSpellScript(spell_kezan_necessary_roughness_ride);
    RegisterSpellScript(spell_kezan_kick_footbomb_launch);
    RegisterSpellScript(spell_kezan_kick_footbomb);

    // Life Savings
    RegisterCreatureAI(npc_kezan_end_hot_rod);
    new player_kezan_life_savings();
    new player_kezan_fire_rain();
}
