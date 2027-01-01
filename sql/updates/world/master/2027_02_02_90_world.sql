-- Vrang Wildgore (3682), the weaponsmith and armorcrafter in the Northern Barrens, had no spawn.
-- Position from a retail sniff (12.1.7.71586); the creature is in the 7.3.5 data. The
-- respawn time is not in the sniff: the value the other spawns of its kind carry is used.
DELETE FROM `creature` WHERE `guid` = 17100009;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(17100009, 3682, 1, 17, 0, '0', 0, 0, 0, -1, 0, 1, 787.37, -1815.08, 91.75, 3.46, 120, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0);
