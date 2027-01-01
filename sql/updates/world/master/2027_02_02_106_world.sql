-- Cape of Stranglethorn: the goblin construction crew works.
-- Animation and stand state of each spawn from a retail sniff (12.1.7.71586), taken
-- only where the spawn stands on the sniffed spot and kept that state while in view.
DELETE FROM `creature_addon` WHERE `guid` IN (336237, 336253, 336273);
INSERT INTO `creature_addon` (`guid`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(336237, 0, 0, 0, 0, 0, 0, 1, 0, 234, 0, 0, 0, 0, ''), -- [ph] Goblin Construction Crew
(336253, 0, 0, 0, 0, 0, 0, 1, 0, 234, 0, 0, 0, 0, ''), -- [ph] Goblin Construction Crew
(336273, 0, 0, 0, 0, 0, 0, 1, 0, 69, 0, 0, 0, 0, ''); -- [ph] Goblin Construction Crew
