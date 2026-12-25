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

// The Lost Isles (map 648, zone 4720), main island: from Cluster Cluck to Warchief's Emissary, when the goblins leave
// for Orgrimmar. The first island is in zone_lost_isles.cpp. Most of this part of the chain is plain quest data plus the
// phases 180-185 set up in the world database; the scripts below are only the pieces the engine cannot do from data.

#include "ScriptMgr.h"
#include "Containers.h"
#include "CrossPartitionGuard.h"
#include "GameObject.h"
#include "Map.h"
#include "MotionMaster.h"
#include "MoveSplineInit.h"
#include "ObjectAccessor.h"
#include "PhasingHandler.h"
#include "Player.h"
#include "QuestDef.h"
#include "ScriptedCreature.h"
#include "SpellAuraEffects.h"
#include "SpellInfo.h"
#include "SpellScript.h"
#include "TaskScheduler.h"
#include "Vehicle.h"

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

// Kill credit for `player`, on the thread that may touch it
void CreditPlayer(WorldObject* from, Player* player, uint32 creditEntry)
{
    DoWithPair(from, player, [creditEntry](WorldObject* /*from*/, WorldObject* target)
    {
        target->ToPlayer()->KilledMonsterCredit(creditEntry);
    });
}

// `creature` despawns after `delay`, on the thread that may touch it
void DespawnFrom(WorldObject* from, Creature* creature, Milliseconds delay)
{
    DoWithPair(from, creature, [delay](WorldObject* /*from*/, WorldObject* target)
    {
        target->ToCreature()->DespawnOrUnsummon(delay);
    });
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
## Cluster Cluck (24671)
######*/

enum ClusterCluck
{
    QUEST_CLUSTER_CLUCK                 = 24671,
    NPC_WILD_CLUCKER                    = 38111,
    NPC_CLUSTER_CLUCK_KILL_CREDIT       = 38117,
    SPELL_REMOTE_CONTROL_FIREWORKS      = 71170,
    SPELL_REMOTE_CONTROL_FIREWORKS_AURA = 74177,
    POINT_CLUCKER_PEN                   = 1
};

// Retail: a Wild Clucker with the fireworks on it flies one of these crazy loops at speed 16 and always lands in Hobart's pen
std::array<std::vector<G3D::Vector3>, 5> const WildCluckerFlights =
{ {
    { { 912.377f, 2346.825f, 35.230f }, { 887.479f, 2334.231f, 29.341f }, { 905.549f, 2321.997f, 24.841f }, { 920.854f, 2330.102f, 36.980f },
      { 913.505f, 2343.212f, 19.925f }, { 878.769f, 2339.443f, 16.480f }, { 891.981f, 2316.307f, 22.786f }, { 918.245f, 2320.299f, 29.675f },
      { 930.017f, 2352.038f, 21.452f }, { 908.311f, 2374.226f, 10.980f }, { 893.932f, 2360.804f, 27.556f }, { 903.488f, 2323.132f, 22.056f },
      { 942.161f, 2320.125f, 22.056f }, { 937.745f, 2333.927f, 14.917f }, { 904.273f, 2334.252f, 5.778f } },
    { { 932.483f, 2348.561f, 31.815f }, { 951.203f, 2338.837f, 31.815f }, { 951.108f, 2322.901f, 31.815f }, { 912.517f, 2315.889f, 31.815f },
      { 854.052f, 2341.748f, 31.815f }, { 853.330f, 2370.637f, 31.815f }, { 906.785f, 2370.408f, 31.815f }, { 930.575f, 2360.833f, 22.370f },
      { 953.504f, 2334.222f, 22.370f }, { 928.476f, 2306.429f, 22.370f }, { 901.490f, 2310.816f, 22.370f }, { 868.403f, 2341.790f, 22.370f },
      { 881.870f, 2369.720f, 22.370f }, { 917.976f, 2370.531f, 17.565f }, { 958.332f, 2344.517f, 15.259f }, { 942.948f, 2321.483f, 15.259f },
      { 903.583f, 2334.736f, 5.870f } },
    { { 917.023f, 2334.800f, 22.128f }, { 883.278f, 2330.825f, 22.128f }, { 889.571f, 2270.689f, 22.128f }, { 924.644f, 2256.200f, 22.128f },
      { 971.526f, 2304.970f, 22.128f }, { 957.661f, 2380.715f, 19.073f }, { 890.141f, 2464.736f, 22.128f }, { 840.649f, 2421.391f, 22.128f },
      { 878.241f, 2316.163f, 21.128f }, { 937.599f, 2293.726f, 21.128f }, { 948.632f, 2310.512f, 18.378f }, { 924.512f, 2331.540f, 12.100f },
      { 903.882f, 2334.248f, 5.406f } },
    { { 919.790f, 2329.122f, 24.562f }, { 914.035f, 2346.943f, 24.562f }, { 882.486f, 2349.188f, 24.562f }, { 903.326f, 2329.467f, 24.562f },
      { 914.174f, 2340.146f, 20.423f }, { 899.642f, 2342.917f, 18.868f }, { 892.326f, 2324.422f, 18.868f }, { 904.977f, 2302.767f, 18.868f },
      { 925.918f, 2311.030f, 18.868f }, { 917.385f, 2328.795f, 11.562f }, { 903.826f, 2334.477f, 5.118f } },
    { { 911.936f, 2339.627f, 30.785f }, { 938.014f, 2331.889f, 30.785f }, { 928.062f, 2315.016f, 30.785f }, { 930.913f, 2362.617f, 30.785f },
      { 913.135f, 2340.300f, 30.785f }, { 920.967f, 2313.236f, 30.785f }, { 936.934f, 2327.406f, 30.785f }, { 932.700f, 2327.210f, 30.785f },
      { 904.120f, 2334.342f, 5.924f } }
} };
float constexpr WildCluckerFlightSpeed = 16.0f;

// 71170 - Remote Control Fireworks: the quest item, used on a Wild Clucker. Retail: the credit comes at once
class spell_lost_isles_remote_control_fireworks : public SpellScript
{
    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Player* player = GetCaster()->ToPlayer();
        Creature* clucker = GetHitCreature();
        if (!player || !clucker || clucker->GetEntry() != NPC_WILD_CLUCKER || !clucker->IsAlive())
            return;

        // Already has fireworks on it
        if (clucker->HasAura(SPELL_REMOTE_CONTROL_FIREWORKS_AURA))
            return;

        if (player->GetQuestStatus(QUEST_CLUSTER_CLUCK) == QUEST_STATUS_INCOMPLETE)
            player->KilledMonsterCredit(NPC_CLUSTER_CLUCK_KILL_CREDIT);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_lost_isles_remote_control_fireworks::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 38111 - Wild Clucker. Retail: with the fireworks on (74177) it stops, about 7 s later shoots off on a wild loop and lands in
// Hobart's pen, where it is gone; it comes back with its spawn timer
struct npc_lost_isles_wild_clucker : public ScriptedAI
{
    npc_lost_isles_wild_clucker(Creature* creature) : ScriptedAI(creature) { }

    void Reset() override
    {
        _scheduler.CancelAll();
        if (_launched)
        {
            _launched = false;
            me->SetCanFly(false);
            me->SetDisableGravity(false);
            me->SetImmuneToAll(false);
            me->InitializeReactState();
        }
    }

    void SpellHit(WorldObject* /*caster*/, SpellInfo const* spellInfo) override
    {
        if (spellInfo->Id != SPELL_REMOTE_CONTROL_FIREWORKS || _launched || !me->IsAlive())
            return;

        _launched = true;
        me->SetReactState(REACT_PASSIVE);
        me->CombatStop(true);
        me->SetImmuneToAll(true);   // our choice: it cannot be killed on its way to the pen
        me->GetMotionMaster()->Clear();
        me->StopMoving();
        DoCastSelf(SPELL_REMOTE_CONTROL_FIREWORKS_AURA, true);

        _scheduler.Schedule(7s, [this](TaskContext /*context*/)
        {
            std::vector<G3D::Vector3> const& flight = Trinity::Containers::SelectRandomContainerElement(WildCluckerFlights);
            Movement::PointsArray points;
            points.emplace_back(me->GetPositionX(), me->GetPositionY(), me->GetPositionZ());
            points.insert(points.end(), flight.begin(), flight.end());
            me->SetCanFly(true);
            me->SetDisableGravity(true);
            me->GetMotionMaster()->LaunchMoveSpline([points = std::move(points)](Movement::MoveSplineInit& init)
            {
                init.MovebyPath(points);
                init.SetFly();
                init.SetSmooth();
                init.SetUncompressed();
                init.SetVelocity(WildCluckerFlightSpeed);
            }, POINT_CLUCKER_PEN, MOTION_PRIORITY_NORMAL, EFFECT_MOTION_TYPE);
        });
    }

    void MovementInform(uint32 type, uint32 id) override
    {
        if (type == EFFECT_MOTION_TYPE && id == POINT_CLUCKER_PEN)
            me->DespawnOrUnsummon(500ms);
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);

        if (!_launched)
            UpdateVictim();
    }

private:
    TaskScheduler _scheduler;
    bool _launched = false;
};

/*######
## The Biggest Egg Ever (24744)
######*/

enum BiggestEggEver
{
    GO_THE_BIGGEST_EGG_EVER             = 201977,
    SPELL_DETERRENCE_VISUAL_STATE       = 71409,
    SPELL_EGGS_IDLE_SOUND               = 95914
};

// 38227 - The Biggest Egg Ever Spell Visual, summoned where the Mechachicken dies (71422). Retail: it takes on its visual and the
// egg's sound, and The Biggest Egg Ever appears on the spot about 1.4 s later. The egg is only for the player who killed the
// Mechachicken (and that player's group)
struct npc_lost_isles_biggest_egg_visual : public ScriptedAI
{
    npc_lost_isles_biggest_egg_visual(Creature* creature) : ScriptedAI(creature) { }

    void JustAppeared() override { }

    void IsSummonedBy(WorldObject* summoner) override
    {
        me->SetReactState(REACT_PASSIVE);
        DoCastSelf(SPELL_DETERRENCE_VISUAL_STATE, true);
        DoCastSelf(SPELL_EGGS_IDLE_SOUND, true);

        if (Creature* mechachicken = summoner->ToCreature())
            for (ObjectGuid const& tapper : mechachicken->GetTapList())
                if (tapper.IsPlayer())
                {
                    _killerGuid = tapper;
                    break;
                }

        _scheduler.Schedule(1400ms, [this](TaskContext /*context*/)
        {
            Map* map = me->GetMap();
            GameObject* egg = GameObject::CreateGameObject(GO_THE_BIGGEST_EGG_EVER, map, me->GetPosition(),
                QuaternionData::fromEulerAnglesZYX(me->GetOrientation(), 0.0f, 0.0f), 255, GO_STATE_READY);
            if (!egg)
                return;

            PhasingHandler::InheritPhaseShift(egg, me);
            if (!_killerGuid.IsEmpty())
                egg->SetPrivateObjectOwner(_killerGuid);
            egg->SetRespawnTime(60);    // our choice: gone after a minute if nobody loots it
            egg->SetSpawnedByDefault(false);
            map->AddToMap(egg);
        });
        me->DespawnOrUnsummon(60s);
    }

    void UpdateAI(uint32 diff) override
    {
        _scheduler.Update(diff);
    }

private:
    TaskScheduler _scheduler;
    ObjectGuid _killerGuid;
};

/*######
## Town-In-A-Box: Under Attack (24901)
######*/

enum TownInABoxUnderAttack
{
    NPC_BC_ELIMINATOR                   = 38526,
    NPC_TOWN_IN_A_BOX_KILL_CREDIT       = 38536
};

// 38531 - Oomlot Warrior: counts for the player manning a B.C. Eliminator cannon when the cannon kills it
struct npc_lost_isles_oomlot_warrior : public ScriptedAI
{
    npc_lost_isles_oomlot_warrior(Creature* creature) : ScriptedAI(creature) { }

    void JustDied(Unit* killer) override
    {
        if (!killer)
            return;

        Unit* cannon = killer->GetEntry() == NPC_BC_ELIMINATOR ? killer : killer->GetVehicleBase();
        if (!cannon || cannon->GetEntry() != NPC_BC_ELIMINATOR)
            return;

        if (Player* player = GetPlayerPassenger(cannon))
            CreditPlayer(me, player, NPC_TOWN_IN_A_BOX_KILL_CREDIT);
    }
};

/*######
## Zombies vs. Super Booster Rocket Boots (24942)
######*/

enum RocketBoots
{
    QUEST_ZOMBIES_VS_ROCKET_BOOTS       = 24942,
    NPC_SUPER_BOOSTER_ROCKET_BOOTS      = 38802,
    NPC_GOBLIN_ZOMBIE                   = 38753,
    NPC_ZOMBIES_KILL_CREDIT             = 38807,

    SPELL_ROCKET_BOOTS_DAMAGE_TRIGGER   = 72885,
    SPELL_ROCKET_BOOTS_SUMMON           = 72889
};

// 72891 - Super Booster Rocket Boots (quest item): put the boots on
class spell_lost_isles_super_booster_rocket_boots : public SpellScript
{
    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player || player->GetVehicleBase())
            return;

        if (player->GetQuestStatus(QUEST_ZOMBIES_VS_ROCKET_BOOTS) != QUEST_STATUS_INCOMPLETE)
            return;

        player->CastSpell(player, SPELL_ROCKET_BOOTS_SUMMON, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_lost_isles_super_booster_rocket_boots::HandleScript, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

// 72889 - Zombies vs. Super Booster Rocket Boots: Summon Spell. Effect 0 summons and seats the player in the boots,
// effect 1 (dummy on the caster) starts the stomping damage.
class spell_lost_isles_rocket_boots_summon : public SpellScript
{
    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        if (Unit* caster = GetCaster())
            caster->CastSpell(caster, SPELL_ROCKET_BOOTS_DAMAGE_TRIGGER, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_lost_isles_rocket_boots_summon::HandleDummy, EFFECT_1, SPELL_EFFECT_DUMMY);
    }
};

// 72885 - Zombies vs. Super Booster Rocket Boots: Damage - Trigger. Lasts while the player wears the boots; once the
// quest is complete the player steps out of them.
class spell_lost_isles_rocket_boots_damage_trigger : public AuraScript
{
    void HandlePeriodic(AuraEffect const* /*aurEff*/)
    {
        Unit* target = GetTarget();
        Unit* boots = target->GetVehicleBase();
        if (!boots || boots->GetEntry() != NPC_SUPER_BOOSTER_ROCKET_BOOTS)
        {
            PreventDefaultAction();
            Remove();
            return;
        }

        Player* player = target->ToPlayer();
        if (player && player->GetQuestStatus(QUEST_ZOMBIES_VS_ROCKET_BOOTS) != QUEST_STATUS_INCOMPLETE)
        {
            PreventDefaultAction();
            Remove();
            // Not from inside the aura tick: the player's own event queue, on its own thread
            player->m_Events.AddEventAtOffset([player]()
            {
                player->ExitVehicle();
            }, 500ms);
        }
    }

    void Register() override
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(spell_lost_isles_rocket_boots_damage_trigger::HandlePeriodic, EFFECT_0,
            SPELL_AURA_PERIODIC_TRIGGER_SPELL);
    }
};

