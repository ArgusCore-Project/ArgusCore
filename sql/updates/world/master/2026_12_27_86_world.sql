-- Foolish Chao (65083): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 65083 (all 1 sniffed spawns): 1x sleeping.
DELETE FROM `creature_template_addon` WHERE `entry`=65083;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(65083,0,0,0,3,0,0,1,0,0,0,0,0,0,'');
