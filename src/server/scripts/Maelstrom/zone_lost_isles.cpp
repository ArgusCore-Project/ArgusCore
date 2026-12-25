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

// The Lost Isles (map 648, zone 4720), the second half of the goblin starting zone: the first island, from the crash
// on the beach (Don't Go Into the Light!) to Trading Up.

#include "ScriptMgr.h"
#include "CrossPartitionGuard.h"
#include "GameObject.h"
#include "GameObjectAI.h"
#include "MotionMaster.h"
#include "MoveSpline.h"
#include "MoveSplineInit.h"
#include "ObjectAccessor.h"
#include "PhasingHandler.h"
#include "Player.h"
#include "QuestDef.h"
#include "ScriptedCreature.h"
#include "ScriptedGossip.h"
#include "SpellAuraEffects.h"
#include "SpellInfo.h"
#include "SpellScript.h"
#include "TaskScheduler.h"
#include "TemporarySummon.h"
#include "ThreatManager.h"
#include "Vehicle.h"

#include <algorithm>
#include <array>
#include <deque>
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

// `player` casts `spellId` on itself, on the thread that may touch it
void PlayerSelfCast(WorldObject* from, Player* player, uint32 spellId)
{
    DoWithPair(from, player, [spellId](WorldObject* /*from*/, WorldObject* target)
    {
        target->ToPlayer()->CastSpell(target, spellId, true);
    });
}

// Kill credit for `player`, on the thread that may touch it
void CreditPlayer(WorldObject* from, Player* player, uint32 creditEntry, ObjectGuid creditGuid = ObjectGuid::Empty)
{
    DoWithPair(from, player, [creditEntry, creditGuid](WorldObject* /*from*/, WorldObject* target)
    {
        target->ToPlayer()->KilledMonsterCredit(creditEntry, creditGuid);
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
## Don't Go Into the Light! (14239)
######*/

enum DontGoIntoTheLight
{
    QUEST_DONT_GO_INTO_THE_LIGHT        = 14239,

    NPC_GEARGRINDER_GIZMO               = 36600,
    NPC_DOC_ZAPNOZZLE                   = 36608,

    SPELL_SUMMON_DOC_ZAPNOZZLE          = 69018,
    SPELL_JUMPER_CABLES                 = 69022,
    SPELL_DONT_GO_INTO_THE_LIGHT_DONE   = 69013,

    POINT_ZAPNOZZLE_SHORE               = 1,
    POINT_ZAPNOZZLE_JUMP_IN             = 2,
    POINT_ZAPNOZZLE_LEAVE               = 4,

    TALK_ZAPNOZZLE_GIZMO                = 0,
    TALK_ZAPNOZZLE_WHOLE_REASON         = 1,
    TALK_ZAPNOZZLE_STAY_BACK            = 2,
    TALK_ZAPNOZZLE_CLEAR                = 3,
    TALK_ZAPNOZZLE_ALL_IVE_GOT          = 4,
    TALK_ZAPNOZZLE_RIGHT_CHOICE         = 5,
    TALK_ZAPNOZZLE_MORE_SURVIVORS       = 6,

    TALK_GIZMO_THOUGHT_DEAD             = 1
};

// Retail: from the summon point he swims to the beach, then jumps up next to the player
std::array<Position, 2> const ZapnozzleSwimInPath =
{ {
    { 551.0347f, 3260.6128f, -0.624482f },
    { 538.48956f, 3271.2048f, -0.652259f }
} };
Position const ZapnozzleJumpInPos = { 537.135f, 3272.25f, 0.18f, 2.858162f };
// Retail swims off along the beach after the quest
std::array<Position, 4> const ZapnozzleLeavePath =
{ {
    { 537.9184f, 3269.9688f, -0.845323f },
    { 540.54865f, 3262.3333f, -0.678655f },
    { 559.8542f, 3208.1963f, -0.678655f },
    { 579.0174f, 3162.5486f, -0.678655f }
} };

// 69010 - Near Death!: the crash survivor lies on the beach until Doc Zapnozzle brings them back
class spell_lost_isles_near_death : public AuraScript
{
    void AfterApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Unit* target = GetTarget();
        if (!FindSummonOf(target, NPC_DOC_ZAPNOZZLE, target->GetGUID(), 50.0f))
            target->CastSpell(target, SPELL_SUMMON_DOC_ZAPNOZZLE, true);
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(spell_lost_isles_near_death::AfterApply, EFFECT_0, SPELL_AURA_MOD_STUN, AURA_EFFECT_HANDLE_REAL);
    }
};

// 36608 - Doc Zapnozzle: swims up, jump-starts the player and offers Don't Go Into the Light!
struct npc_lost_isles_doc_zapnozzle : public ScriptedAI
{
    npc_lost_isles_doc_zapnozzle(Creature* creature) : ScriptedAI(creature) { }

    void IsSummonedBy(WorldObject* summoner) override
    {
        _playerGuid = summoner->GetGUID();
        me->RemoveNpcFlag(UNIT_NPC_FLAG_QUESTGIVER);
        SwimPath(POINT_ZAPNOZZLE_SHORE, ZapnozzleSwimInPath.data(), ZapnozzleSwimInPath.size());
    }

    void SwimPath(uint32 pointId, Position const* path, size_t count)
    {
        Movement::PointsArray points;
        points.emplace_back(me->GetPositionX(), me->GetPositionY(), me->GetPositionZ());
        for (size_t i = 0; i < count; ++i)
            points.emplace_back(path[i].GetPositionX(), path[i].GetPositionY(), path[i].GetPositionZ());
        me->GetMotionMaster()->LaunchMoveSpline([points = std::move(points)](Movement::MoveSplineInit& init)
        {
            init.MovebyPath(points);
            init.SetWalk(false);
            init.SetFly();
        }, pointId, MOTION_PRIORITY_NORMAL, EFFECT_MOTION_TYPE);
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type != POINT_MOTION_TYPE && type != EFFECT_MOTION_TYPE)
            return;

        switch (id)
        {
            case POINT_ZAPNOZZLE_SHORE:
                me->GetMotionMaster()->MoveJump(ZapnozzleJumpInPos, 10.0f, 10.0f, POINT_ZAPNOZZLE_JUMP_IN);
                break;
            case POINT_ZAPNOZZLE_JUMP_IN:
                StartResuscitation();
                break;
            case POINT_ZAPNOZZLE_LEAVE:
                me->DespawnOrUnsummon();
                break;
            default:
                break;
        }
    }

    void StartResuscitation()
    {
        me->SetFacingToObject(GetPlayer());
        Talk(TALK_ZAPNOZZLE_GIZMO, GetPlayer());
        _scheduler
            .Schedule(6s, [this](TaskContext /*context*/) { Talk(TALK_ZAPNOZZLE_WHOLE_REASON, GetPlayer()); })
            .Schedule(9s, [this](TaskContext /*context*/)
            {
                if (Creature* gizmo = me->FindNearestCreature(NPC_GEARGRINDER_GIZMO, 15.0f))
                    DoWithPair(me, gizmo, [playerGuid = _playerGuid](WorldObject* /*self*/, WorldObject* target)
                    {
                        Creature* gizmo = target->ToCreature();
                        if (gizmo->IsAIEnabled())
                            gizmo->AI()->Talk(TALK_GIZMO_THOUGHT_DEAD, ObjectAccessor::GetPlayer(*gizmo, playerGuid));
                    });
            })
            .Schedule(15s, [this](TaskContext /*context*/) { Talk(TALK_ZAPNOZZLE_STAY_BACK, GetPlayer()); })
            .Schedule(21s, [this](TaskContext /*context*/) { CastJumperCables(); })
            .Schedule(27s, [this](TaskContext /*context*/) { Talk(TALK_ZAPNOZZLE_CLEAR, GetPlayer()); })
            .Schedule(30s, [this](TaskContext /*context*/) { CastJumperCables(); })
            .Schedule(36s, [this](TaskContext /*context*/)
            {
                Talk(TALK_ZAPNOZZLE_ALL_IVE_GOT, GetPlayer());
                me->SetNpcFlag(UNIT_NPC_FLAG_QUESTGIVER);
            });
    }

    void CastJumperCables()
    {
        if (Player* player = GetPlayer())
            CastAt(me, player, SPELL_JUMPER_CABLES);
    }

    void OnQuestReward(Player* /*player*/, Quest const* quest, LootItemType /*type*/, uint32 /*opt*/) override
    {
        if (quest->GetQuestId() != QUEST_DONT_GO_INTO_THE_LIGHT)
            return;

        me->RemoveNpcFlag(UNIT_NPC_FLAG_QUESTGIVER);
        Talk(TALK_ZAPNOZZLE_RIGHT_CHOICE, GetPlayer());
        if (Player* target = GetPlayer())
            CastAt(me, target, SPELL_DONT_GO_INTO_THE_LIGHT_DONE);
        _scheduler
            .Schedule(5600ms, [this](TaskContext /*context*/)
            {
                if (Player* target = GetPlayer())
                    me->SetFacingToObject(target);
                Talk(TALK_ZAPNOZZLE_MORE_SURVIVORS, GetPlayer());
            })
            .Schedule(9200ms, [this](TaskContext /*context*/)
            {
                SwimPath(POINT_ZAPNOZZLE_LEAVE, ZapnozzleLeavePath.data(), ZapnozzleLeavePath.size());
            });
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
    }

private:
    Player* GetPlayer() const { return ObjectAccessor::GetPlayer(*me, _playerGuid); }

    TaskScheduler _scheduler;
    ObjectGuid _playerGuid;
};

/*######
## Goblin Escape Pods (14001, 14474)
######*/

enum GoblinEscapePods
{
    NPC_GOBLIN_SURVIVOR                 = 34748,
    NPC_TRADE_PRINCE_GALLYWIX_POD       = 35649,

    SPELL_SUMMON_LIVE_GOBLIN_SURVIVOR   = 66137,
    SPELL_TRADE_PRINCE_CONTROLLER_AURA  = 67433,
    SPELL_SUMMON_TRADE_PRINCE           = 67845,
    SPELL_EMOTE_STATE_SWIM              = 37744,

    POINT_SURVIVOR_SHORE                = 1,
    POINT_SURVIVOR_BEACH                = 2
};

// Retail: a straight swim to the shallows, then a run up the beach
Position const EscapePodShorePos = { 571.281f, 3181.45f, -2.889165f };
Position const EscapePodBeachPos = { 594.54297f, 3135.0078f, -0.90485626f };
Position const GallywixPodShorePos = { 574.303f, 3170.9258f, -0.9899795f };
Position const GallywixPodBeachPos = { 591.1612f, 3143.8977f, -1.2954919f };

// 195188 - Goblin Escape Pod: the first pod a player opens holds the Trade Prince, the others a survivor
struct go_lost_isles_goblin_escape_pod : public GameObjectAI
{
    go_lost_isles_goblin_escape_pod(GameObject* go) : GameObjectAI(go) { }

    bool OnGossipHello(Player* player) override
    {
        DoWithPair(me, player, [](WorldObject* /*pod*/, WorldObject* target)
        {
            Player* player = target->ToPlayer();
            // Taking the quest gives the controller aura; the first pod opened with it holds the Trade Prince
            if (player->HasAura(SPELL_TRADE_PRINCE_CONTROLLER_AURA))
            {
                player->CastSpell(player, SPELL_SUMMON_TRADE_PRINCE, true);
                player->RemoveAurasDueToSpell(SPELL_TRADE_PRINCE_CONTROLLER_AURA);
            }
            else
                player->CastSpell(player, SPELL_SUMMON_LIVE_GOBLIN_SURVIVOR, true);

            player->KilledMonsterCredit(NPC_GOBLIN_SURVIVOR);
        });

        me->DestroyForPlayer(player);
        return false;
    }
};

// 34748 - Goblin Survivor, 35649 - Trade Prince Gallywix: out of the pod, a word to the player and off to the beach
struct npc_lost_isles_escape_pod_survivor : public ScriptedAI
{
    npc_lost_isles_escape_pod_survivor(Creature* creature) : ScriptedAI(creature) { }

    void IsSummonedBy(WorldObject* summoner) override
    {
        ObjectGuid playerGuid = summoner->GetGUID();

        // Retail: out of the pod the goblin treads water at the surface, 0.92 below the water level
        float waterLevel = me->GetMap()->GetWaterLevel(me->GetPhaseShift(), me->GetPositionX(), me->GetPositionY());
        if (waterLevel > INVALID_HEIGHT)
            me->NearTeleportTo(me->GetPositionX(), me->GetPositionY(), waterLevel - 0.9166666f, me->GetOrientation());
        me->SetDisableGravity(true);
        me->SetAnimTier(AnimTier::Fly);
        DoCastSelf(SPELL_EMOTE_STATE_SWIM, true);

        _scheduler
            .Schedule(1200ms, [this, playerGuid](TaskContext /*context*/)
            {
                Player* player = ObjectAccessor::GetPlayer(*me, playerGuid);
                Talk(IsGallywix() ? 0 : urand(0, 6), player);
            });

        if (IsGallywix())
            _scheduler.Schedule(5700ms, [this](TaskContext /*context*/) { me->HandleEmoteCommand(EMOTE_ONESHOT_LAUGH); });

        _scheduler.Schedule(IsGallywix() ? 9600ms : 4900ms, [this](TaskContext /*context*/)
        {
            me->RemoveAurasDueToSpell(SPELL_EMOTE_STATE_SWIM);
            Position const& shore = IsGallywix() ? GallywixPodShorePos : EscapePodShorePos;
            me->GetMotionMaster()->LaunchMoveSpline([&shore](Movement::MoveSplineInit& init)
            {
                init.MoveTo(shore.GetPositionX(), shore.GetPositionY(), shore.GetPositionZ(), false);
                init.SetWalk(false);
                init.SetFly();
            }, POINT_SURVIVOR_SHORE, MOTION_PRIORITY_NORMAL, EFFECT_MOTION_TYPE);
        });

        me->DespawnOrUnsummon(45s);
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type != POINT_MOTION_TYPE && type != EFFECT_MOTION_TYPE)
            return;

        if (id == POINT_SURVIVOR_SHORE)
        {
            // In the shallows: back on its feet, up the beach
            me->SetAnimTier(AnimTier::Ground);
            me->SetDisableGravity(false);
            me->GetMotionMaster()->MovePoint(POINT_SURVIVOR_BEACH, IsGallywix() ? GallywixPodBeachPos : EscapePodBeachPos);
        }
        else if (id == POINT_SURVIVOR_BEACH)
            me->DespawnOrUnsummon();
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
    }

private:
    bool IsGallywix() const { return me->GetEntry() == NPC_TRADE_PRINCE_GALLYWIX_POD; }

    TaskScheduler _scheduler;
};

