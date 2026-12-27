-- Bai Hua (65053), spawn 451398: wandered at random instead of walking its route.
-- Retail sniff: the creature walks a fixed loop at 2.50 yd/s; the same 17 stops were seen again in the same
-- order for the next 5 stops, so the loop is complete. The database spawn point lies on the route.
-- Only the stops (end points of the sniffed moves) are stored; pauses at single stops were not reconstructed.
DELETE FROM `waypoint_path` WHERE `PathId`=4513980;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(4513980,0,0,NULL,'Bai Hua 65053 - route of spawn 451398');

DELETE FROM `waypoint_path_node` WHERE `PathId`=4513980;
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(4513980,0,747.408,3666.9844,154.12595,NULL,0),
(4513980,1,749.04517,3663.9446,154.12595,NULL,0),
(4513980,2,752.35767,3662.1223,154.12593,NULL,0),
(4513980,3,748.8958,3667.0034,154.12595,NULL,0),
(4513980,4,747.6441,3669.6355,154.12595,NULL,0),
(4513980,5,748.46875,3672.7942,154.12566,NULL,0),
(4513980,6,747.7535,3668.3723,154.12595,NULL,0),
(4513980,7,748.54517,3671.731,154.12595,NULL,0),
(4513980,8,747.408,3666.9844,154.12595,NULL,0),
(4513980,9,749.04517,3663.9446,154.12595,NULL,0),
(4513980,10,752.35767,3662.1223,154.12593,NULL,0),
(4513980,11,748.74304,3651.2588,154.12595,NULL,0),
(4513980,12,747.65454,3656.9688,154.12593,NULL,0),
(4513980,13,746.8368,3660.2205,154.12593,NULL,0),
(4513980,14,746.6441,3663.448,154.12592,NULL,0),
(4513980,15,747.7535,3668.3723,154.12595,NULL,0),
(4513980,16,748.54517,3671.731,154.12595,NULL,0);

UPDATE `creature` SET `MovementType`=2, `wander_distance`=0 WHERE `guid`=451398;
UPDATE `creature_addon` SET `PathId`=4513980 WHERE `guid`=451398;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`)
SELECT 451398,4513980,IFNULL(t.`mount`,0),IFNULL(t.`MountCreatureID`,0),IFNULL(t.`StandState`,0),IFNULL(t.`AnimTier`,0),IFNULL(t.`VisFlags`,0),IFNULL(t.`SheathState`,1),IFNULL(t.`PvPFlags`,0),IFNULL(t.`emote`,0),IFNULL(t.`aiAnimKit`,0),IFNULL(t.`movementAnimKit`,0),IFNULL(t.`meleeAnimKit`,0),IFNULL(t.`visibilityDistanceType`,0),IFNULL(t.`auras`,'')
FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=65053
WHERE NOT EXISTS (SELECT 1 FROM `creature_addon` WHERE `guid`=451398);