// 72886 - Zombies vs. Super Booster Rocket Boots: Damage - Effect. Only the Goblin Zombies under the boots are hit,
// and each one it kills counts for the wearer.
class spell_lost_isles_rocket_boots_damage : public SpellScript
{
    void FilterTargets(std::list<WorldObject*>& targets)
    {
        targets.remove_if([](WorldObject* object)
        {
            Creature* creature = object->ToCreature();
            return !creature || creature->GetEntry() != NPC_GOBLIN_ZOMBIE || !creature->IsAlive();
        });
    }

    void HandleAfterHit()
    {
        Unit* target = GetHitUnit();
        if (!target || target->IsAlive())
            return;

        if (Player* player = GetCaster()->GetCharmerOrOwnerPlayerOrPlayerItself())
            CreditPlayer(GetCaster(), player, NPC_ZOMBIES_KILL_CREDIT);
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_lost_isles_rocket_boots_damage::FilterTargets, EFFECT_0,
            TARGET_UNIT_SRC_AREA_ENTRY);
        AfterHit += SpellHitFn(spell_lost_isles_rocket_boots_damage::HandleAfterHit);
    }
};

// 38802 - Super Booster Rocket Boots: gone once the wearer steps out
struct npc_lost_isles_super_booster_rocket_boots : public ScriptedAI
{
    npc_lost_isles_super_booster_rocket_boots(Creature* creature) : ScriptedAI(creature) { }

