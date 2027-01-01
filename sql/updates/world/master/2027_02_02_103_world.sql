-- Stormwind: the fishermen hold their lines.
-- Animation and stand state of each spawn from a retail sniff (12.1.7.71586), taken
-- only where the spawn stands on the sniffed spot and kept that state while in view.
DELETE FROM `creature_addon` WHERE `guid` IN (313463, 313706, 314221, 314326, 314413, 314419, 452709, 314420);
INSERT INTO `creature_addon` (`guid`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(313463, 0, 0, 0, 0, 0, 0, 1, 0, 379, 0, 0, 0, 0, ''), -- Stormwind Fisherman
(313706, 0, 0, 0, 0, 0, 0, 1, 0, 379, 0, 0, 0, 0, ''), -- Stormwind Fisherman
(314221, 0, 0, 0, 0, 0, 0, 1, 0, 379, 0, 0, 0, 0, ''), -- Stormwind Fisherman
(314326, 0, 0, 0, 0, 0, 0, 1, 0, 379, 0, 0, 0, 0, ''), -- Stormwind Fisherman
(314413, 0, 0, 0, 0, 0, 0, 1, 0, 379, 0, 0, 0, 0, ''), -- Stormwind Fisherman
(314419, 0, 0, 0, 0, 0, 0, 1, 0, 379, 0, 0, 0, 0, ''), -- Stormwind Fisherman
(452709, 0, 0, 0, 0, 0, 0, 1, 0, 379, 0, 0, 0, 0, ''), -- Stormwind Fisherman
(314420, 0, 0, 0, 0, 0, 0, 1, 0, 379, 0, 0, 0, 0, ''); -- Colton Smith
