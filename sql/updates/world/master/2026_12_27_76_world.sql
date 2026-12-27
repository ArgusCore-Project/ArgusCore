-- Alliance Priest (60877, 60895): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 60877 (1 of 2 sniffed spawns): 1x emote state 425.
-- Retail sniff, 60895 (1 of 10 sniffed spawns): 1x sitting.
DELETE FROM `creature_addon` WHERE `guid` IN (452155);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(452155,0,0,0,0,0,0,1,0,425,0,0,0,0,'');

DELETE FROM `creature_addon` WHERE `guid` IN (451725);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(451725,0,0,0,1,0,0,1,0,0,0,0,0,0,'');