    void PassengerBoarded(Unit* /*passenger*/, int8 /*seatId*/, bool apply) override
    {
        if (!apply)
            me->DespawnOrUnsummon(1s);
    }
};

/*######
## Volcanoth! (24958)
######*/

enum Volcanoth
{
    QUEST_VOLCANOTH                     = 24958,
    NPC_VOLCANOTH_KILL_CREDIT           = 38868,

    SPELL_VOLCANIC_BREATH               = 73097,

    EVENT_VOLCANIC_BREATH               = 1
};

// 38855 - Volcanoth. The quest objective is the Volcanoth! Kill Credit, which the beast itself does not give: on its
// death every player nearby who is on the quest gets it.
struct npc_lost_isles_volcanoth : public ScriptedAI
{
    npc_lost_isles_volcanoth(Creature* creature) : ScriptedAI(creature) { }

    void Reset() override
    {
        _events.Reset();
    }

    void JustEngagedWith(Unit* /*who*/) override
    {
        _events.ScheduleEvent(EVENT_VOLCANIC_BREATH, 5s);
    }

    void JustDied(Unit* /*killer*/) override
    {
        std::list<Player*> players;
        me->GetPlayerListInGrid(players, 60.0f);
        for (Player* player : players)
            if (player->GetQuestStatus(QUEST_VOLCANOTH) == QUEST_STATUS_INCOMPLETE)
                CreditPlayer(me, player, NPC_VOLCANOTH_KILL_CREDIT);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        _events.Update(diff);

        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        if (_events.ExecuteEvent() == EVENT_VOLCANIC_BREATH)
        {
            DoCastVictim(SPELL_VOLCANIC_BREATH);
            _events.Repeat(12s);
        }
    }

private:
    EventMap _events;
};