/*######
## Monkey Business (14019)
######*/

enum MonkeyBusiness
{
    NPC_MONKEY_KILL_CREDIT              = 35760,

    SPELL_MONKEY_COSMETIC_THROW_BOMB    = 66142,
    SPELL_NITRO_POTASSIUM_BANANAS       = 67917,
    SPELL_EXPLODING_BANANAS             = 67919,

    SOUND_MONKEY_BANANA                 = 18658
};

// 34699 - Bomb-Throwing Monkey: tosses a bomb every 10-20 seconds. Fed a banana it stops, swallows it with a squeal, goes up in
// an explosion (67919 knocks it high into the air), throws one last bomb on the way up, dies at the top, falls back and is gone
// 23 seconds later.
struct npc_lost_isles_bomb_monkey : public ScriptedAI
{
    npc_lost_isles_bomb_monkey(Creature* creature) : ScriptedAI(creature) { }

    void Reset() override
    {
        if (_exploded)
            return;

        _scheduler.CancelAll();
        _scheduler.Schedule(2s, 10s, [this](TaskContext context)
        {
            if (!me->IsInCombat())
                DoCastSelf(SPELL_MONKEY_COSMETIC_THROW_BOMB);
            context.Repeat(10s, 20s);
        });
    }

    void SpellHit(WorldObject* caster, SpellInfo const* spellInfo) override
    {
        // The explosion throws it straight up (knockback 75 up, nothing sideways, which the knockback movement does not do for
        // creatures, so the same arc is launched here: 7.8 seconds to come down, 146 yards high). Retail cuts the climb short when
        // the aura ends after 3 seconds, at about 137 yards, and the monkey drops.
        if (spellInfo->Id == SPELL_EXPLODING_BANANAS && caster == me)
        {
            float const speedZ = 75.0f;
            float const flightTime = 2.0f * speedZ / Movement::gravity;
            float const height = speedZ * speedZ / (2.0f * Movement::gravity);
            float const lift = 0.5f;
            Position const pos = me->GetPosition();
            me->GetMotionMaster()->LaunchMoveSpline([pos, flightTime, height, lift](Movement::MoveSplineInit& init)
            {
                init.MoveTo(pos.GetPositionX(), pos.GetPositionY(), pos.GetPositionZ() + lift, false);
                init.SetParabolic(height, 0.0f);
                init.SetOrientationFixed(true);
                init.SetVelocity(lift / flightTime);
            }, 0, MOTION_PRIORITY_HIGHEST, EFFECT_MOTION_TYPE);
            // At the top it dies and the body drops (retail: health 0 when the aura ends)
            _scheduler.Schedule(3s, [this](TaskContext /*context*/)
            {
                me->KillSelf();
                me->GetMotionMaster()->MoveFall();
            });
            return;
        }

        if (spellInfo->Id != SPELL_NITRO_POTASSIUM_BANANAS || _exploded)
            return;

        Player* player = caster->ToPlayer();
        if (!player)
            return;

        _exploded = true;
        _scheduler.CancelAll();
        me->InterruptNonMeleeSpells(true);
        me->StopMoving();
        me->GetMotionMaster()->Clear();
        me->GetMotionMaster()->MoveIdle();
        me->SetReactState(REACT_PASSIVE);
        CreditPlayer(me, player, NPC_MONKEY_KILL_CREDIT);
        me->PlayObjectSound(SOUND_MONKEY_BANANA, me->GetGUID());
        DoCastSelf(SPELL_EXPLODING_BANANAS);
        _scheduler.Schedule(3s, [this](TaskContext /*context*/) { DoCastSelf(SPELL_MONKEY_COSMETIC_THROW_BOMB, true); });
        me->DespawnOrUnsummon(22s);
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
        if (!_exploded)
            ScriptedAI::UpdateAI(diff);
    }

private:
    TaskScheduler _scheduler;
    bool _exploded = false;
};

/*######
## Miner Troubles (14021)
######*/

enum MinerTroubles
{
    QUEST_MINER_TROUBLES                = 14021,

    NPC_ORE_CART                        = 35814,
    NPC_SMART_MINING_MONKEY             = 35812,
    NPC_MINER_TROUBLES_CREDIT           = 35816,

    SPELL_MINER_TROUBLES_QUEST_ACCEPT   = 68061,
    SPELL_SUMMON_ORE_CART               = 68064,
    SPELL_MINER_TROUBLES_CHAINS         = 68122,
    SPELL_MINER_TROUBLES_CONTROLLER     = 68062,
    SPELL_ORE_CART_TRANSFORM            = 68065,

    FACTION_FRIGHTENED_MINER            = 2204,

    POINT_MINER_BACK_TO_STOP            = 1,
    POINT_MINER_BACK_TO_PATH            = 2,
    POINT_MINER_LEG_END                 = 10,
    SPELL_MINER_TROUBLES_QUEST_COMPLETE = 68063,

    TALK_DAMPWICK_ACCEPT                = 0,
    TALK_DAMPWICK_CLAIM                 = 1,

    TALK_MINER_START                    = 0,
    TALK_MINER_CAVE_PAINTINGS           = 1,
    TALK_MINER_EXTRACTED                = 2,
    TALK_MINER_ACCOUNTANT               = 3,
    TALK_MINER_DONE                     = 4,
    TALK_MINER_JACKPOT                  = 5
};

// Frightened Miner's walk through the mine as retail has it: each leg's path point for point, its pace, and what the miner
// does when it gets there
enum class MinerLegPace
{
    Walk,       // walk speed, 4 yd/s
    Run,        // run speed, 8 yd/s
    RunOff      // retail runs off at 12 yd/s
};

struct MinerLeg
{
    std::vector<G3D::Vector3> Path;
    MinerLegPace Pace;
    Milliseconds Wait;          // how long it stays at the end of the leg
    bool Mine;
    int8 Talk;                  // line said on arrival, -1 for none
    Milliseconds TalkDelay;
};

