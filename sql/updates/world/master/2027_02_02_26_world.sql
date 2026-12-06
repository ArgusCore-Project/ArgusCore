-- Kezan: "The Keys to the Hot Rod" (28607) is the spare set of keys, not a quest of the chain
--
-- Megs Dreadshredder (34874) hands the quest in with "You lost your Keys to the Hot Rod somewhere? No problem,
-- boss. I always like to keep a spare set handy just in case." (quest_offer_reward, build 45338). The keys
-- (item 46856) are first given when "Rolling with my Homies" (14071) is accepted, as that quest's start item.
-- The quest had no requirement at all, so Megs offered it to a goblin who had just been created, and the
-- hot rod could be driven before the story gets to it.
--
-- RECONSTRUCTED from the quest's own text, not sniffed: it is offered while the player has no keys (bags or
-- bank) and has at least accepted "Rolling with my Homies". AshamaneCore gates it on "Megs in Marketing" (28349)
-- being rewarded instead, which still hands out a second set of keys next to the first.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 19 AND `SourceGroup` = 0 AND `SourceEntry` = 28607;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(19, 0, 28607, 0, 0, 47, 0, 14071, 74, 0, '', 0, 0, 0, '', 'Quest The Keys to the Hot Rod (28607): Rolling with my Homies (14071) is in progress, complete or rewarded'),
(19, 0, 28607, 0, 0, 2, 0, 46856, 1, 1, '', 1, 0, 0, '', 'Quest The Keys to the Hot Rod (28607): the player has no Keys to the Hot Rod (46856), bank included');

