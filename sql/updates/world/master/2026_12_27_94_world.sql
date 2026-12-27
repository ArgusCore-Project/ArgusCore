-- Crimson Butterfly (65084), spawn 451376: wandered at random instead of walking its route.
-- Retail sniff: the creature walks a fixed loop at 2.50 yd/s; the same 33 stops were seen again in the same
-- order for the next 7 stops, so the loop is complete. The database spawn point lies on the route.
-- Only the stops (end points of the sniffed moves) are stored; pauses at single stops were not reconstructed.
DELETE FROM `waypoint_path` WHERE `PathId`=4513760;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(4513760,0,0,NULL,'Crimson Butterfly 65084 - route of spawn 451376');

DELETE FROM `waypoint_path_node` WHERE `PathId`=4513760;
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(4513760,0,753.94617,3567.888,140.79074,NULL,0),
(4513760,1,752.9514,3560.0972,141.42305,NULL,0),
(4513760,2,754.2847,3552.1667,141.20476,NULL,0),
(4513760,3,758.41144,3543.908,140.72475,NULL,0),
(4513760,4,764.36115,3533.5955,140.32234,NULL,0),
(4513760,5,768.13367,3527.2856,140.32825,NULL,0),
(4513760,6,773.5278,3519.4124,140.56578,NULL,0),
(4513760,7,768.13367,3527.2856,140.32825,NULL,0),
(4513760,8,764.36115,3533.5955,140.32234,NULL,0),
(4513760,9,758.41144,3543.908,140.72475,NULL,0),
(4513760,10,753.94617,3567.888,140.79074,NULL,0),
(4513760,11,752.59204,3576.132,141.37315,NULL,0),
(4513760,12,753.5018,3585.6858,140.75804,NULL,0),
(4513760,13,756.09375,3592.7942,140.62012,NULL,0),
(4513760,14,753.5018,3585.6858,140.75804,NULL,0),
(4513760,15,752.59204,3576.132,141.37315,NULL,0),
(4513760,16,753.94617,3567.888,140.79074,NULL,0),
(4513760,17,752.9514,3560.0972,141.42305,NULL,0),
(4513760,18,768.13367,3527.2856,140.32825,NULL,0),
(4513760,19,758.41144,3543.908,140.72475,NULL,0),
(4513760,20,754.2847,3552.1667,141.20476,NULL,0),
(4513760,21,752.9514,3560.0972,141.42305,NULL,0),
(4513760,22,753.94617,3567.888,140.79074,NULL,0),
(4513760,23,752.59204,3576.132,141.37315,NULL,0),
(4513760,24,753.5018,3585.6858,140.75804,NULL,0),
(4513760,25,773.5278,3519.4124,140.56578,NULL,0),
(4513760,26,768.13367,3527.2856,140.32825,NULL,0),
(4513760,27,764.36115,3533.5955,140.32234,NULL,0),
(4513760,28,758.41144,3543.908,140.72475,NULL,0),
(4513760,29,754.2847,3552.1667,141.20476,NULL,0),
(4513760,30,752.9514,3560.0972,141.42305,NULL,0),
(4513760,31,753.94617,3567.888,140.79074,NULL,0),
(4513760,32,752.59204,3576.132,141.37315,NULL,0);

UPDATE `creature` SET `MovementType`=2, `wander_distance`=0 WHERE `guid`=451376;
UPDATE `creature_addon` SET `PathId`=4513760 WHERE `guid`=451376;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`)
SELECT 451376,4513760,IFNULL(t.`mount`,0),IFNULL(t.`MountCreatureID`,0),IFNULL(t.`StandState`,0),IFNULL(t.`AnimTier`,0),IFNULL(t.`VisFlags`,0),IFNULL(t.`SheathState`,1),IFNULL(t.`PvPFlags`,0),IFNULL(t.`emote`,0),IFNULL(t.`aiAnimKit`,0),IFNULL(t.`movementAnimKit`,0),IFNULL(t.`meleeAnimKit`,0),IFNULL(t.`visibilityDistanceType`,0),IFNULL(t.`auras`,'')
FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=65084
WHERE NOT EXISTS (SELECT 1 FROM `creature_addon` WHERE `guid`=451376);