/*######
## Morale Boost (25122)
######*/

enum MoraleBoost
{
    QUEST_MORALE_BOOST                  = 25122,
    NPC_ACE                             = 38441,
    NPC_IZZY                            = 38647,
    NPC_GOBBER                          = 38746,
    NPC_GOBLIN_SURVIVOR                 = 38409
};

// 73583 - Kaja'Cola Zero-One (quest item): each friend who drinks one counts once for the objective of their entry
class spell_lost_isles_kaja_cola_zero_one : public SpellScript
{
    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Player* player = GetCaster()->ToPlayer();
        Creature* target = GetHitCreature();
        if (!player || !target || !target->IsAlive())
            return;

        if (player->GetQuestStatus(QUEST_MORALE_BOOST) != QUEST_STATUS_INCOMPLETE)
            return;

        switch (target->GetEntry())
        {
            case NPC_ACE:
            case NPC_IZZY:
            case NPC_GOBBER:
                player->KilledMonsterCredit(target->GetEntry());
                break;
            case NPC_GOBLIN_SURVIVOR:
                player->KilledMonsterCredit(NPC_GOBLIN_SURVIVOR);
                // The survivor runs off, so the same one cannot be counted twice
                DespawnFrom(player, target, 3s);
                break;
            default:
                break;
        }
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_lost_isles_kaja_cola_zero_one::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

/*######
## Escape Velocity (25214)
######*/

enum EscapeVelocity
{
    QUEST_ESCAPE_VELOCITY               = 25214,
    NPC_CAPTURED_GOBLIN                 = 39456,

