-- Injured Horde Crewman (60898): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 60898 (all 18 sniffed spawns): 18x sleeping.
DELETE FROM `creature_template_addon` WHERE `entry`=60898;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(60898,0,0,0,3,0,0,1,0,0,0,0,0,0,'');