-- "Life Savings" (14126): the keys are handed over
--
-- Spell 70318 "Life Savings: Hand Over the Keys" has the Keys to the Hot Rod as its reagent (SpellReagents), and
-- nothing on the server cast it: a goblin arrived on the Lost Isles still holding the keys of a car that is at
-- the bottom of the sea. From here on Sassy drives (she summons the hot rod of the ride to the docks, row 17).
--
-- RECONSTRUCTED: that the keys go when the quest is taken is this spell's name and reagent read together with
-- Sassy's script, not a sniff. No reference core casts the spell at all.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 34668 AND `source_type` = 0 AND `id` = 18;
-- Cast flags: triggered (2) with only "ignore mounted or on vehicle" (0x2000), so it also works from the seat of the
-- hot rod and still takes the reagent (the full triggered mask would ignore reagents and leave the keys).
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_chance`, `event_param1`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `target_type`, `comment`) VALUES
(34668, 0, 18, 0, 19, 100, 14126, 85, 70318, 2, 8192, 7, 'Sassy Hardwrench - On Quest ''Life Savings'' Taken - Invoker Cast ''Life Savings: Hand Over the Keys'' On Self');

-- "Necessary Roughness" (24502): the shredder also comes when the quest is taken from the seat of the Hot Rod
--
-- Coach Crosscheck makes the player cast 70015 "Necessary Roughness: Summon Bilgewater Buccaneer" when the quest is
-- taken. As an ordinary cast it is refused while the player sits in a vehicle (SpellInfo::CheckVehicle), and a goblin
-- at this point of the story drives everywhere: no shredder, no sharks, and nothing to do about it short of dropping
-- the quest. The client casts a quest's accept spell without such checks, so the cast is now a triggered one.
UPDATE `smart_scripts` SET `action_param2` = 2 WHERE `entryorguid` = 37106 AND `source_type` = 0 AND `id` = 4 AND `action_type` = 134 AND `action_param1` = 70015;

-- "The New You" (14109, 14110): the three shopkeepers have the same weakness. Their gossip option makes the player
-- cast the spell that sells the outfit piece (66780, 66781, 66782); from the seat of the Hot Rod nothing happened.
-- Only the vehicle check is lifted (0x2000): whatever else these spells ask of the player still counts.
UPDATE `smart_scripts` SET `action_param2` = 2, `action_param3` = 8192 WHERE `source_type` = 0 AND `id` = 0 AND `action_type` = 134
    AND ((`entryorguid` = 35126 AND `action_param1` = 66780) OR (`entryorguid` = 35128 AND `action_param1` = 66781) OR (`entryorguid` = 35130 AND `action_param1` = 66782));

-- "Necessary Roughness" (24502): the parked shredder can be seen, and clicked
--
-- The parked Bilgewater Buccaneer (48526) next to Coach Crosscheck wears 90366 "Necessary Roughness: Spawned
-- Bilgewater Buccaneer Invisibility" (invisibility type 12, creature_template_addon). Nothing on the server gave a
-- player 90161 "Generic Quest Invisibility Detection 4" (detects type 12), so nobody ever saw it. Its template has
-- the client's vehicle cursor (IconName 'vehichleCursor', sniffed) but no spell click: it is how a player gets into
-- a shredder (again), and there was no way back into one after leaving it or logging out.
--
-- 1) The detection while the quest is in progress, anywhere on Kezan.
-- 2) Clicking the parked shredder casts the summon 70015, which puts the player's own shredder (37179) where the
--    parked one stands and seats the player, while the quest is in progress.
-- RECONSTRUCTED: neither the spell_area row nor the spell click is sniffed. AshamaneCore gives the detection from its
-- script when the player leaves the shredder and has no click.
DELETE FROM `spell_area` WHERE `spell` = 90161 AND `area` = 4737;
INSERT INTO `spell_area` (`spell`, `area`, `quest_start`, `quest_end`, `aura_spell`, `racemask`, `gender`, `flags`, `quest_start_status`, `quest_end_status`) VALUES
(90161, 4737, 24502, 0, 0, 0, 2, 3, 8, 11);

UPDATE `creature_template` SET `npcflag` = `npcflag` | 16777216 WHERE `entry` = 48526;

DELETE FROM `npc_spellclick_spells` WHERE `npc_entry` = 48526;
INSERT INTO `npc_spellclick_spells` (`npc_entry`, `spell_id`, `cast_flags`, `user_type`) VALUES
(48526, 70015, 3, 0);

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 18 AND `SourceGroup` = 48526 AND `SourceEntry` = 70015;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(18, 48526, 70015, 0, 0, 47, 0, 24502, 8, 0, '', 0, 0, 0, '', 'Spell click Bilgewater Buccaneer (48526): Necessary Roughness (24502) is in progress');

-- Kezan: "The New You" and "Life of the Party" have a line for each partner, and the two lines were crossed
--
--   Candy Cane (35053):  Off to the Bank 26712 -> The New You 14109 -> Life of the Party 14113
--   Chip Endale (35054): Off to the Bank 26711 -> The New You 14110 -> Life of the Party 14153
-- (who starts and ends which quest: creature_queststarter / creature_questender, unchanged)
--
-- 1) NextQuestID pointed from each "The New You" to the OTHER line's "Life of the Party". A quest named as
--    somebody's next quest can only be taken once one of those is rewarded (SatisfyQuestDependentPreviousQuests),
--    so 14113 waited for 14110 and 14153 for 14109: nobody could take "Life of the Party".
-- 2) "Pirate Party Crashers" (14115) asked for 14153 alone, so whoever came from 14113 was stuck. Both lines name it
--    as their next quest, which already is the "one of the two" rule.
UPDATE `quest_template_addon` SET `PrevQuestID` = 26712, `NextQuestID` = 14113 WHERE `ID` = 14109;
UPDATE `quest_template_addon` SET `NextQuestID` = 14153 WHERE `ID` = 14110;
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 14115;

-- Kezan phases 378 (chapter 1) and 379 (the party)
--
-- Chapter 1 ended when "The New You" 14109 was rewarded, and the party phase 379 began only for whoever had 14109:
--   - a goblin on Chip's line (14110) stayed in chapter 1 for good and never saw a Kezan Partygoer (35175, phase 379
--     only), the objective of "Life of the Party";
--   - a goblin on Candy's line lost chapter 1 the moment "The New You" was handed in. Sassy Hardwrench, who takes
--     "Life of the Party", stands in 378 and 380 but not in 379, so it could not be handed in.
-- The spawns say how it is meant: the party is added on top of chapter 1, and chapter 1 ends when "Life of the
-- Party" is rewarded, which is exactly when phase 380 begins (Sassy's next spawn, same spot).
-- RECONSTRUCTED from where the spawns are (sniffed, TrinityCore master has the same) and what the chain needs; the
-- conditions themselves are not sniffed. TrinityCore master has the rules replaced here.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 26 AND `SourceGroup` IN (378, 379) AND `SourceEntry` = 4737;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(26, 378, 4737, 0, 0, 8, 0, 14113, 0, 0, '', 1, 0, 0, '', 'Apply Phase 378 if Life of the Party (14113, Candy''s line) is not rewarded'),
(26, 378, 4737, 0, 0, 8, 0, 14153, 0, 0, '', 1, 0, 0, '', 'Apply Phase 378 if Life of the Party (14153, Chip''s line) is not rewarded'),
(26, 379, 4737, 0, 0, 8, 0, 14109, 0, 0, '', 0, 0, 0, '', 'Apply Phase 379 if The New You (14109, Candy''s line) is rewarded'),
(26, 379, 4737, 0, 0, 8, 0, 14113, 0, 0, '', 1, 0, 0, '', 'Apply Phase 379 if Life of the Party (14113) is not rewarded'),
(26, 379, 4737, 0, 1, 8, 0, 14110, 0, 0, '', 0, 0, 0, '', 'Apply Phase 379 if The New You (14110, Chip''s line) is rewarded'),
(26, 379, 4737, 0, 1, 8, 0, 14153, 0, 0, '', 1, 0, 0, '', 'Apply Phase 379 if Life of the Party (14153) is not rewarded');

-- Kezan chapter 6 (phase 383): Megs Dreadshredder is missing
--
-- "Robbing Hoods" (14121) is taken from and handed in to Megs while the player is in phase 383 (after "A Bazillion
-- Macaroons?!", until the four heist quests are done). She stands at the same spot in 382 (spawn 252777) and in 384
-- (253293), and nowhere in 383: the quest could be neither taken nor handed in, and chapter 7 needs it.
-- RECONSTRUCTED: a copy of her chapter 5 spawn for chapter 6, not a sniffed spawn (VerifiedBuild -1).
-- TrinityCore master has the same gap.
DELETE FROM `creature` WHERE `guid` = 1520010;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`)
SELECT 1520010, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, 383, 0, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, -1
FROM `creature` WHERE `guid` = 252777 AND `id` = 34874;

