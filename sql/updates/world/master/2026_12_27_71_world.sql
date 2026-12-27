-- Shen-zin Su (57769): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 57769 (all 1 sniffed spawns): 1x emote state 429.
DELETE FROM `creature_template_addon` WHERE `entry`=57769;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(57769,0,0,0,0,0,0,1,0,429,0,0,0,5,'114825');