std::array<MinerLeg, 8> const FrightenedMinerLegs =
{ {
    { { { 507.0f, 2977.0f, 7.4f }, { 517.3f, 2973.2f, 8.6f }, { 528.8f, 2961.2f, 7.1f }, { 538.8f, 2952.2f, 5.1f },
        { 548.1198f, 2943.126f, 2.180345f } }, MinerLegPace::Walk, 10s, false, TALK_MINER_CAVE_PAINTINGS, 0s },                      // cave paintings
    { { { 558.0f, 2936.0f, 1.1f }, { 566.0f, 2936.3f, 0.4f }, { 572.2f, 2944.8f, -0.1f }, { 579.5f, 2956.3f, -1.1f },
        { 587.783f, 2964.3784f, -2.405438f } }, MinerLegPace::Walk, 10s, true, -1, 0s },
    { { { 588.3f, 2963.7f, -2.3f }, { 589.0f, 2961.0f, -2.8f }, { 590.3f, 2957.7f, -3.0f }, { 591.8f, 2956.7f, -3.5f },
        { 592.8f, 2950.5f, -5.3f }, { 594.0f, 2943.7f, -6.8f }, { 594.5f, 2942.2f, -7.0f },
        { 595.2606f, 2938.105f, -7.639431f } }, MinerLegPace::Run, 5s, false, TALK_MINER_EXTRACTED, 0s },                       // an emptied deposit
    { { { 592.8f, 2960.5f, -3.2f }, { 595.8f, 2952.7f, -5.2f }, { 589.3f, 2939.0f, -7.2f }, { 581.6f, 2923.7f, -6.4f },
        { 575.1823f, 2905.765f, -7.351166f } }, MinerLegPace::Walk, 15s, true, TALK_MINER_ACCOUNTANT, 10s },
    { { { 573.9f, 2901.1f, -7.2f }, { 574.7f, 2890.1f, -7.5f }, { 592.2f, 2876.3f, -6.7f }, { 603.4f, 2865.8f, -6.5f },
        { 607.6823f, 2857.4062f, -7.080609f } }, MinerLegPace::Walk, 15s, true, TALK_MINER_JACKPOT, 10s },
    { { { 612.2f, 2860.9f, -6.6f }, { 620.4f, 2886.6f, -4.1f }, { 628.4f, 2911.9f, -1.8f }, { 636.2f, 2919.6f, -0.8f },
        { 647.7f, 2927.9f, 0.2f }, { 658.4f, 2936.4f, 0.2f }, { 666.1684f, 2947.3916f, -0.060052f } }, MinerLegPace::Walk, 6s, true, -1, 0s },
    { { { 664.7f, 2950.0f, 0.4f }, { 663.0f, 2953.0f, 0.6f }, { 660.2f, 2957.3f, 1.1f },
        { 658.4488f, 2964.6318f, 1.321361f } }, MinerLegPace::Run, 5700ms, true, TALK_MINER_DONE, 1600ms },                 // done here
    { { { 666.3f, 2947.4f, 0.0f }, { 654.0f, 2934.9f, 0.5f }, { 632.8f, 2920.4f, -0.7f }, { 622.3f, 2898.7f, -3.2f },
        { 613.5f, 2877.2f, -4.7f }, { 603.3f, 2870.9f, -5.5f }, { 592.0799f, 2876.6885f, -6.812635f } }, MinerLegPace::RunOff, 0s, false, -1, 0s }
} };

// 35769 - Foreman Dampwick
struct npc_lost_isles_foreman_dampwick : public ScriptedAI
{
    npc_lost_isles_foreman_dampwick(Creature* creature) : ScriptedAI(creature) { }

    void OnQuestAccept(Player* player, Quest const* quest) override
    {
        if (quest->GetQuestId() != QUEST_MINER_TROUBLES)
            return;

        Talk(TALK_DAMPWICK_ACCEPT, player);
        // Force casts the Frightened Miner's controller aura, which summons the miner
        CastAt(me, player, SPELL_MINER_TROUBLES_QUEST_ACCEPT);
    }

    void OnQuestReward(Player* player, Quest const* quest, LootItemType /*type*/, uint32 /*opt*/) override
    {
        if (quest->GetQuestId() != QUEST_MINER_TROUBLES)
            return;

        Talk(TALK_DAMPWICK_CLAIM, player);
        // Makes the player despawn the miner; the controller aura goes with it (our choice: no data says what removes it)
        CastAt(me, player, SPELL_MINER_TROUBLES_QUEST_COMPLETE);
        player->RemoveAurasDueToSpell(SPELL_MINER_TROUBLES_CONTROLLER);
    }
};

// 35813 - Frightened Miner: waits ten seconds, then walks the mine leg by leg with the ore cart chained behind, mining at the
// deposits and fighting the Smart Mining Monkeys that jump it, picks the leg up again after a fight, and runs off when done
struct npc_lost_isles_frightened_miner : public ScriptedAI
{
    npc_lost_isles_frightened_miner(Creature* creature) : ScriptedAI(creature), _leg(0), _moving(false), _legPending(false) { }

    void OnCharmed(bool /*isNew*/) override { }

    // A companion follows its owner from the start; the miner stands still until it sets off
    void JustAppeared() override { }

    void IsSummonedBy(WorldObject* summoner) override
    {
        Player* player = summoner->ToPlayer();
        if (!player)
            return;

        _playerGuid = player->GetGUID();
        // Summoned as a companion, which makes it immune to everything; retail's miner fights, in its own faction
        me->SetImmuneToAll(false);
        me->SetFaction(FACTION_FRIGHTENED_MINER);
        DoCastSelf(SPELL_SUMMON_ORE_CART, true);
        if (Creature* cart = FindSummonOf(me, NPC_ORE_CART, me->GetGUID(), 30.0f))
            DoWithPair(me, cart, [](WorldObject* self, WorldObject* target)
            {
                Creature* cart = target->ToCreature();
                // The cart never fights: it only rolls along behind the miner
                cart->SetReactState(REACT_PASSIVE);
                cart->SetImmuneToNPC(true);
                // The cart's model comes with this aura
                cart->CastSpell(cart, SPELL_ORE_CART_TRANSFORM, true);
                cart->CastSpell(self->ToUnit(), SPELL_MINER_TROUBLES_CHAINS, true);
            });

        Talk(TALK_MINER_START, player);
        _scheduler.Schedule(10s, [this](TaskContext /*context*/) { StartLeg(); });
        _scheduler.Schedule(250ms, [this](TaskContext context)
        {
            UpdateCart();
            context.Repeat();
        });

        // Out of a fight the miner gets a tenth of its health back every two seconds (our choice: retail heals far slower,
        // but more monkeys reach the miner here)
        _scheduler.Schedule(2s, [this](TaskContext context)
        {
            if (!_fighting && me->IsAlive() && me->GetHealth() < me->GetMaxHealth())
                me->ModifyHealth(int32(me->CountPctFromMaxHealth(10)));
            context.Repeat();
        });
    }

    void AttackStart(Unit* who) override
    {
        if (!who || !me->Attack(who, true))
            return;

        if (!_fighting)
            _fightStart = me->GetPosition();
        _fighting = true;
        me->SetEmoteState(EMOTE_ONESHOT_NONE);
        me->GetMotionMaster()->MoveChase(who);
    }

    // The miner is the player's summon, so it has no threat list and never counts as engaged: it picks its fights itself
    void EnterEvadeMode(EvadeReason /*why*/) override
    {
        if (me->IsAlive() && !me->GetVictim())
            EndFight();
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
        if (!me->IsAlive())
            return;

        Unit* victim = me->GetVictim();
        if (victim && (!victim->IsAlive() || !me->IsValidAttackTarget(victim) || !me->IsWithinDistInMap(victim, 40.0f)))
        {
            me->AttackStop();
            victim = nullptr;
        }

        if (!victim)
        {
            if (Unit* target = SelectFightTarget())
                AttackStart(target);
            else if (_fighting)
                EndFight();
        }
    }

private:
    // Whoever attacks the miner or the player, whatever the player attacks nearby, or a monkey that comes too close
    Unit* SelectFightTarget() const
    {
        auto usable = [this](Unit* target) { return target && target->IsAlive() && me->IsValidAttackTarget(target) && me->IsWithinDistInMap(target, 30.0f); };

        if (Unit* target = me->getAttackerForHelper(); usable(target))
            return target;

        if (Player* player = ObjectAccessor::GetPlayer(*me, _playerGuid))
        {
            if (Unit* target = player->getAttackerForHelper(); usable(target))
                return target;
            if (Unit* target = player->GetVictim(); usable(target))
                return target;
        }

        if (Creature* monkey = me->FindNearestCreature(NPC_SMART_MINING_MONKEY, 10.0f, true); monkey && me->IsValidAttackTarget(monkey))
            return monkey;

        return nullptr;
    }

    // After a fight the miner goes back to what it was doing, not to where it was summoned
    void EndFight()
    {
        _fighting = false;
        me->AttackStop();
        me->CombatStop(true);
        // Health only comes back once the fight is over
        if (IsEngaged())
            EngagementOver();
        me->GetMotionMaster()->Clear();

        if (_legPending || _moving)
            ResumeLeg();
        else if (_leg > 0)
        {
            // It was standing at a stop: walk back to it and carry on there
            G3D::Vector3 const& stop = FrightenedMinerLegs[_leg - 1].Path.back();
            me->GetMotionMaster()->MovePoint(POINT_MINER_BACK_TO_STOP, stop.x, stop.y, stop.z);
        }
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type == POINT_MOTION_TYPE && id == POINT_MINER_BACK_TO_PATH)
        {
            if (!_fighting)
                LaunchLeg(_resumeFrom);
            return;
        }

        if (type == POINT_MOTION_TYPE && id == POINT_MINER_BACK_TO_STOP)
        {
            if (FrightenedMinerLegs[_leg - 1].Mine && !_done)
                me->SetEmoteState(EMOTE_STATE_WORK_MINING);
            return;
        }

        if (type != EFFECT_MOTION_TYPE || id != POINT_MINER_LEG_END + _leg)
            return;

        _moving = false;
        MinerLeg const& leg = FrightenedMinerLegs[_leg];
        ++_leg;

        if (_leg == FrightenedMinerLegs.size())
        {
            me->DespawnOrUnsummon(1s);
            return;
        }

        if (leg.Mine)
            me->SetEmoteState(EMOTE_STATE_WORK_MINING);

        if (leg.Talk >= 0)
        {
            uint8 talk = uint8(leg.Talk);
            _scheduler.Schedule(leg.TalkDelay, [this, talk](TaskContext /*context*/)
            {
                Player* player = ObjectAccessor::GetPlayer(*me, _playerGuid);
                Talk(talk, player);
                if (talk != TALK_MINER_DONE)
                    return;

                _done = true;
                me->SetEmoteState(EMOTE_ONESHOT_NONE);
                if (player)
                    CreditPlayer(me, player, NPC_MINER_TROUBLES_CREDIT);
                if (Creature* cart = FindSummonOf(me, NPC_ORE_CART, me->GetGUID(), 30.0f))
                    DoWithPair(me, cart, [](WorldObject* /*owner*/, WorldObject* summon) { summon->ToCreature()->DespawnOrUnsummon(); });
            });
        }

