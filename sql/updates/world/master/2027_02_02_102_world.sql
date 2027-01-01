-- Stratholme: the Argent Crusade camp inside the entrance had no spawns, so the
-- dungeon's five quests (27227, 27228, 27230, 27352, 27359) could be neither
-- taken nor handed in. Positions from a retail sniff (12.1.7.71586); the
-- creatures, their quests and their weapons are in the 7.3.5 data.
DELETE FROM `creature` WHERE `guid` BETWEEN 17100010 AND 17100015;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(17100010, 45325, 329, 2017, 5917, '1', 0, 0, 0, -1, 0, 0, 3611.81, -3651.33, 138.59, 0.42, 7200, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0), -- Pack Mule
(17100011, 45328, 329, 2017, 5917, '1', 0, 0, 0, -1, 0, 1, 3617.90, -3641.98, 138.59, 4.26, 7200, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0), -- Packmaster Stonebruiser
(17100012, 45329, 329, 2017, 5917, '1', 0, 0, 0, -1, 0, 1, 3682.18, -3646.28, 140.72, 2.13, 7200, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0), -- Crusade Commander Eligor Dawnbringer
(17100013, 45330, 329, 2017, 5917, '1', 0, 0, 0, -1, 0, 1, 3682.76, -3636.88, 140.03, 3.12, 7200, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0), -- Archmage Angela Dosantos
(17100014, 45331, 329, 2017, 5917, '1', 0, 0, 0, -1, 0, 1, 3679.29, -3652.46, 140.72, 3.77, 7200, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0), -- Master Craftsman Wilhelm
(17100015, 45206, 329, 2017, 5917, '1', 0, 0, 0, -1, 0, 1, 3686.32, -3645.20, 140.72, 2.67, 7200, 0, 0, 100, 0, NULL, NULL, NULL, NULL, '', NULL, 0); -- Crusade Commander Korfax
