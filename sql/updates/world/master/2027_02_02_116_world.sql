-- Dalaran: smiths, traders and visitors hold their retail pose.
-- Animation and stand state of each spawn from a retail sniff (12.1.7.71586), taken
-- only where the spawn stands on the sniffed spot and kept that state while in view.
DELETE FROM `creature_addon` WHERE `guid` IN (40000044, 40000140, 40000141, 40000143, 40000550, 40000596, 40000637, 40000639, 40000641, 40000642, 40000645);
INSERT INTO `creature_addon` (`guid`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(40000044, 0, 0, 0, 0, 0, 0, 1, 0, 233, 0, 0, 0, 0, ''), -- Alard Schmied
(40000140, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Nargut
(40000141, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Rhukah
(40000143, 0, 0, 0, 0, 0, 0, 1, 0, 10, 0, 0, 0, 0, ''), -- Umbiwa
(40000550, 0, 0, 0, 5, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Ol' Toomba
(40000596, 0, 0, 0, 0, 0, 0, 1, 0, 426, 0, 0, 0, 0, ''), -- Sir Jonathan Trueheart
(40000637, 0, 0, 0, 0, 0, 0, 1, 0, 426, 0, 0, 0, 0, ''), -- Emilia Baumoon
(40000639, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Punchy Lou
(40000641, 0, 0, 0, 0, 0, 0, 1, 0, 69, 0, 0, 0, 0, ''), -- Innocent Jim
(40000642, 0, 0, 0, 0, 0, 0, 1, 0, 533, 0, 0, 0, 0, ''), -- Li-An Skymirror
(40000645, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''); -- Classic Larry
