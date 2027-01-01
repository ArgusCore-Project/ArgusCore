-- Bael Modan: the four named dwarves of the dig had no spawn.
-- Positions from a retail sniff (12.1.7.71586); the creature data is in the 7.3.5 database.
DELETE FROM `creature` WHERE `guid` BETWEEN 17100316 AND 17100319;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(17100316, 5847, 1, 0, 0, '0', 0, 0, 0, -1, 0, 1, -4173.09, -2134.16, 84.69, 1.29, 300, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0), -- Heggin Stonewhisker
(17100317, 5848, 1, 0, 0, '0', 0, 0, 0, -1, 0, 1, -4047.15, -2160.37, 92.91, 4.76, 300, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0), -- Malgin Barleybrew
(17100318, 5849, 1, 0, 0, '0', 0, 0, 0, -1, 0, 1, -4163.38, -2194.61, 50.27, 0.47, 300, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0), -- Digger Flameforge
(17100319, 5851, 1, 0, 0, '0', 0, 0, 0, -1, 0, 1, -4219.00, -2337.61, 91.89, 1.87, 300, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0); -- Captain Gerogg Hammertoe

DELETE FROM `creature_addon` WHERE `guid` IN (17100317, 17100318, 17100319);
INSERT INTO `creature_addon` (`guid`, `StandState`, `SheathState`, `emote`) VALUES
(17100317, 0, 1, 69), -- Malgin Barleybrew
(17100318, 0, 1, 333), -- Digger Flameforge
(17100319, 1, 1, 0); -- Captain Gerogg Hammertoe
