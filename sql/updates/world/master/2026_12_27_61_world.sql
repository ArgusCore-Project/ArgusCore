-- Escaped Horde Engineer (56195): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 56195 (all 5 sniffed spawns): 5x aura 96733.
DELETE FROM `creature_template_addon` WHERE `entry`=56195;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(56195,0,0,0,0,0,0,1,0,0,0,0,0,0,'96733');
