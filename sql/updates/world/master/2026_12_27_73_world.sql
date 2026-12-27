-- Delora Lionheart (60851): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 60851 (all 1 sniffed spawns): 1x emote state 333.
DELETE FROM `creature_template_addon` WHERE `entry`=60851;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(60851,0,0,0,0,0,0,1,0,333,0,0,0,0,'');