        _scheduler.Schedule(leg.Wait, [this](TaskContext /*context*/) { StartLeg(); });
    }

    void StartLeg()
    {
        if (_fighting)
        {
            _legPending = true;
            return;
        }

        _legPending = false;
        me->SetEmoteState(EMOTE_ONESHOT_NONE);
        LaunchLeg(0);
    }

    // Goes back to where it left the path for the fight, then picks the leg up from the next point
    void ResumeLeg()
    {
        _legPending = false;
        std::vector<G3D::Vector3> const& path = FrightenedMinerLegs[_leg].Path;
        size_t from = 0;
        float best = std::numeric_limits<float>::max();
        for (size_t i = 0; i < path.size(); ++i)
        {
            float dist = _fightStart.GetExactDistSq(path[i].x, path[i].y, path[i].z);
            if (dist < best)
            {
                best = dist;
                from = i;
            }
        }
        if (from + 1 < path.size() && best < 1.0f)
            ++from;

        _resumeFrom = from;
        if (me->GetExactDist(_fightStart) > 1.0f)
        {
            // Back to where it left the path, around the cave walls
            _moving = true;
            me->GetMotionMaster()->MovePoint(POINT_MINER_BACK_TO_PATH, _fightStart, true);
            return;
        }
        LaunchLeg(from);
    }

    void LaunchLeg(size_t from)
    {
        MinerLeg const& leg = FrightenedMinerLegs[_leg];
        Movement::PointsArray points;
        points.emplace_back(me->GetPositionX(), me->GetPositionY(), me->GetPositionZ());
        for (size_t i = from; i < leg.Path.size(); ++i)
            points.push_back(leg.Path[i]);

        MinerLegPace pace = leg.Pace;
        _moving = true;
        me->GetMotionMaster()->LaunchMoveSpline([points = std::move(points), pace](Movement::MoveSplineInit& init)
        {
            init.MovebyPath(points);
            init.SetWalk(pace == MinerLegPace::Walk);
            if (pace == MinerLegPace::RunOff)
                init.SetVelocity(12.0f);
        }, POINT_MINER_LEG_END + _leg, MOTION_PRIORITY_NORMAL, EFFECT_MOTION_TYPE);
    }

    // The cart trails the miner: it drives the miner's own track up to a few yards behind it, at the miner's pace
    void UpdateCart()
    {
        G3D::Vector3 const here(me->GetPositionX(), me->GetPositionY(), me->GetPositionZ());
        if (_trail.empty() || (here - _trail.back()).length() >= 0.5f)
            _trail.push_back(here);

        Creature* cart = FindSummonOf(me, NPC_ORE_CART, me->GetGUID(), 60.0f);
        if (!cart)
            return;

        G3D::Vector3 const cartPos(cart->GetPositionX(), cart->GetPositionY(), cart->GetPositionZ());

        // Drop the trail the cart has already rolled past
        while (_trail.size() > 1 && ((_trail[0] - cartPos).length() < 0.75f || (_trail[1] - cartPos).length() < (_trail[1] - _trail[0]).length()))
            _trail.pop_front();

        // Cut the last few yards of the trail off: that is where the miner walks
        Movement::PointsArray points(_trail.begin(), _trail.end());
        points.push_back(here);
        float cut = CART_GAP;
        while (points.size() > 1 && cut > 0.0f)
        {
            G3D::Vector3 const last = points.back();
            G3D::Vector3 const prev = points[points.size() - 2];
            float segment = (last - prev).length();
            if (segment > cut)
            {
                points.back() = last + (prev - last) * (cut / segment);
                break;
            }
            cut -= segment;
            points.pop_back();
        }

        bool const minerMoving = !me->movespline->Finalized();
        if ((here - cartPos).length() <= CART_GAP)
            points.clear();         // close enough: the cart waits, and never backs up when the miner turns round

        float length = 0.0f;
        G3D::Vector3 from = cartPos;
        for (G3D::Vector3 const& point : points)
        {
            length += (point - from).length();
            from = point;
        }

        // While the miner moves the cart never quite catches up, so it rolls on without stopping: it matches the miner's pace
        // a yard and a half short of its spot, and goes slower closer in and faster further back
        float velocity = me->GetSpeed(MOVE_WALK);
        if (minerMoving)
            velocity = me->GetSpeed(me->IsWalking() ? MOVE_WALK : MOVE_RUN) * std::clamp(length / 1.5f, 0.5f, 1.3f);

        DoWithPair(me, cart, [points = std::move(points), length, velocity](WorldObject* /*self*/, WorldObject* target)
        {
            Creature* cart = target->ToCreature();
            if (length < 0.3f)
            {
                if (!cart->movespline->Finalized())
                    cart->StopMoving();
                return;
            }

            Movement::PointsArray path = points;
            path.insert(path.begin(), G3D::Vector3(cart->GetPositionX(), cart->GetPositionY(), cart->GetPositionZ()));
            cart->GetMotionMaster()->LaunchMoveSpline([path = std::move(path), velocity](Movement::MoveSplineInit& init)
            {
                init.MovebyPath(path);
                init.SetVelocity(velocity);
            }, 0, MOTION_PRIORITY_NORMAL, EFFECT_MOTION_TYPE);
        });
    }

    static constexpr float CART_GAP = 3.0f;
    std::deque<G3D::Vector3> _trail;

    ObjectGuid _playerGuid;
    TaskScheduler _scheduler;
    uint32 _leg;
    bool _moving;
    bool _legPending;
    bool _done = false;
    bool _fighting = false;
    Position _fightStart;
    size_t _resumeFrom = 0;
};

/*######
## Capturing the Unknown (14031)
######*/

enum CapturingTheUnknown
{
    NPC_CTU_BUNNY_1                     = 37872,
    NPC_CTU_BUNNY_2                     = 37895,
    NPC_CTU_BUNNY_3                     = 37896,
    NPC_CTU_BUNNY_4                     = 37897,

    SPELL_CTU_FLASH                     = 68281,
    SPELL_CTU_REMOVE_SEE_INVIS          = 68349,
    SPELL_CTU_BIND_SIGHT                = 70641,
    SPELL_CTU_SCREEN_EFFECT             = 70649,
    SPELL_CTU_SEE_INVIS_1               = 70661,
    SPELL_CTU_SEE_INVIS_2               = 70678,
    SPELL_CTU_SEE_INVIS_3               = 70680,
    SPELL_CTU_SEE_INVIS_4               = 70681
};

uint32 GetCtuSeeInvisSpell(uint32 bunnyEntry)
{
    switch (bunnyEntry)
    {
        case NPC_CTU_BUNNY_1: return SPELL_CTU_SEE_INVIS_1;
        case NPC_CTU_BUNNY_2: return SPELL_CTU_SEE_INVIS_2;
        case NPC_CTU_BUNNY_3: return SPELL_CTU_SEE_INVIS_3;
        case NPC_CTU_BUNNY_4: return SPELL_CTU_SEE_INVIS_4;
        default: return 0;
    }
}

// 68280 - KTC Snapflash: a photo of one of the four strange sights. As retail does it: the player looks through the nearby
// bunny and gets the camera screen effect, and the sight gets the flash (whose burst comes two seconds in). At the burst the
// photo counts, and the sight takes the player's ability to see it away; the screen effect goes a little later.
class spell_lost_isles_ctu_snapflash : public SpellScript
{
    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Player* player = GetCaster()->ToPlayer();
        Unit* bunny = GetHitUnit();
        if (!player || !bunny)
            return;

        uint32 seeInvisSpell = GetCtuSeeInvisSpell(bunny->GetEntry());
        if (!seeInvisSpell || !player->HasAura(seeInvisSpell))
            return;

        player->CastSpell(player, SPELL_CTU_SCREEN_EFFECT, true);
        player->CastSpell(player, SPELL_CTU_BIND_SIGHT, true);
        CastAt(player, bunny, SPELL_CTU_FLASH);

        // The player's own event queue; the sight is looked up again by its guid
        uint32 bunnyEntry = bunny->GetEntry();
        ObjectGuid bunnyGuid = bunny->GetGUID();
        player->m_Events.AddEventAtOffset([player, bunnyEntry, bunnyGuid]()
        {
            player->KilledMonsterCredit(bunnyEntry, bunnyGuid);
            if (Creature* sight = ObjectAccessor::GetCreature(*player, bunnyGuid))
                CastAt(sight, player, SPELL_CTU_REMOVE_SEE_INVIS);
        }, 2s);
        player->m_Events.AddEventAtOffset([player, seeInvisSpell]()
        {
            player->RemoveAurasDueToSpell(seeInvisSpell);
        }, 2500ms);
        player->m_Events.AddEventAtOffset([player]()
        {
            player->RemoveAurasDueToSpell(SPELL_CTU_SCREEN_EFFECT);
        }, 2800ms);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_lost_isles_ctu_snapflash::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

/*######
## Weed Whacker (14236)
######*/

enum WeedWhacker
{
    QUEST_WEED_WHACKER          = 14236,
    SPELL_WEED_WHACKER_AURA     = 68212,
    SPELL_SUMMON_CHANNEL_BUNNY  = 68216,
    NPC_WEED_WHACKER_BUNNY      = 35903,

    NPC_POISON_SPITTER          = 35896,
    NPC_FREEZYA                 = 35897,
    NPC_STRANGLE_VINE           = 35995,
    NPC_VINE_ORC_SCOUT          = 36042,

    SPELL_EJECT_PASSENGER_1     = 60603,
    SPELL_STRANGLE_COVER        = 68264,
    SPELL_VINE_ORC_FEIGN_DEATH  = 29266,

    ACTION_VINE_ORC_FREED       = 1,
    POINT_VINE_ORC_SAFETY       = 1,

    SPELL_POISON_SPIT           = 68207,
    SPELL_SHOOT_THORNS          = 68208,
    SPELL_FREEZYA_FROSTBOLT     = 68209
};

// 35896 - Poison Spitter, 35897 - Freezya, 35995 - Strangle Vine: the plants stay rooted. Poison Spitters shoot thorns
// (every 2-3 s) and spit poison (every 12-50 s), Freezyas cast Frostbolt (every 3-4 s), at the orc scouts shooting at
// them and at players alike; the Strangle Vine only holds its orc.
struct npc_lost_isles_weed : public ScriptedAI
{
    npc_lost_isles_weed(Creature* creature) : ScriptedAI(creature)
    {
        SetCombatMovement(false);
        _scheduler.SetValidator([this] { return !me->HasUnitState(UNIT_STATE_CASTING); });
    }

    void Reset() override
    {
        _scheduler.CancelAll();
        // Only fights what attacks it, so a player can walk through the vale (our choice: retail plants attack on sight, and
        // a dozen of them at once kill a player here)
        me->SetReactState(REACT_DEFENSIVE);
    }

    void AttackStart(Unit* who) override
    {
        AttackStartNoMove(who);
    }

    // The Strangle Vine drops its orc as soon as it is attacked
    void PassengerBoarded(Unit* passenger, int8 /*seatId*/, bool apply) override
    {
        // Only the drop on attack frees him: the seat is also left and taken again while the accessory is installed
        if (apply || !_dropping || passenger->GetEntry() != NPC_VINE_ORC_SCOUT)
            return;

        if (Creature* orc = passenger->ToCreature())
            if (orc->IsAIEnabled())
                orc->AI()->DoAction(ACTION_VINE_ORC_FREED);
    }

    void JustEngagedWith(Unit* /*who*/) override
    {
        if (me->GetEntry() == NPC_STRANGLE_VINE)
        {
            _dropping = true;
            DoCastSelf(SPELL_EJECT_PASSENGER_1, true);
            _scheduler.Schedule(2s, 6s, [this](TaskContext /*context*/)
            {
                DoCastVictim(SPELL_STRANGLE_COVER);
            });
        }
        else if (me->GetEntry() == NPC_POISON_SPITTER)
        {
            _scheduler
                .Schedule(0s, 1s, [this](TaskContext context)
                {
                    DoCastVictim(SPELL_SHOOT_THORNS);
                    context.Repeat(2s, 3s);
                })
                .Schedule(5s, 15s, [this](TaskContext context)
                {
                    DoCastVictim(SPELL_POISON_SPIT);
                    context.Repeat(12s, 50s);
                });
        }
        else if (me->GetEntry() == NPC_FREEZYA)
        {
            _scheduler.Schedule(0s, 1s, [this](TaskContext context)
            {
                DoCastVictim(SPELL_FREEZYA_FROSTBOLT);
                context.Repeat(3s, 4s);
            });
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        // Rooted: a victim that walks out of its spells' reach is let go instead of being watched and shot at from afar
        // (30 yd, our choice)
        if (!me->IsWithinDistInMap(me->GetVictim(), 30.0f))
        {
            EnterEvadeMode(EvadeReason::Other);
            return;
        }

        _scheduler.Update(diff);
    }

private:
    TaskScheduler _scheduler;
    bool _dropping = false;
};

// 36042 - Orc Scout held up in a Strangle Vine. Dropped when the vine is attacked, he falls about 15 yd. As retail, about a
// third of them are dead (5 of 14 in the sniff); the others shout a thank-you and run to Kilag Gorefang's camp.
struct npc_lost_isles_vine_orc : public ScriptedAI
{
    npc_lost_isles_vine_orc(Creature* creature) : ScriptedAI(creature) { }

