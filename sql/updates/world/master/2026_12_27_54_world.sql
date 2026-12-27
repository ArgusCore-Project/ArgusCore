-- Fe-Feng Wiseman (55601): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 55601 (3 of 43 sniffed spawns): 3x emote state 421.
DELETE FROM `creature_addon` WHERE `guid` IN (451506,451443,451510);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(451506,0,0,0,0,0,0,1,0,421,0,0,0,0,''),
(451443,0,0,0,0,0,0,1,0,421,0,0,0,0,''),
(451510,0,0,0,0,0,0,1,0,421,0,0,0,0,'');
