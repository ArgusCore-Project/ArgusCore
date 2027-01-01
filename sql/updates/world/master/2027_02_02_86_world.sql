-- Strix the Barbed (50727), the rare wasp of Thousand Needles, had no spawn.
-- Position from a retail sniff (12.1.7.71586); the creature is in the 7.3.5 data. The
-- respawn time is not in the sniff: the value the other spawns of its kind carry is used.
DELETE FROM `creature` WHERE `guid` = 17100005;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(17100005, 50727, 1, 400, 5028, '0', 0, 0, 0, -1, 0, 0, -6357.14, -4592.65, 82.40, 2.22, 120, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0);
