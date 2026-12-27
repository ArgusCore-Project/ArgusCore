-- Mei Chele (66689): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 66689 (all 1 sniffed spawns): 1x emote state 415.
DELETE FROM `creature_template_addon` WHERE `entry`=66689;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(66689,0,0,0,0,0,0,1,0,415,0,0,0,0,'');
