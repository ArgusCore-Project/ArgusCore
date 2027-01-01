-- Sister Rathtalon (5830), the rare harpy of the Dry Hills in the Northern Barrens, had no spawn.
-- Position from a retail sniff (12.1.7.71586); the creature is in the 7.3.5 data. The
-- respawn time is not in the sniff: the value the other spawns of its kind carry is used.
DELETE FROM `creature` WHERE `guid` = 17100001;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(17100001, 5830, 1, 17, 383, '0', 0, 0, 0, -1, 0, 0, 635.03, -1311.77, 91.67, 0.45, 120, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0);
