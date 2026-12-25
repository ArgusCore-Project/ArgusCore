-- Ancient Island Turtle (36732): retail has two on the crash beach in phase 170 and both walk a fixed route without stopping.
-- The two added earlier from a partial sniff were the same turtles seen mid-walk, so they go; the two original spawns walk
-- the retail routes (the route past the beach end, between the sniffed legs, is joined straight).
DELETE FROM `creature` WHERE `guid` IN (44000323, 44000324);
DELETE FROM `creature_addon` WHERE `guid` IN (44000323, 44000324);
UPDATE `creature` SET `position_x`=680.1667,`position_y`=3129.1077,`position_z`=2.9337,`MovementType`=2,`wander_distance`=0 WHERE `guid`=389449;
INSERT INTO `creature_addon` (`guid`,`PathId`) VALUES (389449,3894490) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
UPDATE `creature` SET `position_x`=529.4132,`position_y`=3125.3152,`position_z`=0.4295,`MovementType`=2,`wander_distance`=0 WHERE `guid`=389411;
INSERT INTO `creature_addon` (`guid`,`PathId`) VALUES (389411,3894110) ON DUPLICATE KEY UPDATE `PathId`=VALUES(`PathId`);
DELETE FROM `waypoint_path` WHERE `PathId` IN (3894490,3894110);
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(3894490,0,0,NULL,'Ancient Island Turtle - beach walk'),
(3894110,0,0,NULL,'Ancient Island Turtle - beach walk');
DELETE FROM `waypoint_path_node` WHERE `PathId` IN (3894490,3894110);
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(3894490,0,680.1667,3129.1077,2.9337,NULL,0),
(3894490,1,658.3472,3134.9055,1.9666,NULL,0),
(3894490,2,669.8055,3156.3333,2.1332,NULL,0),
(3894490,3,670.9323,3187.4758,1.5882,NULL,0),
(3894490,4,694.2046,3214.9326,2.5921,NULL,0),
(3894490,5,693.6441,3180.4895,4.6019,NULL,0),
(3894490,6,712.3773,3177.9893,4.9094,NULL,0),
(3894490,7,707.7691,3143.8940,4.7033,NULL,0),
(3894110,0,529.4132,3125.3152,0.4295,NULL,0),
(3894110,1,538.4271,3117.2473,0.2502,NULL,0),
(3894110,2,531.1007,3104.8410,1.5052,NULL,0),
(3894110,3,497.7734,3091.3057,1.4531,NULL,0),
(3894110,4,459.7483,3069.7864,2.8268,NULL,0),
(3894110,5,440.3976,3042.4463,2.1593,NULL,0),
(3894110,6,425.0799,3006.4280,2.3508,NULL,0),
(3894110,7,411.1285,3010.5894,1.3620,NULL,0),
(3894110,8,410.6632,3042.7847,0.9695,NULL,0),
(3894110,9,424.3854,3071.5400,0.8030,NULL,0),
(3894110,10,470.4034,3095.5288,1.0931,NULL,0),
(3894110,11,503.8299,3118.6260,0.4405,NULL,0);
