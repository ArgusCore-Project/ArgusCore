-- Aysa Cloudsinger (55595, 56416, 56417): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 55595 (1 of 3 sniffed spawns): 1x kneeling.
-- Retail sniff, 56416 (2 of 2 sniffed spawns): 1x emote state 27, 1x emote state 510.
--   1 posed sniff spawn(s) of 56416 have no spawn within 5 yd in the database and are left out.
-- Retail sniff, 56417 (all 1 sniffed spawns): 1x emote state 27.
DELETE FROM `creature_addon` WHERE `guid` IN (451621);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(451621,0,0,0,8,0,0,1,0,0,0,0,0,0,'');

DELETE FROM `creature_addon` WHERE `guid` IN (452128);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(452128,0,0,0,0,0,0,1,0,27,0,0,0,0,'');

DELETE FROM `creature_template_addon` WHERE `entry`=56417;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(56417,0,0,0,0,0,0,1,0,27,0,0,0,0,'');
