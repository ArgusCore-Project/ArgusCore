-- Zhao-Ren (55874): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 55874 (all 1 sniffed spawns): 1x aura 29266.
DELETE FROM `creature_template_addon` WHERE `entry`=55874;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(55874,0,0,0,0,0,0,1,0,0,0,0,0,0,'29266');
