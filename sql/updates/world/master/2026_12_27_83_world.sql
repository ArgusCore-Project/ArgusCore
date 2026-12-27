-- Summer Lily (65035): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 65035 (all 1 sniffed spawns): 1x kneeling.
DELETE FROM `creature_template_addon` WHERE `entry`=65035;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(65035,0,0,0,8,0,0,1,0,0,0,0,0,0,'');