    void Reset() override
    {
        me->SetReactState(REACT_PASSIVE);
    }

    void DoAction(int32 action) override
    {
        if (action != ACTION_VINE_ORC_FREED || _freed)
            return;

        _freed = true;
        me->SetUninteractible(false);
        me->SetImmuneToNPC(true);

        if (roll_chance_i(35))
        {
            DoCastSelf(SPELL_VINE_ORC_FEIGN_DEATH, true);
            me->DespawnOrUnsummon(30s); // our choice
            return;
        }

        _scheduler
            .Schedule(100ms, [this](TaskContext /*context*/)
            {
                Talk(urand(1, 4)); // Throm-Ka / Aka'Magosh / My ribs are broken / Lok'tar
            })
            .Schedule(1400ms, [this](TaskContext /*context*/)
            {
                // The spot at Kilag Gorefang's camp every freed orc runs to on retail
                me->GetMotionMaster()->MovePoint(POINT_VINE_ORC_SAFETY, Position(605.3654f, 2787.4639f, 88.03659f), true);
            });
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type != POINT_MOTION_TYPE || id != POINT_VINE_ORC_SAFETY)
            return;

        me->HandleEmoteCommand(EMOTE_ONESHOT_SALUTE);
        me->DespawnOrUnsummon(3s); // our choice
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
    }

private:
    TaskScheduler _scheduler;
    bool _freed = false;
};

// 68211 - Weed Whacker (item 49108): switches the whirling blades on and off
class spell_lost_isles_weed_whacker : public SpellScript
{
    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player)
            return;

        if (player->HasAura(SPELL_WEED_WHACKER_AURA))
            player->RemoveAurasDueToSpell(SPELL_WEED_WHACKER_AURA);
        else if (player->GetQuestStatus(QUEST_WEED_WHACKER) == QUEST_STATUS_INCOMPLETE)
        {
            // The player turns into a vehicle first, then summons the channel bunny (the whirling blades), which climbs on
            // and beams at the player by its SmartAI as soon as it appears
            player->CastSpell(player, SPELL_WEED_WHACKER_AURA, true);
            player->CastSpell(player, SPELL_SUMMON_CHANNEL_BUNNY, true);
        }
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_lost_isles_weed_whacker::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 68212 - Weed Whacker: the whirling blades go away with the aura
class spell_lost_isles_weed_whacker_aura : public AuraScript
{
    void HandleRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Unit* target = GetTarget();
        if (Creature* bunny = FindSummonOf(target, NPC_WEED_WHACKER_BUNNY, target->GetGUID(), 30.0f))
            DoWithPair(target, bunny, [](WorldObject* /*owner*/, WorldObject* summon)
            {
                // Thrown off the player as the vehicle goes away, it falls to the ground first (2 s, our choice)
                summon->ToCreature()->DespawnOrUnsummon(2s);
            });
    }

    void Register() override
    {
        AfterEffectRemove += AuraEffectRemoveFn(spell_lost_isles_weed_whacker_aura::HandleRemove, EFFECT_0, SPELL_AURA_SET_VEHICLE_ID, AURA_EFFECT_HANDLE_REAL);
    }
};

/*######
## Infrared = Infradead (14238), To the Cliffs (14240)
######*/

enum InfraredToTheCliffs
{
    QUEST_INFRARED_INFRADEAD        = 14238,
    QUEST_TO_THE_CLIFFS             = 14240,

    NPC_ORC_SCOUT                   = 36100,

    SPELL_INFRARED_QUEST_ACCEPT     = 68344,
    SPELL_INFRARED_ORC_SCOUT_AURA   = 68338,
    SPELL_SUMMON_ORC_SCOUT          = 68336,
    SPELL_INFRARED_HEAT_FOCALS      = 69303,
    SPELL_TO_THE_CLIFFS_ACCEPT      = 68973,

    TALK_KILAG_HEAT_FOCALS          = 0,
    TALK_KILAG_RIDE_BASTIA          = 1
};

// 35917 - Kilag Gorefang
struct npc_lost_isles_kilag_gorefang : public ScriptedAI
{
    npc_lost_isles_kilag_gorefang(Creature* creature) : ScriptedAI(creature) { }

    void OnQuestAccept(Player* player, Quest const* quest) override
    {
        switch (quest->GetQuestId())
        {
            case QUEST_INFRARED_INFRADEAD:
                Talk(TALK_KILAG_HEAT_FOCALS, player);
                // Force casts the orc scout aura, which summons the scout
                CastAt(me, player, SPELL_INFRARED_QUEST_ACCEPT);
                break;
            case QUEST_TO_THE_CLIFFS:
                Talk(TALK_KILAG_RIDE_BASTIA, player);
                PlayerSelfCast(me, player, SPELL_TO_THE_CLIFFS_ACCEPT);
                break;
            default:
                break;
        }
    }

    void OnQuestReward(Player* player, Quest const* quest, LootItemType /*type*/, uint32 /*opt*/) override
    {
        // As retail's Infrared = Infradead: Quest Complete (68345): the scout leaves and the Infrared Heat Focals come off
        if (quest->GetQuestId() == QUEST_INFRARED_INFRADEAD)
            DoWithPair(me, player, [](WorldObject* /*self*/, WorldObject* target)
            {
                target->ToPlayer()->RemoveAurasDueToSpell(SPELL_INFRARED_ORC_SCOUT_AURA);
                target->ToPlayer()->RemoveAurasDueToSpell(SPELL_INFRARED_HEAT_FOCALS);
            });
    }
};

// 68338 - Orc Scout: the scout leaves with the aura. Summons are not saved, so when the aura comes back with the player at
// login (or anywhere the scout went missing) he is summoned again
class spell_lost_isles_infrared_orc_scout : public AuraScript
{
    void AfterApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Player* player = GetTarget()->ToPlayer();
        if (!player)
            return;

        // Later than the aura's own summon effect, so a fresh cast is not doubled
        player->m_Events.AddEventAtOffset([player]()
        {
            if (player->HasAura(SPELL_INFRARED_ORC_SCOUT_AURA) && !FindSummonOf(player, NPC_ORC_SCOUT, player->GetGUID(), 100.0f))
                player->CastSpell(player, SPELL_SUMMON_ORC_SCOUT, true);
        }, 2s);
    }

    void AfterRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Unit* target = GetTarget();
        if (Creature* scout = FindSummonOf(target, NPC_ORC_SCOUT, target->GetGUID(), 100.0f))
            DoWithPair(target, scout, [](WorldObject* /*owner*/, WorldObject* summon) { summon->ToCreature()->DespawnOrUnsummon(); });
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(spell_lost_isles_infrared_orc_scout::AfterApply, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
        AfterEffectRemove += AuraEffectRemoveFn(spell_lost_isles_infrared_orc_scout::AfterRemove, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
    }
};

// Bastia's run up the cliffs to Brax, as retail: one run at 12.5 yd/s, then she drops the player and bounds down the slope
std::array<G3D::Vector3, 32> const BastiaPath =
{ {
    { 865.9f, 2825.3f, 107.1f }, { 865.9f, 2838.1f, 103.6f }, { 875.6f, 2858.6f, 101.6f }, { 882.4f, 2869.8f, 100.9f },
    { 899.1f, 2878.8f, 100.1f }, { 914.9f, 2894.1f, 100.1f }, { 926.1f, 2907.8f, 102.1f }, { 936.9f, 2922.3f, 105.9f },
    { 946.1f, 2937.3f, 108.9f }, { 955.1f, 2945.1f, 109.6f }, { 969.6f, 2948.6f, 110.4f }, { 992.1f, 2949.1f, 109.1f },
    { 1010.1f, 2951.1f, 108.6f }, { 1025.4f, 2959.8f, 110.6f }, { 1036.9f, 2969.1f, 112.1f }, { 1055.6f, 2983.8f, 114.1f },
    { 1071.1f, 3002.3f, 117.9f }, { 1079.9f, 3020.3f, 121.9f }, { 1087.6f, 3042.8f, 123.4f }, { 1084.9f, 3064.1f, 123.9f },
    { 1078.6f, 3081.8f, 124.9f }, { 1067.9f, 3095.8f, 125.9f }, { 1047.9f, 3115.6f, 125.6f }, { 1030.6f, 3130.3f, 124.9f },
    { 1021.1f, 3143.8f, 123.9f }, { 1020.9f, 3166.8f, 120.4f }, { 1035.1f, 3177.8f, 118.9f }, { 1049.1f, 3192.8f, 115.6f },
    { 1052.1f, 3202.1f, 112.6f }, { 1054.6f, 3212.6f, 105.9f }, { 1060.6f, 3223.8f, 97.6f }, { 1079.2f, 3239.5f, 81.5f }
} };
std::array<G3D::Vector3, 13> const BastiaLeavePath =
{ {
    { 1078.3f, 3240.2f, 81.3f }, { 1077.5f, 3241.0f, 80.3f }, { 1075.3f, 3242.7f, 78.8f }, { 1073.8f, 3244.0f, 76.8f },
    { 1072.3f, 3245.0f, 75.6f }, { 1071.5f, 3245.7f, 74.8f }, { 1070.8f, 3246.2f, 73.8f }, { 1070.0f, 3247.0f, 73.3f },
    { 1069.3f, 3247.5f, 72.6f }, { 1068.5f, 3248.2f, 71.1f }, { 1067.8f, 3248.7f, 70.3f }, { 1067.0f, 3249.5f, 69.8f },
    { 1065.9f, 3250.0f, 68.1f }
} };

// 36585 - Bastia (To the Cliffs)
struct npc_lost_isles_cliff_bastia : public ScriptedAI
{
    npc_lost_isles_cliff_bastia(Creature* creature) : ScriptedAI(creature) { }

    enum : uint32 { POINT_BASTIA_TOP = 1, POINT_BASTIA_LEAVE = 2 };

    void AttackStart(Unit* /*who*/) override { }
    void EnterEvadeMode(EvadeReason /*why*/) override { }
    void OnCharmed(bool /*isNew*/) override { }

    void PassengerBoarded(Unit* passenger, int8 /*seatId*/, bool apply) override
    {
        if (!passenger->IsPlayer())
            return;

        if (!apply)
        {
            if (_rideStarted && !_leaving)
                me->DespawnOrUnsummon(1s);
            return;
        }

        if (_rideStarted)
            return;

        _rideStarted = true;
        Run(POINT_BASTIA_TOP, BastiaPath.data(), BastiaPath.size(), 12.49f);
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type != EFFECT_MOTION_TYPE)
            return;

