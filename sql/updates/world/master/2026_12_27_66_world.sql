-- Mesmerized Child (56394): spawns stood idle instead of holding their sniffed pose.
-- Retail sniff, 56394 (4 of 12 sniffed spawns): 4x sitting.
DELETE FROM `creature_addon` WHERE `guid` IN (450742,451174,451171,451458);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(450742,0,0,0,1,0,1,1,0,0,0,0,0,0,'78718'),
(451174,0,0,0,1,0,1,1,0,0,0,0,0,0,'78718'),
(451171,0,0,0,1,0,1,1,0,0,0,0,0,0,'78718'),
(451458,0,0,0,1,0,1,1,0,0,0,0,0,0,'78718');
