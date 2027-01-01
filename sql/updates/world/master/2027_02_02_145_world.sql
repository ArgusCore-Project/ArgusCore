-- Dalaran: Sandra Bartan, Kerta the Bold and Jessa Weaver had no spawn.
-- Positions from a retail sniff (12.1.7.71586); the creature data is in the 7.3.5 database.
DELETE FROM `creature` WHERE `guid` BETWEEN 17100323 AND 17100325;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(17100323, 96808, 1220, 0, 0, '0', 0, 0, 0, -1, 0, 0, -800.76, 4488.55, 735.01, 2.18, 120, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0), -- Sandra Bartan
(17100324, 97007, 1220, 0, 0, '0', 0, 0, 0, -1, 0, 0, -931.34, 4423.15, 736.17, 0.86, 120, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0), -- Kerta the Bold
(17100325, 96788, 1220, 0, 0, '0', 0, 0, 0, -1, 0, 0, -846.33, 4423.80, 740.34, 5.45, 120, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0); -- Jessa Weaver

DELETE FROM `creature_addon` WHERE `guid` IN (17100323);
INSERT INTO `creature_addon` (`guid`, `StandState`, `SheathState`, `emote`) VALUES
(17100323, 0, 1, 69); -- Sandra Bartan
