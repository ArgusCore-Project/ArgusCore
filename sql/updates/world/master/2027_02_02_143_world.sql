-- Northwatch Hold: Cannoneers Smythe and Whessan had no spawn.
-- Positions from a retail sniff (12.1.7.71586); the creature data is in the 7.3.5 database.
DELETE FROM `creature` WHERE `guid` BETWEEN 17100320 AND 17100321;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(17100320, 3454, 1, 0, 0, '0', 0, 0, 0, -1, 0, 1, -1993.40, -3730.63, 5.37, 3.05, 300, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0), -- Cannoneer Smythe
(17100321, 3455, 1, 0, 0, '0', 0, 0, 0, -1, 0, 1, -2015.92, -3739.34, 5.60, 5.62, 300, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0); -- Cannoneer Whessan
