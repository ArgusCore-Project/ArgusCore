-- Darkened Terror (56008): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 56008 (2 of 9 sniffed spawns): 2x emote state 27.
DELETE FROM `creature_addon` WHERE `guid` IN (452054,452002);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(452054,0,0,0,0,0,0,1,0,27,0,0,0,0,''),
(452002,0,0,0,0,0,0,1,0,27,0,0,0,0,'');
