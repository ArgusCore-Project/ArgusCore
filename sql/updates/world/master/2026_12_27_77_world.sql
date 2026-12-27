-- Injured Sailor (60897): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 60897 (11 of 18 sniffed spawns): 11x sleeping.
--   2 posed sniff spawn(s) of 60897 have no spawn within 5 yd in the database and are left out.
DELETE FROM `creature_addon` WHERE `guid` IN (451724,451735,451736,451745,451726,452338,452341,451730,451732);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(451724,0,0,0,3,0,0,1,0,0,0,0,0,0,''),
(451735,0,0,0,3,0,0,1,0,0,0,0,0,0,''),
(451736,0,0,0,3,0,0,1,0,0,0,0,0,0,''),
(451745,0,0,0,3,0,0,1,0,0,0,0,0,0,''),
(451726,0,0,0,3,0,0,1,0,0,0,0,0,0,''),
(452338,0,0,0,3,0,0,1,0,0,0,0,0,0,''),
(452341,0,0,0,3,0,0,1,0,0,0,0,0,0,''),
(451730,0,0,0,3,0,0,1,0,0,0,0,0,0,''),
(451732,0,0,0,3,0,0,1,0,0,0,0,0,0,'');
