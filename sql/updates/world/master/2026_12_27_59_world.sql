-- Darkened Horror (56007): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 56007 (5 of 31 sniffed spawns): 5x emote state 27.
DELETE FROM `creature_addon` WHERE `guid` IN (451986,451992,451991,451997,451948);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(451986,0,0,0,0,0,0,1,0,27,0,0,0,0,''),
(451992,0,0,0,0,0,0,1,0,27,0,0,0,0,''),
(451991,0,0,0,0,0,0,1,0,27,0,0,0,0,''),
(451997,0,0,0,0,0,0,1,0,27,0,0,0,0,''),
(451948,0,0,0,0,0,0,1,0,27,0,0,0,0,'');
