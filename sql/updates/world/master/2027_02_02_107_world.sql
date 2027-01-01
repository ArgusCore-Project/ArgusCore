-- Dranosh'ar Blockade: the laborers work standing up.
-- Animation and stand state of each spawn from a retail sniff (12.1.7.71586), taken
-- only where the spawn stands on the sniffed spot and kept that state while in view.
DELETE FROM `creature_addon` WHERE `guid` IN (310727, 310729, 310766, 310779, 310789);
INSERT INTO `creature_addon` (`guid`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(310727, 0, 0, 0, 0, 0, 0, 1, 1, 69, 0, 0, 0, 0, ''), -- Dranosh'ar Laborer
(310729, 0, 0, 0, 0, 0, 0, 1, 1, 69, 0, 0, 0, 0, ''), -- Dranosh'ar Laborer
(310766, 0, 0, 0, 0, 0, 0, 1, 1, 69, 0, 0, 0, 0, ''), -- Dranosh'ar Laborer
(310779, 0, 0, 0, 0, 0, 0, 1, 1, 69, 0, 0, 0, 0, ''), -- Dranosh'ar Laborer
(310789, 0, 0, 0, 0, 0, 0, 1, 1, 69, 0, 0, 0, 0, ''); -- Dranosh'ar Laborer
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 69 WHERE `guid` IN (310725); -- Dranosh'ar Laborer