DELETE FROM `creature_addon` WHERE `guid` = 1520010;
INSERT INTO `creature_addon` (`guid`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`)
SELECT 1520010, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`
FROM `creature_addon` WHERE `guid` = 252777;

-- "Fourth and Goal" (24503, 28414): a kick aimed at the goal lands on the Fourth And Goal Target and scores
-- (reconstructed, spell_kezan_kick_footbomb_launch in kezan.cpp says why)
DELETE FROM `spell_script_names` WHERE (`spell_id` = 70051 AND `ScriptName` = 'spell_kezan_kick_footbomb_launch')
    OR (`spell_id` = 70052 AND `ScriptName` = 'spell_kezan_kick_footbomb');
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(70051, 'spell_kezan_kick_footbomb_launch'),
(70052, 'spell_kezan_kick_footbomb');

-- "Fourth and Goal": the Fourth And Goal Target (37203) is the invisible stalker model (31295) carrying the red
-- "Cat's Mark" of 70086. Its second display, 31296, is the placeholder model and was picked half of the time, which
-- hid the mark. TDB (sniffed, build 69497) gives 31296 probability 0.
UPDATE `creature_template_model` SET `Probability` = 0 WHERE `CreatureID` = 37203 AND `CreatureDisplayID` = 31296;

-- "Fourth and Goal": Deathwing (48572) takes the phase of the player who summoned him (npc_kezan_fourth_and_goal_deathwing)
UPDATE `creature_template` SET `ScriptName` = 'npc_kezan_fourth_and_goal_deathwing' WHERE `entry` = 48572;

-- "Fourth and Goal": Summon Deathwing (66322) appears at the ELM General Purpose Bunny (37490) above the pitch. TDB has that
-- bunny only in chapters 4 and 5 (phases 381, 382), so in chapter 1 (378), where the quest is done, the spell fell back to
-- the player's own position. Reconstructed: the same sniffed bunny (spawn 252760) also in phase 378.
DELETE FROM `creature` WHERE `guid` = 1520011;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`)
SELECT 1520011, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, 378, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, -1
FROM `creature` WHERE `guid` = 252760;

-- "Fourth and Goal": the Fourth And Goal Target carries invisibility type 15 (70086, "Cat's Mark Aura & Invis"), and nothing
-- let the player see it, so the red mark the kick aims at never showed. Reconstructed: Kezan sees its other hidden helpers
-- through the Generic Quest Invisibility Detection spells (2: type 8, 3: type 9, 4: type 12); number 7 (94568) is the one
-- for type 15, given while the quest is in progress. The spell actually used on retail is not known (no sniff).
DELETE FROM `spell_area` WHERE `spell` = 94568 AND `area` = 4737;
INSERT INTO `spell_area` (`spell`, `area`, `quest_start`, `quest_end`, `aura_spell`, `racemask`, `gender`, `flags`, `quest_start_status`, `quest_end_status`) VALUES
(94568, 4737, 24503, 0, 0, 0, 2, 3, 8, 11),
(94568, 4737, 28414, 0, 0, 0, 2, 3, 8, 11);