        if (id == POINT_BASTIA_TOP)
        {
            _leaving = true;
            if (Vehicle* kit = me->GetVehicleKit())
                kit->RemoveAllPassengers();
            Run(POINT_BASTIA_LEAVE, BastiaLeavePath.data(), BastiaLeavePath.size(), 15.31f);
        }
        else if (id == POINT_BASTIA_LEAVE)
            me->DespawnOrUnsummon(500ms);
    }

private:
    void Run(uint32 pointId, G3D::Vector3 const* path, size_t count, float velocity)
    {
        Movement::PointsArray points;
        points.emplace_back(me->GetPositionX(), me->GetPositionY(), me->GetPositionZ());
        points.insert(points.end(), path, path + count);
        me->GetMotionMaster()->LaunchMoveSpline([points = std::move(points), velocity](Movement::MoveSplineInit& init)
        {
            init.MovebyPath(points);
            init.SetWalk(false);
            init.SetVelocity(velocity);
        }, pointId, MOTION_PRIORITY_NORMAL, EFFECT_MOTION_TYPE);
    }

    bool _rideStarted = false;
    bool _leaving = false;
};

/*######
## Precious Cargo (14242), Meet Me Up Top (14326)
######*/

enum PreciousCargo
{
    QUEST_PRECIOUS_CARGO                = 14242,

    QUEST_MEET_ME_UP_TOP                = 14326,

    SPELL_PRECIOUS_CARGO_QUEST_ACCEPT   = 68386,
    SPELL_PRECIOUS_CARGO_KILL_CREDIT    = 69081
};

// Retail flight: one flying Catmull-Rom spline at 45 yd/s over the Alliance ships to Thrall's cage
std::array<G3D::Vector3, 5> const GyrochoppaPath =
{ {
    { 755.9f, 3374.2f, 14.4f }, { 780.3f, 3449.2f, 14.4f }, { 1071.6f, 3589.4f, 26.2f }, { 1098.8f, 3729.4f, 93.0f },
    { 971.5f, 3802.3f, 14.4f }
} };

// 36127 - Gyrochoppa (quest giver)
struct npc_lost_isles_gyrochoppa_quest_giver : public ScriptedAI
{
    npc_lost_isles_gyrochoppa_quest_giver(Creature* creature) : ScriptedAI(creature) { }

    void OnQuestAccept(Player* player, Quest const* quest) override
    {
        if (quest->GetQuestId() == QUEST_PRECIOUS_CARGO)
            PlayerSelfCast(me, player, SPELL_PRECIOUS_CARGO_QUEST_ACCEPT);
    }
};

// 36143 - Gyrochoppa: flies the player over the Alliance ships to Thrall's cage
struct npc_lost_isles_precious_cargo_gyrochoppa : public ScriptedAI
{
    npc_lost_isles_precious_cargo_gyrochoppa(Creature* creature) : ScriptedAI(creature) { }

    enum : uint32 { POINT_GYROCHOPPA_CAGE = 1 };

    void AttackStart(Unit* /*who*/) override { }
    void EnterEvadeMode(EvadeReason /*why*/) override { }
    void OnCharmed(bool /*isNew*/) override { }

    void PassengerBoarded(Unit* passenger, int8 /*seatId*/, bool apply) override
    {
        if (!apply || !passenger->IsPlayer() || _flightStarted)
            return;

        _flightStarted = true;
        _playerGuid = passenger->GetGUID();

        Movement::PointsArray points;
        points.emplace_back(me->GetPositionX(), me->GetPositionY(), me->GetPositionZ());
        points.insert(points.end(), GyrochoppaPath.begin(), GyrochoppaPath.end());
        me->GetMotionMaster()->LaunchMoveSpline([points = std::move(points)](Movement::MoveSplineInit& init)
        {
            init.MovebyPath(points);
            init.SetFly();
            init.SetSmooth();
            init.SetUncompressed();
            init.SetVelocity(44.99f);
        }, POINT_GYROCHOPPA_CAGE, MOTION_PRIORITY_NORMAL, EFFECT_MOTION_TYPE);
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type != EFFECT_MOTION_TYPE || id != POINT_GYROCHOPPA_CAGE)
            return;

        // As retail: the Gyrochoppa makes the player cast Up, Up & Away! (kill credit + explosion), then lets go
        if (Player* player = ObjectAccessor::GetPlayer(*me, _playerGuid))
            CastAt(me, player, SPELL_PRECIOUS_CARGO_KILL_CREDIT);
        if (Vehicle* kit = me->GetVehicleKit())
            kit->RemoveAllPassengers();
        me->DespawnOrUnsummon(1s);
    }

private:
    bool _flightStarted = false;
    ObjectGuid _playerGuid;
};

// A logout during the flight leaves the player without the Gyrochoppa and the quest open: on the next login the player is put
// back at the Gyrochoppa and the flight starts again (our choice; retail's handling of this is not known). The quest's only
// objective is reaching Thrall, so a player who already landed by the cage is left there.
Position const GyrochoppaPickupPos = { 846.7f, 3335.5f, 10.1f, 2.75f };
Position const GyrochoppaLandingPos = { 971.5f, 3802.3f, 14.4f };

class player_lost_isles_precious_cargo : public PlayerScript
{
public:
    player_lost_isles_precious_cargo() : PlayerScript("player_lost_isles_precious_cargo") { }

    void OnLogin(Player* player, bool /*firstLogin*/) override
    {
        if (player->GetQuestStatus(QUEST_PRECIOUS_CARGO) != QUEST_STATUS_INCOMPLETE)
            return;

        player->m_Events.AddEventAtOffset([player]()
        {
            if (player->GetQuestStatus(QUEST_PRECIOUS_CARGO) != QUEST_STATUS_INCOMPLETE || player->GetVehicle() || !player->IsAlive()
                || player->GetMapId() != 648 || player->GetExactDist2d(GyrochoppaLandingPos) < 200.0f)
                return;

            player->NearTeleportTo(GyrochoppaPickupPos);
            player->m_Events.AddEventAtOffset([player]()
            {
                if (player->GetQuestStatus(QUEST_PRECIOUS_CARGO) == QUEST_STATUS_INCOMPLETE && !player->GetVehicle())
                    player->CastSpell(player, SPELL_PRECIOUS_CARGO_QUEST_ACCEPT, true);
            }, 1500ms);
        }, 2s);
    }
};

// 36145 - Thrall (in the Arcane Cage): as retail, talking to him gives the Precious Cargo credit and opens his cage
struct npc_lost_isles_thrall_prisoner : public ScriptedAI
{
    npc_lost_isles_thrall_prisoner(Creature* creature) : ScriptedAI(creature) { }

    static constexpr uint32 GO_ARCANE_CAGE = 195704;

    bool OnGossipHello(Player* player) override
    {
        if (player->GetQuestStatus(QUEST_PRECIOUS_CARGO) != QUEST_STATUS_INCOMPLETE)
            return false;

        CreditPlayer(me, player, me->GetEntry());
        if (GameObject* cage = me->FindNearestGameObject(GO_ARCANE_CAGE, 10.0f))
            cage->UseDoorOrButton();
        return false;
    }

    // Taking Meet Me Up Top moves the player to the next phase (cage open, Thrall at the boat) at once
    void OnQuestAccept(Player* player, Quest const* quest) override
    {
        if (quest->GetQuestId() == QUEST_MEET_ME_UP_TOP)
            PhasingHandler::OnConditionChange(player);
    }
};

/*######
## Warchief's Revenge (14243)
######*/

enum WarchiefsRevenge
{
    QUEST_WARCHIEFS_REVENGE     = 14243,
    NPC_FLEET_STALKER           = 36177,
    SPELL_WR_QUEST_ACCEPT       = 68408,

    POINT_CYCLONE_START         = 1,
    POINT_CYCLONE_LOOP          = 2,
    POINT_CYCLONE_LAND          = 3
};

// The cyclone's flight on retail: a smooth climb off Thrall's boat, one cyclic loop over the fleet at 12 yd/s, and as soon as
// the quest is complete the way back to the rocket sling at 32 yd/s.
std::array<G3D::Vector3, 3> const CycloneLiftPath =
{ {
    { 984.955f, 3826.142f, 10.0254f }, { 995.304f, 3830.475f, 11.0810f }, { 1005.217f, 3832.419f, 14.5254f }
} };

std::array<G3D::Vector3, 22> const CycloneLoopPath =
{ {
    { 1042.180f, 3857.240f, 23.6018f }, { 1071.380f, 3852.879f, 21.1852f }, { 1097.259f, 3826.478f, 18.9074f }, { 1097.905f, 3780.767f, 20.2963f },
    { 1062.802f, 3755.345f, 22.8518f }, { 1033.106f, 3773.803f, 23.6018f }, { 1021.788f, 3827.314f, 20.9907f }, { 1004.835f, 3861.208f, 19.9629f },
    { 962.510f, 3859.352f, 20.2962f }, { 937.915f, 3841.934f, 19.2685f }, { 903.885f, 3827.217f, 19.5740f }, { 867.177f, 3849.851f, 21.3240f },
    { 866.325f, 3895.795f, 21.5185f }, { 893.655f, 3935.707f, 20.8796f }, { 936.509f, 3944.062f, 21.1296f }, { 968.710f, 3914.839f, 20.3796f },
    { 952.700f, 3861.260f, 24.5464f }, { 936.175f, 3820.981f, 21.9352f }, { 943.955f, 3785.924f, 22.2685f }, { 975.882f, 3771.541f, 20.7131f },
    { 1004.325f, 3782.394f, 21.7130f }, { 1022.352f, 3831.351f, 24.6297f }
} };

std::array<G3D::Vector3, 9> const CycloneLeavePath =
{ {
    { 956.424f, 3740.380f, 70.9630f }, { 950.879f, 3662.270f, 14.7962f }, { 915.736f, 3451.169f, 2.2963f }, { 907.142f, 3327.420f, 23.4872f },
    { 960.321f, 3212.715f, 111.3099f }, { 995.898f, 3143.984f, 145.0299f }, { 1007.958f, 3070.123f, 147.6410f }, { 901.752f, 2926.977f, 147.6410f },
    { 872.495f, 2765.590f, 119.8911f }
} };

// 68440, 68441 - Chain Lightning (Thrall and the stalkers on the Alliance fleet): as retail, the bolt runs on through up to
// 12 stalkers across the ships. The stalkers stand about 13 yd apart, past the 10 yd a magic chain spell may jump, so the
// chain is laid here: from the first stalker on to the nearest one not yet hit, at most 25 yd a jump (our choice).
// Retail only ever hits the 33 stalkers up on the decks and rigging, never those in the water or low on the hulls; those
// spawns carry the StringId lost_isles_fleet_deck.
constexpr std::string_view STRING_ID_FLEET_DECK = "lost_isles_fleet_deck";

