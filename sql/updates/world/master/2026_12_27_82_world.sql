-- Nan (64880): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 64880 (all 1 sniffed spawns): 1x sitting.
DELETE FROM `creature_template_addon` WHERE `entry`=64880;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(64880,0,0,0,1,0,0,1,0,0,0,0,0,0,'');
