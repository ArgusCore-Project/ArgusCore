-- Amberleaf Scamp (54130): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 54130 (5 of 82 sniffed spawns): 3x emote state 27, 2x emote state 386.
DELETE FROM `creature_addon` WHERE `guid` IN (450268,450245);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(450268,0,0,0,0,0,0,1,0,386,0,0,0,0,''),
(450245,0,0,0,0,0,0,1,0,386,0,0,0,0,'');
