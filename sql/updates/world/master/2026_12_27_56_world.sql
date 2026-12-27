-- Thornbranch Scamp (55640): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 55640 (4 of 65 sniffed spawns): 4x emote state 133.
DELETE FROM `creature_addon` WHERE `guid` IN (451600,451604,451630,451687);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(451600,0,0,0,0,0,0,1,0,133,0,0,0,0,''),
(451604,0,0,0,0,0,0,1,0,133,0,0,0,0,''),
(451630,0,0,0,0,0,0,1,0,133,0,0,0,0,''),
(451687,0,0,0,0,0,0,1,0,133,0,0,0,0,'');
