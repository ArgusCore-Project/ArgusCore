-- Escaped Horde Crewman (56000, 60554, 60854, 60874, 60891): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 56000 (all 5 sniffed spawns): 5x aura 96733.
-- Retail sniff, 60554 (9 of 13 sniffed spawns): 9x emote state 425.
--   1 posed sniff spawn(s) of 60554 have no spawn within 5 yd in the database and are left out.
-- Retail sniff, 60854 (7 of 9 sniffed spawns): 7x emote state 425.
--   2 posed sniff spawn(s) of 60854 have no spawn within 5 yd in the database and are left out.
-- Retail sniff, 60874 (all 5 sniffed spawns): 5x aura 28559/29266.
-- Retail sniff, 60891 (4 of 5 sniffed spawns): 4x emote state 425.
DELETE FROM `creature_template_addon` WHERE `entry`=56000;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(56000,0,0,0,0,0,0,1,0,0,0,0,0,0,'96733');

DELETE FROM `creature_addon` WHERE `guid` IN (451869,451853,451871,451873,451857,451954,451974,451977);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(451869,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(451853,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(451871,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(451873,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(451857,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(451954,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(451974,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(451977,0,0,0,0,0,0,1,0,425,0,0,0,0,'');

DELETE FROM `creature_addon` WHERE `guid` IN (452197,452166,452227,452180,452167);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(452197,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(452166,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(452227,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(452180,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(452167,0,0,0,0,0,0,1,0,425,0,0,0,0,'');

DELETE FROM `creature_template_addon` WHERE `entry`=60874;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(60874,0,0,0,0,0,0,1,0,0,0,0,0,0,'28559 29266');

DELETE FROM `creature_addon` WHERE `guid` IN (452303,452292,452315,452309);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(452303,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(452292,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(452315,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(452309,0,0,0,0,0,0,1,0,425,0,0,0,0,'');
