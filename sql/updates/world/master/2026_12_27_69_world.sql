-- Fe-Feng Leaper (57164): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 57164 (6 of 36 sniffed spawns): 6x sitting.
DELETE FROM `creature_addon` WHERE `guid` IN (450415,450470);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(450415,0,0,0,1,0,0,1,0,0,0,0,0,0,''),
(450470,0,0,0,1,0,0,1,0,0,0,0,0,0,'');