class spell_lost_isles_fleet_chain_lightning : public SpellScript
{
    void SetChain(std::list<WorldObject*>& targets)
    {
        Unit* caster = GetCaster();
        std::list<Creature*> stalkers;
        caster->GetCreatureListWithEntryInGrid(stalkers, NPC_FLEET_STALKER, 120.0f);
        stalkers.remove_if([caster](Creature* stalker) { return stalker == caster || !stalker->HasStringId(STRING_ID_FLEET_DECK); });

        targets.clear();
        if (stalkers.empty())
            return;

        WorldObject* from = caster;
        for (uint32 jump = 0; jump < 11 && !stalkers.empty(); ++jump)
        {
            auto next = std::min_element(stalkers.begin(), stalkers.end(), [from](Creature* a, Creature* b)
            {
                return from->GetExactDistSq(a) < from->GetExactDistSq(b);
            });
            if (from != caster && from->GetExactDist(*next) > 25.0f)
                break;
            targets.push_back(*next);
            from = *next;
            stalkers.erase(next);
        }
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_lost_isles_fleet_chain_lightning::SetChain, EFFECT_0, TARGET_UNIT_NEARBY_ENTRY);
    }
};

enum WarchiefsRevengeLadders
{
    SPELL_ROPE_LADDER_A_COVER   = 68838,
    SPELL_ROPE_LADDER_B_COVER   = 68840,
    SPELL_ROPE_LADDER_A         = 68488,
    SPELL_ROPE_LADDER_B         = 68489
};

// 68838 / 68840 - Warchief's Revenge: Rope Ladder A / B - Cover: the Rope Ladders (196396, 196397) on the side of Thrall's
// boat cast these on the player who uses them; they make the player climb aboard (68488 / 68489).
class spell_lost_isles_rope_ladder_cover : public SpellScript
{
    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        Unit* target = GetHitUnit();
        if (!target)
            return;

        uint32 climb = GetSpellInfo()->Id == SPELL_ROPE_LADDER_A_COVER ? SPELL_ROPE_LADDER_A : SPELL_ROPE_LADDER_B;
        target->CastSpell(target, climb, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_lost_isles_rope_ladder_cover::HandleScript, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

// 36178 - Cyclone of the Elements: circles the Alliance fleet until the player is done, then carries them back
struct npc_lost_isles_warchiefs_revenge_cyclone : public ScriptedAI
{
    npc_lost_isles_warchiefs_revenge_cyclone(Creature* creature) : ScriptedAI(creature) { }

    void AttackStart(Unit* /*who*/) override { }
    void EnterEvadeMode(EvadeReason /*why*/) override { }
    void OnCharmed(bool /*isNew*/) override { }

    void PassengerBoarded(Unit* passenger, int8 /*seatId*/, bool apply) override
    {
        if (!passenger->IsPlayer())
            return;

        if (!apply)
        {
            me->DespawnOrUnsummon(1s);
            return;
        }

        if (_flying)
            return;

        _flying = true;
        me->SetCanFly(true);
        me->SetDisableGravity(true);
        Fly(POINT_CYCLONE_START, CycloneLiftPath.data(), CycloneLiftPath.size(), 12.0f, false);
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type != EFFECT_MOTION_TYPE)
            return;

        if (id == POINT_CYCLONE_START)
        {
            _looping = true;
            _checkTimer = 500;
            Fly(POINT_CYCLONE_LOOP, CycloneLoopPath.data(), CycloneLoopPath.size(), 12.0f, true);
        }
        else if (id == POINT_CYCLONE_LAND)
        {
            if (Vehicle* kit = me->GetVehicleKit())
                kit->RemoveAllPassengers();
            me->DespawnOrUnsummon(1s);
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (!_looping)
            return;

        if (_checkTimer > diff)
        {
            _checkTimer -= diff;
            return;
        }

        _checkTimer = 500;
        Player* player = GetPlayerPassenger(me);
        if (!player || player->GetQuestStatus(QUEST_WARCHIEFS_REVENGE) != QUEST_STATUS_COMPLETE)
            return;

        _looping = false;
        Fly(POINT_CYCLONE_LAND, CycloneLeavePath.data(), CycloneLeavePath.size(), 32.0f, false);
    }

private:
    void Fly(uint32 pointId, G3D::Vector3 const* path, size_t count, float velocity, bool cyclic)
    {
        Movement::PointsArray points;
        points.emplace_back(me->GetPositionX(), me->GetPositionY(), me->GetPositionZ());
        points.insert(points.end(), path, path + count);
        me->GetMotionMaster()->LaunchMoveSpline([points = std::move(points), velocity, cyclic](Movement::MoveSplineInit& init)
        {
            init.MovebyPath(points);
            init.SetFly();
            init.SetSmooth();
            init.SetUncompressed();
            init.SetVelocity(velocity);
            if (cyclic)
                init.SetCyclic();
        }, pointId, MOTION_PRIORITY_NORMAL, EFFECT_MOTION_TYPE);
    }

    uint32 _checkTimer = 0;
    bool _flying = false;
    bool _looping = false;
};

/*######
## Up, Up & Away! (14244)
######*/

enum UpUpAndAway
{
    QUEST_UP_UP_AND_AWAY            = 14244,

    SPELL_ROCKET_BLAST              = 66110,
    SPELL_SLING_ROCKET_DONE         = 68576,
    SPELL_SUMMON_CHARACTER_ROCKET   = 68806,
    SPELL_UUAA_KILL_CREDIT          = 68813,
    SPELL_UUAA_SUMMON_GALLYWIX      = 68815,
    SPELL_SUMMON_GALLYWIX_ROCKET    = 68819,

    TALK_SASSY_TRADE_PRINCE         = 0,

    POINT_GALLYWIX_ROCKET           = 1,
    POINT_GALLYWIX_ROCKET_UP        = 2,
    POINT_SLING_ROCKET_LANDED       = 3,

    TALK_GALLYWIX_BIGSHOT           = 0,
    TALK_GALLYWIX_CRUSH             = 1,
    TALK_GALLYWIX_MARK_MY_WORDS     = 2
};

Position const GallywixRocketWalkPos = { 869.895996f, 2744.302246f, 122.355782f };
Position const GallywixRocketFlyPos = { 907.387085f, 2662.028320f, 193.833740f };

// Retail: one smooth flying spline from the sling (878.42, 2740.18, 130.87) across the Dire Strait, 469 yd in 11742 ms
std::array<G3D::Vector3, 8> const SlingRocketPath =
{ {
    { 882.4566f, 2726.0642f, 146.08559f }, { 890.9149f, 2697.6902f, 164.52917f }, { 916.3698f, 2591.611f, 207.50221f },
    { 928.4583f, 2538.9722f, 196.30786f }, { 932.9393f, 2506.7014f, 167.41858f }, { 941.31946f, 2463.6199f, 111.22463f },
    { 945.63367f, 2440.6145f, 69.7246f }, { 945.26215f, 2396.8247f, 4.585697f }
} };
float constexpr SlingRocketVelocity = 39.98f;

// 36425 - Sassy Hardwrench (Rocket Sling)
struct npc_lost_isles_sassy_rocket_sling : public ScriptedAI
{
    npc_lost_isles_sassy_rocket_sling(Creature* creature) : ScriptedAI(creature) { }

    void OnQuestAccept(Player* player, Quest const* quest) override
    {
        if (quest->GetQuestId() != QUEST_UP_UP_AND_AWAY)
            return;

        Talk(TALK_SASSY_TRADE_PRINCE, player);
        PlayerSelfCast(me, player, SPELL_UUAA_SUMMON_GALLYWIX);
    }
};

// 36513 - Trade Prince Gallywix: rants at the player and escapes in his own sling rocket
struct npc_lost_isles_gallywix_sling : public ScriptedAI
{
    npc_lost_isles_gallywix_sling(Creature* creature) : ScriptedAI(creature) { }

    void IsSummonedBy(WorldObject* summoner) override
    {
        ObjectGuid playerGuid = summoner->GetGUID();
        me->SetReactState(REACT_PASSIVE);
        // Retail: first yell about 1 s after he appears, turns to the player, second yell about 8 s after he appears.
        // The player is out of sight by then; the last yell and his own rocket follow a few seconds later (our timing).
        _scheduler
            .Schedule(1s, [this](TaskContext /*context*/) { Talk(TALK_GALLYWIX_BIGSHOT); })
            .Schedule(4s, [this, playerGuid](TaskContext /*context*/)
            {
                if (Player* player = ObjectAccessor::GetPlayer(*me, playerGuid))
                    me->SetFacingToObject(player);
            })
            .Schedule(8s, [this](TaskContext /*context*/) { Talk(TALK_GALLYWIX_CRUSH); })
            .Schedule(14s, [this, playerGuid](TaskContext /*context*/)
            {
                Talk(TALK_GALLYWIX_MARK_MY_WORDS, ObjectAccessor::GetPlayer(*me, playerGuid));
                me->GetMotionMaster()->MovePoint(POINT_GALLYWIX_ROCKET, GallywixRocketWalkPos);
            });
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type != POINT_MOTION_TYPE || id != POINT_GALLYWIX_ROCKET)
            return;

        // His rocket brings its own Gallywix in the seat
        DoCastSelf(SPELL_SUMMON_GALLYWIX_ROCKET, true);
        me->DespawnOrUnsummon();
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
    }

private:
    TaskScheduler _scheduler;
};

// 36514 - Sling Rocket (Trade Prince Gallywix's)
struct npc_lost_isles_gallywix_rocket : public ScriptedAI
{
    npc_lost_isles_gallywix_rocket(Creature* creature) : ScriptedAI(creature) { }

    void IsSummonedBy(WorldObject* /*summoner*/) override
    {
        me->SetReactState(REACT_PASSIVE);
        me->SetCanFly(true);
        me->SetDisableGravity(true);
        me->SetSpeed(MOVE_FLIGHT, 21.0f);
        _scheduler.Schedule(2s, [this](TaskContext /*context*/)
        {
            DoCastSelf(SPELL_ROCKET_BLAST, true);
            me->GetMotionMaster()->MovePoint(POINT_GALLYWIX_ROCKET_UP, GallywixRocketFlyPos, false);
            me->DespawnOrUnsummon(5s);
        });
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
    }

private:
    TaskScheduler _scheduler;
};

// 196439 - Rocket Sling
struct go_lost_isles_rocket_sling : public GameObjectAI
{
    go_lost_isles_rocket_sling(GameObject* go) : GameObjectAI(go) { }

    bool OnGossipSelect(Player* player, uint32 /*menuId*/, uint32 /*gossipListId*/) override
    {
        CloseGossipMenuFor(player);
        if (player->GetQuestStatus(QUEST_UP_UP_AND_AWAY) == QUEST_STATUS_INCOMPLETE && !player->GetVehicle())
            PlayerSelfCast(me, player, SPELL_SUMMON_CHARACTER_ROCKET);
        return true;
    }
};

// 36505 - Sling Rocket: shoots the player across the Dire Strait. Retail: the player boards it on the summon (68804 -> 68805),
// it lifts off about 1.3 s later, and on landing it makes the player cast the kill credit (68813 -> 66127), lets go and is gone
struct npc_lost_isles_sling_rocket : public ScriptedAI
{
    npc_lost_isles_sling_rocket(Creature* creature) : ScriptedAI(creature) { }

