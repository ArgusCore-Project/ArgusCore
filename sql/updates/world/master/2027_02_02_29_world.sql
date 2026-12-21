-- Kezan, Fourth and Goal (24503): Deathwing's flyover as on a retail sniff of the quest (12.1.7.71586, 2026-12-21).
-- 66322 Summon Deathwing now sets his start point in its script (spell_kezan_summon_deathwing): retail creates him at
-- -8178.59 1482.14 84.0, east of the pitch, not at the ELM bunny its condition picks.
DELETE FROM `spell_script_names` WHERE `spell_id` = 66322 AND `ScriptName` = 'spell_kezan_summon_deathwing';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(66322, 'spell_kezan_summon_deathwing');

-- 66858 Fourth and Goal: Deathwing's Attack (TARGET_UNIT_NEARBY_ENTRY, range anywhere) hits 42196 ELM General Purpose
-- Bunny Infinite (scale x2.5) in the western sky. The bunny is spawned there on retail (sniffed position, phase 378) and
-- had no spawn here, so the attack had no target.
DELETE FROM `creature` WHERE `guid` = 44000012;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`,
    `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`,
    `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(44000012, 42196, 648, 4737, 4765, '0', 0, 378, 0, -1, 0, 0, -8821.41, 1482.6, 469.6743, 0, 120, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 71586);

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` = 66858;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`,
    `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(13, 1, 66858, 0, 0, 31, 0, 3, 42196, 0, 0, 0, 0, '', 'Fourth and Goal: Deathwing''s Attack - at ELM General Purpose Bunny Infinite (scale x2.5)');
