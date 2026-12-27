-- Seeress Weng Wu (65093): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 65093 (all 1 sniffed spawns): 1x emote state 533.
DELETE FROM `creature_template_addon` WHERE `entry`=65093;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(65093,0,0,0,0,0,0,1,0,533,0,0,0,0,'');
