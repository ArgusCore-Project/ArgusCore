-- Master Pet Tamers Steven Lisbane and Cassandra Kaboom had no spawn.
-- Positions from a retail sniff (12.1.7.71586); the creature data is in the 7.3.5 database.
DELETE FROM `creature` WHERE `guid` BETWEEN 17100308 AND 17100315;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(17100308, 63194, 0, 0, 0, '0', 0, 0, 0, -1, 0, 0, -12122.29, -142.40, 32.44, 5.53, 120, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0), -- Steven Lisbane
(17100309, 65677, 0, 0, 0, '0', 0, 0, 0, -1, 0, 0, -12123.60, -143.48, 32.27, 5.56, 120, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0), -- Nanners
(17100310, 66983, 0, 0, 0, '0', 0, 0, 0, -1, 0, 0, -12123.64, -141.01, 32.29, 5.74, 120, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0), -- Moonstalker
(17100311, 66982, 0, 0, 0, '0', 0, 0, 0, -1, 0, 0, -12121.32, -141.01, 32.57, 5.64, 120, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0), -- Emeralda
(17100312, 66422, 1, 0, 0, '0', 0, 0, 0, -1, 0, 0, -3706.72, -1578.64, 91.86, 4.04, 120, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0), -- Cassandra Kaboom
(17100313, 66427, 1, 0, 0, '0', 0, 0, 0, -1, 0, 0, -3711.66, -1572.73, 91.80, 3.77, 120, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0), -- Whirls
(17100314, 66428, 1, 0, 0, '0', 0, 0, 0, -1, 0, 0, -3700.09, -1577.43, 92.24, 1.99, 120, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0), -- Cluckatron
(17100315, 66429, 1, 0, 0, '0', 0, 0, 0, -1, 0, 0, -3702.69, -1572.07, 92.15, 2.68, 120, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0); -- Gizmo
