-- Terrapis (51014), the rare turtle of Elwynn Forest, had no spawn.
-- Position from a retail sniff (12.1.7.71586); the creature is in the 7.3.5 data. The
-- respawn time is not in the sniff: the value the other spawns of its kind carry is used.
DELETE FROM `creature` WHERE `guid` = 17100008;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(17100008, 51014, 0, 12, 0, '0', 0, 0, 0, -1, 0, 0, -9914.26, -901.49, 22.61, 4.48, 120, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0);
