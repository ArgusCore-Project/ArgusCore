-- Fe-Feng Firethief (55633, 57466): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 55633 (5 of 13 sniffed spawns): 5x emote state 421.
--   2 posed sniff spawn(s) of 55633 have no spawn within 5 yd in the database and are left out.
-- Retail sniff, 57466 (1 of 17 sniffed spawns): 1x emote state 421.
DELETE FROM `creature_addon` WHERE `guid` IN (451587,451554,451556);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(451587,0,0,0,0,0,0,1,0,421,0,0,0,0,''),
(451554,0,0,0,0,0,0,1,0,421,0,0,0,0,''),
(451556,0,0,0,0,0,0,1,0,421,0,0,0,0,'');

DELETE FROM `creature_addon` WHERE `guid` IN (451550);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(451550,0,0,0,0,0,0,1,0,421,0,0,0,0,'');
