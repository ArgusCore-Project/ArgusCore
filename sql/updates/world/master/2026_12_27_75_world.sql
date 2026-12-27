-- Deepscale Fleshripper (60858): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 60858 (1 of 24 sniffed spawns): 1x emote state 27.
DELETE FROM `creature_addon` WHERE `guid` IN (452233);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(452233,0,0,0,0,0,0,1,0,27,0,0,0,0,'');
