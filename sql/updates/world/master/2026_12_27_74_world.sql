-- Korga Strongmane (60852): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 60852 (all 1 sniffed spawns): 1x emote state 27.
DELETE FROM `creature_template_addon` WHERE `entry`=60852;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(60852,0,0,0,0,0,0,1,0,27,0,0,0,0,'');
