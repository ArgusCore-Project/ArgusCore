-- Young Student (64878): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 64878 (all 3 sniffed spawns): 3x sitting.
DELETE FROM `creature_template_addon` WHERE `entry`=64878;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(64878,0,0,0,1,0,0,1,0,0,0,0,0,0,'');
