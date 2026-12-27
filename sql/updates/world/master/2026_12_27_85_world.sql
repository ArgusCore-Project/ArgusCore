-- Naira Watergarden (65073): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 65073 (all 1 sniffed spawns): 1x sitting.
DELETE FROM `creature_template_addon` WHERE `entry`=65073;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(65073,0,0,0,1,0,0,1,0,0,0,0,0,0,'');
