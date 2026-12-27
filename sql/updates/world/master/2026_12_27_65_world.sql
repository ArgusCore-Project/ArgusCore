-- Skyseeker Sailor (56362, 57317, 60873, 60890): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 56362 (10 of 17 sniffed spawns): 10x emote state 333.
--   3 posed sniff spawn(s) of 56362 have no spawn within 5 yd in the database and are left out.
-- Retail sniff, 57317 (all 7 sniffed spawns): 7x emote state 333.
-- Retail sniff, 60873 (all 2 sniffed spawns): 2x aura 28559/29266.
-- Retail sniff, 60890 (5 of 6 sniffed spawns): 5x emote state 333.
DELETE FROM `creature_addon` WHERE `guid` IN (451733,452119,451734,452095,452121,452126,452123);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(451733,0,0,0,0,0,0,1,0,333,0,0,0,0,''),
(452119,0,0,0,0,0,0,1,0,333,0,0,0,0,''),
(451734,0,0,0,0,0,0,1,0,333,0,0,0,0,''),
(452095,0,0,0,0,0,0,1,0,333,0,0,0,0,''),
(452121,0,0,0,0,0,0,1,0,333,0,0,0,0,''),
(452126,0,0,0,0,0,0,1,0,333,0,0,0,0,''),
(452123,0,0,0,0,0,0,1,0,333,0,0,0,0,'');

DELETE FROM `creature_template_addon` WHERE `entry`=57317;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(57317,0,0,0,0,0,0,1,0,333,0,0,0,0,'');

DELETE FROM `creature_template_addon` WHERE `entry`=60873;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(60873,0,0,0,0,0,0,1,0,0,0,0,0,0,'28559 29266');

DELETE FROM `creature_addon` WHERE `guid` IN (452304,452294,452324,452311,452328);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(452304,0,0,0,0,0,0,1,0,333,0,0,0,0,''),
(452294,0,0,0,0,0,0,1,0,333,0,0,0,0,''),
(452324,0,0,0,0,0,0,1,0,333,0,0,0,0,''),
(452311,0,0,0,0,0,0,1,0,333,0,0,0,0,''),
(452328,0,0,0,0,0,0,1,0,333,0,0,0,0,'');
