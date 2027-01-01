-- Mor'shan Rampart: Kadrak and his wolf Brutusk had no spawn, so 16 quests lacked their giver or receiver.
-- Positions from a retail sniff (12.1.7.71586); the creature data is in the 7.3.5 database.
DELETE FROM `creature` WHERE `guid` BETWEEN 17100306 AND 17100307;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(17100306, 8582, 1, 0, 0, '0', 0, 0, 0, -1, 0, 1, 1235.02, -2247.10, 91.81, 5.49, 300, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0), -- Kadrak
(17100307, 33374, 1, 0, 0, '0', 0, 0, 0, -1, 0, 0, 1195.28, -2258.38, 91.76, 0.31, 300, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0); -- Brutusk
