-- Morning Breeze Villager (57419): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 57419 (4 of 14 sniffed spawns): 4x sitting.
DELETE FROM `creature_addon` WHERE `guid` IN (451436,451441,451448,451446);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(451436,0,0,0,1,0,0,1,0,0,0,0,0,0,''),
(451441,0,0,0,1,0,0,1,0,0,0,0,0,0,''),
(451448,0,0,0,1,0,0,1,0,0,0,0,0,0,''),
(451446,0,0,0,1,0,0,1,0,0,0,0,0,0,'');