    SPELL_ESCAPE_VELOCITY_CAGE          = 73926,
    SPELL_ESCAPE_VELOCITY_ROCKETS       = 73948,

    POINT_ESCAPE_VELOCITY_UP            = 1
};

// 73947 - Escape Velocity: On Interact (spellclick on a Captured Goblin): the goblin rockets out of its cage
class spell_lost_isles_escape_velocity_interact : public SpellScript
{
    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Player* player = GetCaster()->ToPlayer();
        Creature* goblin = GetHitCreature();
        if (!player || !goblin || goblin->GetEntry() != NPC_CAPTURED_GOBLIN || !goblin->HasAura(SPELL_ESCAPE_VELOCITY_CAGE))
            return;

        if (player->GetQuestStatus(QUEST_ESCAPE_VELOCITY) != QUEST_STATUS_INCOMPLETE)
            return;

        player->KilledMonsterCredit(NPC_CAPTURED_GOBLIN);

        DoWithPair(player, goblin, [](WorldObject* /*player*/, WorldObject* target)
        {
            Creature* freed = target->ToCreature();
            freed->RemoveAurasDueToSpell(SPELL_ESCAPE_VELOCITY_CAGE);
            freed->CastSpell(freed, SPELL_ESCAPE_VELOCITY_ROCKETS, true);
            freed->SetDisableGravity(true);
            freed->GetMotionMaster()->MovePoint(POINT_ESCAPE_VELOCITY_UP, freed->GetPositionX(), freed->GetPositionY(),
                freed->GetPositionZ() + 40.0f, false);
            freed->DespawnOrUnsummon(4s);
        });
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_lost_isles_escape_velocity_interact::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

/*######
## Warchief's Emissary (25266)
######*/

enum WarchiefsEmissary
{
    SPELL_TELEPORT_AND_BIND_TO_ORGRIMMAR    = 74029
};

// 25266 - Warchief's Emissary: Thrall sends the player to Orgrimmar. The 7.3.5 data has no gossip for Thrall here,
// so the teleport (74029, which also binds the hearthstone and drops the phase 185 aura) follows the quest accept.
class quest_lost_isles_warchiefs_emissary : public QuestScript
{
public:
    quest_lost_isles_warchiefs_emissary() : QuestScript("quest_lost_isles_warchiefs_emissary") { }

