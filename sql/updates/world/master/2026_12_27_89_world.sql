-- Tushui Monk (65550): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 65550 (all 1 sniffed spawns): 1x emote state 426.
DELETE FROM `creature_template_addon` WHERE `entry`=65550;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(65550,0,0,0,0,0,0,1,0,426,0,0,0,0,'');
