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

#include <array>
#include <list>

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

HomieData const* GetHomieBySummon(uint32 summonEntry)
{
    for (HomieData const& homie : Homies)
        if (homie.SummonEntry == summonEntry)
            return &homie;
    return nullptr;
}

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
        bool rewarded = player->GetQuestStatus(QUEST_ROLLING_WITH_MY_HOMIES) == QUEST_STATUS_REWARDED;
        for (HomieData const& homie : Homies)
        {
            if (Creature* summon = FindSummonOf(me, homie.SummonEntry, player->GetGUID(), 50.0f))
            {
                // Picked up earlier: back into the car, on their own seat
                int8 seat = homie.Seat;
                DoWithPair(me, summon, [seat](WorldObject* car, WorldObject* target)
                {
                    target->ToCreature()->EnterVehicle(car->ToUnit(), seat);
                });
            }
            else if (rewarded)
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

        if (Unit* car = player->GetVehicleBase())
            if (car->GetEntry() == NPC_HOT_ROD)
            {
                int8 seat = homie->Seat;
                DoWithPair(me, car, [seat](WorldObject* self, WorldObject* target)
                {
                    self->ToCreature()->EnterVehicle(target->ToUnit(), seat);
                });
            }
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
                        DoWithPair(me, victim, [](WorldObject* self, WorldObject* target)
                        {
                            if (!self->ToCreature()->GetVictim())
                                self->ToCreature()->AI()->AttackStart(target->ToUnit());
                        });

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

    ObjectGuid _ownerGuid;
    bool _seated = false;
    uint32 _chatterTimer = 0;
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
    TALK_FOOD                       = 9
};

// As on a retail sniff (12.1.7.71586): while waiting each need has its own animation (holding a glass or a plate,
// cheering for fireworks, dancing; the one who needs a bucket stands dazed and drunk). Once happy, the partygoer keeps it
// for about 4 s and then stops; a served one casts its thank-you spell on the player (bubbly, dance, hors d'oeuvres),
// and the one handed a bucket throws up into it, stunned, for those 4 s.
struct PartygoerNeed
{
    uint32 FixSpell;
    uint32 NeedAura;
    uint8 NeedTalk;
    uint8 ThanksTalk;
    Emote NeedEmoteState;
    uint32 ThanksSpell;
    SpellCustomErrors WrongButtonError;
};

