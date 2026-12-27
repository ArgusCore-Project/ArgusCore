-- Huojin Monk (65545): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 65545 (2 of 3 sniffed spawns): 2x emote state 27.
DELETE FROM `creature_addon` WHERE `guid` IN (451459,451468);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(451459,0,0,0,0,0,0,1,0,27,0,0,0,0,''),
(451468,0,0,0,0,0,0,1,0,27,0,0,0,0,'');
