-- Horde Druid (60770, 60896): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 60770 (4 of 6 sniffed spawns): 4x emote state 425.
-- Retail sniff, 60896 (2 of 12 sniffed spawns): 2x kneeling.
--   1 posed sniff spawn(s) of 60896 have no spawn within 5 yd in the database and are left out.
DELETE FROM `creature_addon` WHERE `guid` IN (452179,452160,452186,452232);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(452179,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(452160,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(452186,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(452232,0,0,0,0,0,0,1,0,425,0,0,0,0,'');

DELETE FROM `creature_addon` WHERE `guid` IN (451979);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(451979,0,0,0,8,0,0,1,0,0,0,0,0,0,'');
