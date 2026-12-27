-- Ji Firepaw (56418): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 56418 (all 1 sniffed spawns): 1x emote state 510.
DELETE FROM `creature_template_addon` WHERE `entry`=56418;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(56418,0,0,0,0,0,0,1,0,510,0,0,0,0,'');
