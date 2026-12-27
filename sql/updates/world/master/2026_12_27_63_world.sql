-- Guardian of the Elders (56274): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 56274 (1 of 2 sniffed spawns): 1x sitting.
DELETE FROM `creature_addon` WHERE `guid` IN (451485);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(451485,0,0,0,1,0,0,1,0,0,0,0,0,0,'');