    void AttackStart(Unit* /*who*/) override { }
    void EnterEvadeMode(EvadeReason /*why*/) override { }
    void OnCharmed(bool /*isNew*/) override { }

    void PassengerBoarded(Unit* passenger, int8 /*seatId*/, bool apply) override
    {
        if (!passenger->IsPlayer())
            return;

        if (!apply)
        {
            // Off the rocket before it landed (logout, teleport): the quest stays open and the sling can be used again
            if (!_landed)
                me->DespawnOrUnsummon();
            return;
        }

        if (_flightStarted)
            return;

        _flightStarted = true;
        _playerGuid = passenger->GetGUID();
        DoCastSelf(SPELL_ROCKET_BLAST, true);
        _scheduler.Schedule(1300ms, [this](TaskContext /*context*/)
        {
            Movement::PointsArray points;
            points.emplace_back(me->GetPositionX(), me->GetPositionY(), me->GetPositionZ());
            points.insert(points.end(), SlingRocketPath.begin(), SlingRocketPath.end());
            me->SetCanFly(true);
            me->SetDisableGravity(true);
            me->GetMotionMaster()->LaunchMoveSpline([points = std::move(points)](Movement::MoveSplineInit& init)
            {
                init.MovebyPath(points);
                init.SetFly();
                init.SetSmooth();
                init.SetUncompressed();
                init.SetVelocity(SlingRocketVelocity);
            }, POINT_SLING_ROCKET_LANDED, MOTION_PRIORITY_NORMAL, EFFECT_MOTION_TYPE);
        });
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type != EFFECT_MOTION_TYPE || id != POINT_SLING_ROCKET_LANDED)
            return;

        _landed = true;
        if (Player* player = ObjectAccessor::GetPlayer(*me, _playerGuid))
            CastAt(me, player, SPELL_UUAA_KILL_CREDIT);
        DoCastSelf(SPELL_SLING_ROCKET_DONE, true);
        if (Vehicle* kit = me->GetVehicleKit())
            kit->RemoveAllPassengers();
        me->DespawnOrUnsummon(400ms);
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
    }

private:
    TaskScheduler _scheduler;
    ObjectGuid _playerGuid;
    bool _flightStarted = false;
    bool _landed = false;
};

/*######
## It's a Town-In-A-Box (14245)
######*/

enum TownInABox
{
    NPC_TOWN_IN_A_BOX_CREDIT = 38024
};

// 71091 - It's A Town-In-A-Box: Town-In-A-Box Plunger - Effect 2
class spell_lost_isles_town_in_a_box_plunger : public SpellScript
{
    void HandleForceCast(SpellEffIndex effIndex)
    {
        // The forced Quest Phase 05 aura belongs to the old phasing; phase_area moves the player on with the quest
        PreventHitDefaultEffect(effIndex);
        if (Player* player = GetCaster()->ToPlayer())
            player->KilledMonsterCredit(NPC_TOWN_IN_A_BOX_CREDIT);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_lost_isles_town_in_a_box_plunger::HandleForceCast, EFFECT_0, SPELL_EFFECT_FORCE_CAST);
    }
};

/*######
## Trading Up (24741)
######*/

enum TradingUp
{
    NPC_SPINY_RAPTOR                    = 38187,
    GO_RAPTOR_TRAP                      = 201972,
    SPELL_BLOODY_EXPLOSION              = 35309,
    SPELL_PERMANENT_FEIGN_DEATH         = 29266,
    SPELL_SUMMON_RAPTOR_EGG_MASTER      = 66723,
    SPELL_SUMMON_SPINY_RAPTOR_EGG       = 66726,
    SPELL_WILD_CLUCKER_EGG_VISUAL       = 71355,
    POINT_RAPTOR_TRAP                   = 1
};

// 38195 - Wild Clucker Egg, put into the nearest Raptor Trap by Wild Clucker Eggs (56576). The nearest Spiny Raptor runs
// to it and the trap kills it; the egg then makes the player summon a Raptor Egg in the trap (66726), which holds the
// Spiny Raptor Egg. Timings from the retail sniff: egg gone 2 s and raptor 3 s after the trap shuts, trap back later.
// The nearest raptor goes for the egg even when it is fighting the player: it drops the fight and runs to the trap.
struct npc_lost_isles_wild_clucker_egg : public ScriptedAI
{
    npc_lost_isles_wild_clucker_egg(Creature* creature) : ScriptedAI(creature) { }

    // It is summoned as a guardian, which would follow the player; retail keeps it rooted in the trap
    void JustAppeared() override { }
    void EnterEvadeMode(EvadeReason /*why*/) override { }

    void IsSummonedBy(WorldObject* summoner) override
    {
        _summonerGuid = summoner->GetGUID();
        me->SetReactState(REACT_PASSIVE);
        me->GetMotionMaster()->Clear();
        me->GetMotionMaster()->MoveIdle();
        me->SetControlled(true, UNIT_STATE_ROOT);
        me->SetDisableGravity(true);
        DoCastSelf(SPELL_WILD_CLUCKER_EGG_VISUAL, true);

        Creature* raptor = me->FindNearestCreature(NPC_SPINY_RAPTOR, 30.0f);
        if (!raptor)
            return;

        _raptorGuid = raptor->GetGUID();
        Position const pos = me->GetPosition();
        DoWithPair(me, raptor, [pos](WorldObject* /*egg*/, WorldObject* other)
        {
            Creature* raptor = other->ToCreature();
            // Drop any fight: a raptor chasing the player would otherwise keep chasing instead of going for the egg
            raptor->CombatStop(true);
            raptor->GetThreatManager().ClearAllThreat();
            raptor->SetReactState(REACT_PASSIVE);
            raptor->GetMotionMaster()->Clear();
            raptor->GetMotionMaster()->MovePoint(POINT_RAPTOR_TRAP, pos);
        });

        _scheduler.Schedule(250ms, [this](TaskContext context)
        {
            Creature* raptor = ObjectAccessor::GetCreature(*me, _raptorGuid);
            if (!raptor || !raptor->IsAlive())
                return;

            if (raptor->GetExactDist2d(me) > 3.0f)
            {
                // Our choice: a raptor that has not reached the trap in 15 s (stuck, or pulled away) gives up and is a raptor again
                if (++_waitTicks > 60)
                {
                    DoWithPair(me, raptor, [](WorldObject* /*egg*/, WorldObject* other)
                    {
                        Creature* raptor = other->ToCreature();
                        raptor->InitializeReactState();
                        raptor->GetMotionMaster()->Clear();
                        raptor->GetMotionMaster()->MoveTargetedHome();
                    });
                    me->DespawnOrUnsummon(1s);
                    return;
                }

                // Keep it on its way, a hit from the player must not turn it around
                if (!raptor->isMoving())
                {
                    Position const pos = me->GetPosition();
                    DoWithPair(me, raptor, [pos](WorldObject* /*egg*/, WorldObject* other)
                    {
                        Creature* raptor = other->ToCreature();
                        raptor->CombatStop(true);
                        raptor->GetMotionMaster()->Clear();
                        raptor->GetMotionMaster()->MovePoint(POINT_RAPTOR_TRAP, pos);
                    });
                }
                context.Repeat(250ms);
                return;
            }

            SpringTrap(raptor);
        });
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
    }

private:
    void SpringTrap(Creature* raptor)
    {
        DoWithPair(me, raptor, [](WorldObject* /*egg*/, WorldObject* other)
        {
            Creature* raptor = other->ToCreature();
            raptor->GetMotionMaster()->Clear();
            raptor->StopMoving();
            raptor->CastSpell(raptor, SPELL_BLOODY_EXPLOSION, true);
            raptor->CastSpell(raptor, SPELL_PERMANENT_FEIGN_DEATH, true);
            raptor->DespawnOrUnsummon(3s);
        });

        DoCastSelf(SPELL_SUMMON_RAPTOR_EGG_MASTER, true);
        if (Player* player = ObjectAccessor::GetPlayer(*me, _summonerGuid))
            PlayerSelfCast(me, player, SPELL_SUMMON_SPINY_RAPTOR_EGG);

        if (GameObject* trap = me->FindNearestGameObject(GO_RAPTOR_TRAP, 5.0f))
        {
            DoWithPair(me, trap, [](WorldObject* /*egg*/, WorldObject* other)
            {
                GameObject* trap = other->ToGameObject();
                trap->SendCustomAnim(0);
                trap->DespawnOrUnsummon(1200ms);
            });
        }

        me->DespawnOrUnsummon(2s);
    }

    TaskScheduler _scheduler;
    ObjectGuid _summonerGuid;
    ObjectGuid _raptorGuid;
    uint32 _waitTicks = 0;
};

void AddSC_lost_isles()
{
    // Don't Go Into the Light!, Goblin Escape Pods
    RegisterSpellScript(spell_lost_isles_near_death);
    RegisterCreatureAI(npc_lost_isles_doc_zapnozzle);
    RegisterGameObjectAI(go_lost_isles_goblin_escape_pod);
    RegisterCreatureAI(npc_lost_isles_escape_pod_survivor);

    // Monkey Business, Miner Troubles, Capturing the Unknown
    RegisterCreatureAI(npc_lost_isles_bomb_monkey);
    RegisterCreatureAI(npc_lost_isles_foreman_dampwick);
    RegisterCreatureAI(npc_lost_isles_frightened_miner);
    RegisterSpellScript(spell_lost_isles_ctu_snapflash);

    // Weed Whacker, Infrared = Infradead, To the Cliffs
    RegisterCreatureAI(npc_lost_isles_weed);
    RegisterCreatureAI(npc_lost_isles_vine_orc);
    RegisterSpellScript(spell_lost_isles_weed_whacker);
    RegisterSpellScript(spell_lost_isles_weed_whacker_aura);
    RegisterCreatureAI(npc_lost_isles_kilag_gorefang);
    RegisterSpellScript(spell_lost_isles_infrared_orc_scout);
    RegisterCreatureAI(npc_lost_isles_cliff_bastia);

    // Precious Cargo, Meet Me Up Top, Warchief's Revenge
    RegisterCreatureAI(npc_lost_isles_gyrochoppa_quest_giver);
    RegisterCreatureAI(npc_lost_isles_precious_cargo_gyrochoppa);
    new player_lost_isles_precious_cargo();
    RegisterCreatureAI(npc_lost_isles_thrall_prisoner);
    RegisterCreatureAI(npc_lost_isles_warchiefs_revenge_cyclone);
    RegisterSpellScript(spell_lost_isles_fleet_chain_lightning);
    RegisterSpellScript(spell_lost_isles_rope_ladder_cover);

    // Up, Up & Away!, It's a Town-In-A-Box
    RegisterCreatureAI(npc_lost_isles_sassy_rocket_sling);
    RegisterCreatureAI(npc_lost_isles_gallywix_sling);
    RegisterCreatureAI(npc_lost_isles_gallywix_rocket);
    RegisterGameObjectAI(go_lost_isles_rocket_sling);
    RegisterCreatureAI(npc_lost_isles_sling_rocket);
    RegisterSpellScript(spell_lost_isles_town_in_a_box_plunger);

    // Trading Up
    RegisterCreatureAI(npc_lost_isles_wild_clucker_egg);
}
