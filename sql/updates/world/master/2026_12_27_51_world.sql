-- Jojo Ironbrow (55021, 55478, 55585): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 55021 (all 1 sniffed spawns): 1x emote state 461.
-- Retail sniff, 55478 (all 1 sniffed spawns): 1x emote state 461.
-- Retail sniff, 55585 (all 1 sniffed spawns): 1x emote state 461.
DELETE FROM `creature_template_addon` WHERE `entry`=55021;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(55021,0,0,0,0,0,1,1,0,461,0,0,0,0,'82343');

DELETE FROM `creature_template_addon` WHERE `entry`=55478;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(55478,0,0,0,0,0,0,1,0,461,0,0,0,0,'');

DELETE FROM `creature_template_addon` WHERE `entry`=55585;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(55585,0,0,0,0,0,0,1,0,461,0,0,0,0,'');