    void OnQuestStatusChange(Player* player, Quest const* /*quest*/, QuestStatus /*oldStatus*/, QuestStatus newStatus) override
    {
        if (newStatus != QUEST_STATUS_INCOMPLETE || player->GetMapId() != 648)
            return;

        // The player's own event queue: leave Thrall's quest window closed before the teleport
        player->m_Events.AddEventAtOffset([player]()
        {
            if (player->GetMapId() == 648 && player->IsAlive())
                player->CastSpell(player, SPELL_TELEPORT_AND_BIND_TO_ORGRIMMAR, true);
        }, 3s);
    }
};

void AddSC_lost_isles_main()
{
    RegisterSpellScript(spell_lost_isles_remote_control_fireworks);
    RegisterCreatureAI(npc_lost_isles_wild_clucker);
    RegisterCreatureAI(npc_lost_isles_biggest_egg_visual);
    RegisterCreatureAI(npc_lost_isles_oomlot_warrior);
    RegisterSpellScript(spell_lost_isles_super_booster_rocket_boots);
    RegisterSpellScript(spell_lost_isles_rocket_boots_summon);
    RegisterSpellScript(spell_lost_isles_rocket_boots_damage_trigger);
    RegisterSpellScript(spell_lost_isles_rocket_boots_damage);
    RegisterCreatureAI(npc_lost_isles_super_booster_rocket_boots);
    RegisterCreatureAI(npc_lost_isles_volcanoth);
    RegisterSpellScript(spell_lost_isles_kaja_cola_zero_one);
    RegisterSpellScript(spell_lost_isles_escape_velocity_interact);
    new quest_lost_isles_warchiefs_emissary();
}
