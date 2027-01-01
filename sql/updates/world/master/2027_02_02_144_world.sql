-- Southern Barrens: the Mangled Body that starts a quest had no spawn.
-- Positions from a retail sniff (12.1.7.71586); the creature data is in the 7.3.5 database.
DELETE FROM `creature` WHERE `guid` BETWEEN 17100322 AND 17100322;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(17100322, 38878, 1, 0, 0, '0', 0, 0, 0, -1, 0, 1, -1874.34, -3227.52, 82.83, 2.72, 300, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0); -- Mangled Body
