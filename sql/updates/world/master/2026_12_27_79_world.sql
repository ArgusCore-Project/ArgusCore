-- Wugou (60919): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 60919 (all 1 sniffed spawns): 1x sleeping.
DELETE FROM `creature_template_addon` WHERE `entry`=60919;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(60919,0,0,0,3,0,0,1,0,0,0,0,0,0,'');
