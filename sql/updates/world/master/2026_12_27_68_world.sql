-- Legacy of Liu Lang (56479): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 56479 (4 of 5 sniffed spawns): 1x emote state 420, 1x emote state 498, 1x emote state 419, 1x emote state 500.
--   3 posed sniff spawn(s) of 56479 have no spawn within 5 yd in the database and are left out.
DELETE FROM `creature_addon` WHERE `guid` IN (450021);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(450021,0,0,0,0,0,0,1,0,420,0,0,0,5,'');
