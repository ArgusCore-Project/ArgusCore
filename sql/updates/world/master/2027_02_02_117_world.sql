-- Stratholme: Master Craftsman Wilhelm works.
-- Animation and stand state of each spawn from a retail sniff (12.1.7.71586), taken
-- only where the spawn stands on the sniffed spot and kept that state while in view.
DELETE FROM `creature_addon` WHERE `guid` IN (17100014);
INSERT INTO `creature_addon` (`guid`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(17100014, 0, 0, 0, 0, 0, 0, 1, 0, 173, 0, 0, 0, 0, ''); -- Master Craftsman Wilhelm