std::array<PartygoerNeed, 5> const PartygoerNeeds =
{ {
    { SPELL_DRINK, SPELL_NEED_DRINK, TALK_NEED_DRINK, TALK_DRINK,
        EMOTE_STATE_EAT_NO_SHEATHE, SPELL_PC_BUBBLY, SPELL_CUSTOM_ERROR_PARTYGOER_MORE_BUBBLY },
    { SPELL_BUCKET, SPELL_NEED_BUCKET, TALK_NEED_BUCKET, TALK_BUCKET,
        EMOTE_ONESHOT_NONE, 0, SPELL_CUSTOM_ERROR_PARTYGOER_NEED_BUCKET },
    { SPELL_DANCE, SPELL_NEED_DANCE, TALK_NEED_DANCE, TALK_DANCE,
        EMOTE_STATE_DANCE, SPELL_PC_DANCE, SPELL_CUSTOM_ERROR_PARTYGOER_WANT_TO_DANCE },
    { SPELL_FIREWORKS, SPELL_NEED_FIREWORKS, TALK_NEED_FIREWORKS, TALK_FIREWORKS,
        EMOTE_STATE_READY1H, 0, SPELL_CUSTOM_ERROR_PARTYGOER_WANT_FIREWORKS },
    { SPELL_FOOD, SPELL_NEED_FOOD, TALK_NEED_FOOD, TALK_FOOD,
        EMOTE_STATE_EAT_NO_SHEATHE, SPELL_PC_HORS_DOEUVRES, SPELL_CUSTOM_ERROR_PARTYGOER_WANT_APPETIZER }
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

// 35202 - Kezan Partygoer (Pirate Party Crashers): as on a retail sniff (12.1.7.71586), the guests cower and keep running
// about in panic while the pirates storm the party, with a new short dash every second or so (median 0.8 s)
struct npc_kezan_panicked_partygoer : public ScriptedAI
{
    npc_kezan_panicked_partygoer(Creature* creature) : ScriptedAI(creature) { }

    static constexpr float PanicRadius = 8.0f;

    void JustAppeared() override
    {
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

struct VaultStep
{
    uint32 Spell;
    uint8 Talk;
};

std::array<VaultStep, 5> const VaultSteps =
{ {
    { SPELL_BLASTCRACKERS,      TALK_VAULT_USE_BLASTCRACKERS },
    { SPELL_KAJAMITE_DRILL,     TALK_VAULT_USE_DRILL         },
    { SPELL_EAR_O_SCOPE,        TALK_VAULT_USE_EAR_O_SCOPE   },
    { SPELL_INFINIFOLD_LOCKPICK, TALK_VAULT_USE_LOCKPICK     },
    { SPELL_AMAZING_G_RAY,      TALK_VAULT_USE_G_RAY         }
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
        me->SetMaxPower(POWER_MANA, 100);
        me->SetPower(POWER_MANA, 0);
        me->SetControlled(true, UNIT_STATE_ROOT);

        _scheduler
            .Schedule(1s, [this](TaskContext /*context*/) { VaultTalk(TALK_VAULT_INTRO_1); })
            .Schedule(6s, [this](TaskContext /*context*/) { VaultTalk(TALK_VAULT_INTRO_2); })
            .Schedule(13s, [this](TaskContext /*context*/) { VaultTalk(TALK_VAULT_INTRO_3); })
            .Schedule(20s, [this](TaskContext /*context*/) { VaultTalk(TALK_VAULT_INTRO_4); })
            .Schedule(23s, [this](TaskContext /*context*/) { NextStep(); });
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
            VaultTalk(VaultSteps[_step].Talk);
            CastAt(me, player, SPELL_TIMER);
            _waitingForTool = true;

            _scheduler.Schedule(5s, [this](TaskContext /*context*/)
            {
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
    NPC_MOOK_DISGUISE = 48925
};

// 67435 - Hobart's Ingenious Cap of Mook Foolery: the mook disguise rides the player, who gets its vehicle id
class spell_kezan_hobart_cap_of_mook_foolery : public AuraScript
{
    void AfterApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Unit* target = GetTarget();
        if (Creature* disguise = target->SummonCreature(NPC_MOOK_DISGUISE, target->GetPosition(), TEMPSUMMON_MANUAL_DESPAWN))
            disguise->EnterVehicle(target);
    }

    void AfterRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Unit* target = GetTarget();
        if (Creature* disguise = FindSummonOf(target, NPC_MOOK_DISGUISE, target->GetGUID(), 10.0f))
            DoWithPair(target, disguise, [](WorldObject* /*owner*/, WorldObject* summon) { summon->ToCreature()->DespawnOrUnsummon(); });
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(spell_kezan_hobart_cap_of_mook_foolery::AfterApply, EFFECT_1, SPELL_AURA_SET_VEHICLE_ID,
            AURA_EFFECT_HANDLE_REAL);
        AfterEffectRemove += AuraEffectRemoveFn(spell_kezan_hobart_cap_of_mook_foolery::AfterRemove, EFFECT_1, SPELL_AURA_SET_VEHICLE_ID,
            AURA_EFFECT_HANDLE_REAL);
    }
};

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

        // Only 35063 has lines
        if (me->GetEntry() == NPC_KEZAN_CITIZEN_WANDERER && roll_chance_i(50))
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
    static constexpr uint32 NPC_KEZAN_CITIZEN_WANDERER = 35063;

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

    SPELL_GASBOT_GAS_STREAM     = 70256,
    SPELL_GASBOT_EXPLOSION      = 70259,
    SPELL_GASBOT_EXPLOSION_FIRE = 70262,
    SPELL_GASBOT_MASTER         = 70254,

    POINT_GASBOT_HEADQUARTERS   = 1
};

Position const GasbotTargetPos = { -8423.85f, 1365.88f, 104.7f };

// 70253 - 447: AICast Gasbot Master (cast by the Gasbot Control Panel)
class spell_kezan_summon_gasbot : public SpellScript
{
    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        // 447: Summon Gasbot (70252) targets a nearby entry no data confirms, so the gasbot is summoned directly
        Unit* caster = GetCaster();
        caster->SummonCreature(NPC_GASBOT, caster->GetPosition(), TEMPSUMMON_TIMED_DESPAWN, 60s);
        caster->CastSpell(caster, SPELL_GASBOT_MASTER, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_kezan_summon_gasbot::HandleScript, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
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
        _scheduler.Schedule(500ms, [this](TaskContext /*context*/)
        {
            me->GetMotionMaster()->MovePoint(POINT_GASBOT_HEADQUARTERS, GasbotTargetPos);
        });
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type != POINT_MOTION_TYPE || id != POINT_GASBOT_HEADQUARTERS || _done)
            return;

        _done = true;
        DoCastSelf(SPELL_GASBOT_EXPLOSION, true);
        DoCastSelf(SPELL_GASBOT_EXPLOSION_FIRE, true);
        if (Player* player = ObjectAccessor::GetPlayer(*me, _playerGuid))
            DoWithPair(me, player, [](WorldObject* /*self*/, WorldObject* target)
            {
                target->ToPlayer()->KilledMonsterCredit(NPC_GASBOT);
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

Position const FourthAndGoalStartPos = { -8250.910156f, 1484.290039f, 41.499901f, 3.124140f };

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
                player->ExitVehicle();
                // The player's own event queue: the teleport lands before the field-goal shredder is summoned at the tee
                player->m_Events.AddEventAtOffset([player]()
                {
                    player->NearTeleportTo(FourthAndGoalStartPos);
                    player->m_Events.AddEventAtOffset([player]()
                    {
                        player->CastSpell(player, SPELL_SUMMON_BILGWATER_BUCCANEER_2, true);
                    }, 1s);
                }, 1s);
                break;
            case QUEST_STATUS_COMPLETE:
                player->CastSpell(player, SPELL_SUMMON_DEATHWING, true);
                break;
            default:
                break;
        }
    }
};

// 37213: boss whisper to the player as the field-goal shredder is boarded
uint8 constexpr SAY_FOURTH_AND_GOAL_KICK = 0;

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
        if (me->GetEntry() != NPC_BILGEWATER_BUCCANEER_2)
            return;

        if (Player* player = summoner->ToPlayer())
            Talk(SAY_FOURTH_AND_GOAL_KICK, player);

        if (Player* player = summoner->ToPlayer())
            DoWithPair(me, player, [](WorldObject* self, WorldObject* target)
            {
                Player* player = target->ToPlayer();
                player->EnterVehicle(self->ToUnit());
                player->AddAuraVision(FourthAndGoalAuraVision);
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
                    player->CastSpell(player, SPELL_DESPAWN_SHARKS, true);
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
                    player->ExitVehicle();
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

    MOVIE_LIFE_SAVINGS          = 22,

    TALK_SASSY_GO_AROUND        = 0,
    TALK_SASSY_OUT_OF_THE_WAY   = 1,
    TALK_SASSY_DOUBLE_CROSSED   = 2
};

// Hot Rod's road from the KTC Headquarters to the docks
std::array<Position, 48> const EndHotRodPath =
{ {
    { -8424.31f, 1334.04f, 102.364f }, { -8395.26f, 1339.11f, 101.928f }, { -8377.55f, 1350.08f, 102.145f }, { -8363.19f, 1347.12f, 100.045f },
    { -8344.14f, 1338.37f, 89.6854f }, { -8320.57f, 1321.89f, 87.9474f }, { -8307.73f, 1313.42f, 84.2066f }, { -8295.22f, 1307.14f, 76.8203f },
    { -8274.81f, 1298.73f, 58.8299f }, { -8250.19f, 1293.47f, 44.3981f }, { -8213.84f, 1291.52f, 31.8984f }, { -8190.75f, 1292.87f, 28.6014f },
    { -8164.21f, 1296.02f, 24.5870f }, { -8140.45f, 1297.16f, 21.0370f }, { -8133.45f, 1297.25f, 20.4148f }, { -8130.83f, 1312.85f, 19.2280f },
    { -8125.35f, 1357.09f, 18.6857f }, { -8122.24f, 1383.68f, 23.6738f }, { -8119.39f, 1402.93f, 21.8595f }, { -8112.72f, 1436.86f, 11.3698f },
    { -8108.13f, 1466.51f, 10.0960f }, { -8119.96f, 1482.16f, 10.4551f }, { -8105.09f, 1496.53f, 9.99180f }, { -8101.60f, 1537.49f, 9.30604f },
    { -8100.56f, 1564.91f, 8.77478f }, { -8099.34f, 1605.21f, 8.71264f }, { -8099.08f, 1633.49f, 8.99040f }, { -8100.52f, 1667.15f, 11.9768f },
    { -8105.33f, 1693.50f, 15.5051f }, { -8122.26f, 1707.98f, 25.4757f }, { -8134.12f, 1724.65f, 32.6605f }, { -8137.79f, 1743.64f, 35.0798f },
    { -8128.81f, 1768.88f, 32.0084f }, { -8111.32f, 1785.55f, 28.8177f }, { -8100.22f, 1798.32f, 31.8748f }, { -8082.41f, 1822.76f, 40.0052f },
    { -8067.03f, 1823.19f, 42.8797f }, { -8041.84f, 1822.83f, 41.9796f }, { -8019.45f, 1822.06f, 32.2842f }, { -7995.66f, 1821.51f, 22.5476f },
    { -7977.23f, 1828.20f, 14.1152f }, { -7961.44f, 1833.92f, 10.3923f }, { -7947.59f, 1835.62f, 6.62476f }, { -7922.40f, 1835.76f, 5.69160f },
    { -7901.27f, 1835.24f, 4.90805f }, { -7881.67f, 1834.74f, 4.18200f }, { -7875.67f, 1835.35f, 9.73849f }, { -7863.19f, 1837.04f, 15.3964f }
} };

// 37676 - Hot Rod: Sassy drives the player to the docks, where Gallywix is waiting
struct npc_kezan_end_hot_rod : public EscortAI
{
    npc_kezan_end_hot_rod(Creature* creature) : EscortAI(creature) { }

    void EnterEvadeMode(EvadeReason /*why*/) override { }
    void OnCharmed(bool /*isNew*/) override { }

    void PassengerBoarded(Unit* passenger, int8 /*seatId*/, bool apply) override
    {
        if (!apply || !passenger->IsPlayer() || _rideStarted)
            return;

        _rideStarted = true;
        me->AddUnitState(UNIT_STATE_IGNORE_PATHFINDING);
        me->SetSpeed(MOVE_RUN, 20.0f);
        for (uint32 i = 0; i < EndHotRodPath.size(); ++i)
            AddWaypoint(i, EndHotRodPath[i].GetPositionX(), EndHotRodPath[i].GetPositionY(), EndHotRodPath[i].GetPositionZ(), true);
        SetDespawnAtEnd(false);
        Start(false, passenger->GetGUID());
    }

    void WaypointReached(uint32 waypointId, uint32 /*pathId*/) override
    {
        switch (waypointId)
        {
            case 3:
                SassyTalk(TALK_SASSY_GO_AROUND);
                break;
            case 13:
                SassyTalk(TALK_SASSY_OUT_OF_THE_WAY);
                break;
            case 46:
                SassyTalk(TALK_SASSY_DOUBLE_CROSSED);
                break;
            case 47:
                me->KillSelf();
                break;
            default:
                break;
        }
    }

private:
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

    bool _rideStarted = false;
};

// Life Savings: Quest Complete (91847) plays the movie of the yacht's escape; the player wakes up on the Lost Isles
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
    new at_kezan_homie_pick_up();
    RegisterCreatureAI(npc_kezan_homie_summon);
    RegisterCreatureAI(npc_kezan_citizen);

    // Life of the Party
    RegisterCreatureAI(npc_kezan_partygoer);
    RegisterCreatureAI(npc_kezan_panicked_partygoer);
    RegisterSpellScript(spell_kezan_life_of_the_party_serve);
    RegisterSpellScript(spell_kezan_fireworks);

    // The Great Bank Heist, Waltz Right In, Liberate the Kaja'mite
    RegisterSpellScript(spell_kezan_great_bank_heist_vault_interact);
    RegisterCreatureAI(npc_kezan_first_bank_vault);
    RegisterSpellScript(spell_kezan_hobart_cap_of_mook_foolery);
    RegisterSpellScript(spell_kezan_kablooey_bombs);

    // 447
    RegisterSpellScript(spell_kezan_summon_gasbot);
    RegisterCreatureAI(npc_kezan_gasbot);

    // Necessary Roughness, Fourth and Goal
    new quest_kezan_fourth_and_goal();
    RegisterCreatureAI(npc_kezan_bilgewater_buccaneer);
    RegisterCreatureAI(npc_kezan_steamwheedle_shark);
    RegisterCreatureAI(npc_kezan_fourth_and_goal_target);
    RegisterCreatureAI(npc_kezan_fourth_and_goal_deathwing);
    RegisterSpellScript(spell_kezan_summon_deathwing);
    RegisterSpellScript(spell_kezan_despawn_sharks);
    RegisterSpellScript(spell_kezan_necessary_roughness_ride);
    RegisterSpellScript(spell_kezan_kick_footbomb_launch);
    RegisterSpellScript(spell_kezan_kick_footbomb);

    // Life Savings
    RegisterCreatureAI(npc_kezan_end_hot_rod);
    new player_kezan_life_savings();
}
