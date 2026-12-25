-- Sturdy Treasure Chest (207484) on the Lost Isles: the chest spots of a user-supplied list of the zone that the DB lacked are
-- added, one chest up at a time per quest stage (retail shows one), rotating between the spots. Spots are map coordinates of
-- the list; the height is the terrain height of the map file, the stage that of the nearest herb, ore or chest spawn (our choice).
DELETE FROM `pool_members` WHERE `type`=1 AND `poolSpawnId` BETWEEN 44000133 AND 44000136;
DELETE FROM `pool_template` WHERE `entry` BETWEEN 44000133 AND 44000136;
DELETE FROM `gameobject` WHERE `guid` BETWEEN 44001479 AND 44001485;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(44001479,207484,648,4720,0,'0',0,170,0,-1,716.76,3200.51,6.07,0,0,0,0,1,120,255,1,'',NULL,0),
(44001480,207484,648,4720,0,'0',0,170,0,-1,810.08,3069.59,14.85,0,0,0,0,1,120,255,1,'',NULL,0),
(44001481,207484,648,4720,0,'0',0,184,0,-1,2050.37,2473.66,2.31,0,0,0,0,1,120,255,1,'',NULL,0),
(44001482,207484,648,4720,0,'0',0,184,0,-1,2276.16,1940.94,33.95,0,0,0,0,1,120,255,1,'',NULL,0),
(44001483,207484,648,4720,0,'0',0,182,0,-1,1427.22,1755.84,288.93,0,0,0,0,1,120,255,1,'',NULL,0),
(44001484,207484,648,4720,0,'0',0,181,0,-1,767.94,1588.80,136.54,0,0,0,0,1,120,255,1,'',NULL,0),
(44001485,207484,648,4720,0,'0',0,181,0,-1,707.73,1539.14,123.48,0,0,0,0,1,120,255,1,'',NULL,0);
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES
(44000133,1,'Lost Isles - Sturdy Treasure Chest (phase 170)'),
(44000134,1,'Lost Isles - Sturdy Treasure Chest (phase 181)'),
(44000135,1,'Lost Isles - Sturdy Treasure Chest (phase 182)'),
(44000136,1,'Lost Isles - Sturdy Treasure Chest (phase 184)');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES
(1,223166,44000133,0,'Lost Isles - Sturdy Treasure Chest'),
(1,44001479,44000133,0,'Lost Isles - Sturdy Treasure Chest'),
(1,44001480,44000133,0,'Lost Isles - Sturdy Treasure Chest'),
(1,238964,44000134,0,'Lost Isles - Sturdy Treasure Chest'),
(1,44001484,44000134,0,'Lost Isles - Sturdy Treasure Chest'),
(1,44001485,44000134,0,'Lost Isles - Sturdy Treasure Chest'),
(1,44001483,44000135,0,'Lost Isles - Sturdy Treasure Chest'),
(1,239254,44000136,0,'Lost Isles - Sturdy Treasure Chest'),
(1,44001481,44000136,0,'Lost Isles - Sturdy Treasure Chest'),
(1,44001482,44000136,0,'Lost Isles - Sturdy Treasure Chest');
