-- Southern Barrens: the wounded of Northwatch Hold lie or sit.
-- Animation and stand state of each spawn from a retail sniff (12.1.7.71586), taken
-- only where the spawn stands on the sniffed spot and kept that state while in view.
DELETE FROM `creature_addon` WHERE `guid` IN (296946, 296961, 296962, 296968, 296975, 296963, 296965, 296969, 296978, 296979, 296982, 296985, 296987, 296988, 296993, 296998, 297004, 297006, 297009, 296937);
INSERT INTO `creature_addon` (`guid`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(296946, 0, 0, 0, 0, 0, 0, 1, 1, 333, 0, 0, 0, 0, '5301'), -- Northwatch Guard
(296961, 0, 0, 0, 0, 0, 0, 1, 1, 333, 0, 0, 0, 0, '5301'), -- Northwatch Guard
(296962, 0, 0, 0, 0, 0, 0, 1, 1, 333, 0, 0, 0, 0, '5301'), -- Northwatch Guard
(296968, 0, 0, 0, 0, 0, 0, 1, 1, 333, 0, 0, 0, 0, '5301'), -- Northwatch Guard
(296975, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Norbin
(296963, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Wounded Defender
(296965, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Wounded Defender
(296969, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Wounded Defender
(296978, 0, 0, 0, 7, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Wounded Defender
(296979, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Wounded Defender
(296982, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Wounded Defender
(296985, 0, 0, 0, 7, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Wounded Defender
(296987, 0, 0, 0, 7, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Wounded Defender
(296988, 0, 0, 0, 7, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Wounded Defender
(296993, 0, 0, 0, 7, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Wounded Defender
(296998, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Wounded Defender
(297004, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Wounded Defender
(297006, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Wounded Defender
(297009, 0, 0, 0, 7, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Wounded Defender
(296937, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''); -- Cranston Fizzlespit
