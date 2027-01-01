-- Duskwood: worgen rest or lurk instead of standing upright.
-- Animation and stand state of each spawn from a retail sniff (12.1.7.71586), taken
-- only where the spawn stands on the sniffed spot and kept that state while in view.
DELETE FROM `creature_addon` WHERE `guid` IN (317435, 317473, 317261);
INSERT INTO `creature_addon` (`guid`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(317435, 0, 0, 0, 3, 0, 0, 1, 16, 0, 0, 0, 0, 0, ''), -- Nightbane Worgen
(317473, 0, 0, 0, 1, 0, 0, 1, 16, 0, 0, 0, 0, 0, ''), -- Nightbane Worgen
(317261, 0, 0, 0, 0, 0, 0, 1, 0, 433, 0, 0, 0, 0, '70414'); -- Lurking Worgen
