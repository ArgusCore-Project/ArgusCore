-- Vision of Dafeng (65560), spawn 451588: hung still in the air instead of fleeing in circles.
-- Retail sniff 16:15:17: the creature is created with a cyclic, smooth flying spline of 14 points that takes 14755 ms per
-- lap (movement flag DisableGravity, anim tier 3). The points below are that spline. Velocity 8.29 yd/s is the straight
-- point-to-point length (122.2 yd) over the lap time; the curved path is slightly longer, so a lap runs a little slow.
-- The spawn sat 2.9 yd beside the loop and is moved onto its nearest point; the path starts at the point after it.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=65560 AND `ScriptName`='';
UPDATE `creature` SET `position_x`=1177.8091, `position_y`=4099.19, `position_z`=202.07693, `MovementType`=2, `wander_distance`=0 WHERE `guid`=451588;

DELETE FROM `waypoint_path` WHERE `PathId`=4515880;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(4515880,1,2,8.29,'Vision of Dafeng 65560 - flight loop of spawn 451588');

DELETE FROM `waypoint_path_node` WHERE `PathId`=4515880;
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(4515880,0,1169.8108,4098.712,199.54086,NULL,0),
(4515880,1,1163.3229,4094.89,196.72382,NULL,0),
(4515880,2,1160.1892,4088.8994,196.87166,NULL,0),
(4515880,3,1156.356,4080.8264,199.6824,NULL,0),
(4515880,4,1157.7952,4074.9973,201.54515,NULL,0),
(4515880,5,1162.868,4072.4836,203.95294,NULL,0),
(4515880,6,1170.4548,4076.5798,206.33028,NULL,0),
(4515880,7,1173.4427,4088.29,209.17313,NULL,0),
(4515880,8,1171.3334,4097.327,209.17313,NULL,0),
(4515880,9,1170.7291,4107.0884,208.21999,NULL,0),
(4515880,10,1177.1406,4113.896,207.11787,NULL,0),
(4515880,11,1185.2084,4111.5425,205.33736,NULL,0),
(4515880,12,1186.8177,4103.221,202.72453,NULL,0),
(4515880,13,1177.8091,4099.19,202.07693,NULL,0);

UPDATE `creature_addon` SET `PathId`=4515880, `AnimTier`=3 WHERE `guid`=451588;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`)
SELECT 451588,4515880,IFNULL(t.`mount`,0),IFNULL(t.`MountCreatureID`,0),IFNULL(t.`StandState`,0),3,IFNULL(t.`VisFlags`,0),IFNULL(t.`SheathState`,1),IFNULL(t.`PvPFlags`,0),IFNULL(t.`emote`,0),IFNULL(t.`aiAnimKit`,0),IFNULL(t.`movementAnimKit`,0),IFNULL(t.`meleeAnimKit`,0),IFNULL(t.`visibilityDistanceType`,0),IFNULL(t.`auras`,'')
FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=65560
WHERE NOT EXISTS (SELECT 1 FROM `creature_addon` WHERE `guid`=451588);

DELETE FROM `smart_scripts` WHERE `entryorguid`=65560 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(65560,0,0,0,11,0,100,0,0,0,0,0,0,60,1,0,0,1,0,0,0,'Vision of Dafeng - On Respawn - Set Disable Gravity On'),
(65560,0,1,0,25,0,100,0,0,0,0,0,0,60,1,0,0,1,0,0,0,'Vision of Dafeng - On Reset - Set Disable Gravity On');
