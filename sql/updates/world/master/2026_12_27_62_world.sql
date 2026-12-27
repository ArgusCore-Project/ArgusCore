-- Dai-Lo Farmer (56241, 65473): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 56241 (12 of 22 sniffed spawns): 12x emote state 425.
--   5 posed sniff spawn(s) of 56241 have no spawn within 5 yd in the database and are left out.
-- Retail sniff, 65473 (8 of 23 sniffed spawns): 7x emote state 425, 1x sitting.
--   2 posed sniff spawn(s) of 65473 have no spawn within 5 yd in the database and are left out.
DELETE FROM `creature_addon` WHERE `guid` IN (451128,451149,451223,451216,451229,451233,451309);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(451128,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(451149,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(451223,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(451216,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(451229,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(451233,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(451309,0,0,0,0,0,0,1,0,425,0,0,0,0,'');

DELETE FROM `creature_addon` WHERE `guid` IN (451133,451236,451255,451251,451281,451289);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(451133,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(451236,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(451255,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(451251,0,0,0,1,0,0,1,0,0,0,0,0,0,''),
(451281,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(451289,0,0,0,0,0,0,1,0,425,0,0,0,0,'');
