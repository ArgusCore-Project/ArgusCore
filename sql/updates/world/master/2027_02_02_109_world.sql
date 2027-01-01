-- Orgrimmar: peons, monks, guards and craftsmen hold their retail pose.
-- Animation and stand state of each spawn from a retail sniff (12.1.7.71586), taken
-- only where the spawn stands on the sniffed spot and kept that state while in view.
DELETE FROM `creature_addon` WHERE `guid` IN (311008, 311014, 311017, 286545, 287122, 286591, 310965, 310984, 310994, 310929, 311009, 311010, 311013, 311018, 452611, 452642, 452680);
INSERT INTO `creature_addon` (`guid`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(311008, 0, 0, 0, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, ''), -- Orgrimmar Grunt
(311014, 0, 0, 0, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, ''), -- Orgrimmar Grunt
(311017, 0, 0, 0, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, ''), -- Orgrimmar Grunt
(286545, 0, 0, 0, 0, 0, 0, 0, 0, 433, 0, 0, 0, 0, ''), -- Slahtz
(287122, 0, 0, 0, 0, 0, 0, 1, 1, 233, 0, 0, 0, 0, ''), -- Rogg
(286591, 0, 0, 0, 0, 0, 0, 1, 1, 379, 0, 0, 0, 0, ''), -- Razgar
(310965, 0, 0, 0, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, '81245'), -- Orgrimmar Skyway Peon
(310984, 0, 0, 0, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, '81245'), -- Orgrimmar Skyway Peon
(310994, 0, 0, 0, 0, 0, 0, 1, 1, 233, 0, 0, 0, 0, '81245'), -- Orgrimmar Skyway Peon
(310929, 0, 0, 0, 0, 0, 0, 1, 0, 433, 0, 0, 0, 0, ''), -- Suspicious Peon
(311009, 0, 0, 0, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, ''), -- Orgrimmar Brave
(311010, 0, 0, 0, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, ''), -- Orgrimmar Brave
(311013, 0, 0, 0, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, ''), -- Orgrimmar Brave
(311018, 0, 0, 0, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, ''), -- Orgrimmar Brave
(452611, 0, 0, 0, 0, 0, 0, 1, 1, 69, 0, 0, 0, 0, ''), -- Ukos Bloodwhisper
(452642, 0, 0, 0, 0, 0, 0, 0, 1, 375, 0, 0, 0, 0, ''), -- Thunder Bluff Protector
(452680, 0, 0, 0, 3, 0, 0, 1, 1, 0, 0, 0, 0, 0, ''); -- Darkspear Headhunter
UPDATE `creature_addon` SET `StandState` = 3, `emote` = 0 WHERE `guid` IN (286476); -- Orgrimmar Grunt
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 510 WHERE `guid` IN (452545, 452547, 452548, 452552); -- Huojin Monk
