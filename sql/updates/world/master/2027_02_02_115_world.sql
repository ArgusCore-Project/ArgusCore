-- Speedbarge: the crew works and the patrons drink.
-- Animation and stand state of each spawn from a retail sniff (12.1.7.71586), taken
-- only where the spawn stands on the sniffed spot and kept that state while in view.
DELETE FROM `creature_addon` WHERE `guid` IN (330706, 330687, 330800, 330782, 330899, 330905, 330907, 330718, 330720, 330775, 330822, 330823, 330897, 330673, 330817, 330790, 330797, 330876, 330889, 330909, 330689);
INSERT INTO `creature_addon` (`guid`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(330706, 0, 0, 0, 0, 0, 0, 1, 0, 133, 0, 0, 0, 0, ''), -- Jinky Twizzlefixxit
(330687, 0, 0, 0, 0, 0, 0, 1, 0, 478, 0, 0, 0, 0, ''), -- Goblin Bar Patron
(330800, 0, 0, 0, 0, 0, 0, 1, 0, 478, 0, 0, 0, 0, ''), -- Goblin Bar Patron
(330782, 0, 0, 0, 0, 0, 0, 1, 0, 233, 0, 0, 0, 0, ''), -- Speedbarge Crewmember
(330899, 0, 0, 0, 0, 0, 0, 1, 0, 69, 0, 0, 0, 0, ''), -- Speedbarge Crewmember
(330905, 0, 0, 0, 0, 0, 0, 1, 0, 69, 0, 0, 0, 0, ''), -- Speedbarge Crewmember
(330907, 0, 0, 0, 0, 0, 0, 1, 0, 69, 0, 0, 0, 0, ''), -- Speedbarge Crewmember
(330718, 0, 0, 0, 0, 0, 0, 1, 0, 69, 0, 0, 0, 0, ''), -- Speedbarge Crewmember
(330720, 0, 0, 0, 0, 0, 0, 1, 0, 69, 0, 0, 0, 0, ''), -- Speedbarge Crewmember
(330775, 0, 0, 0, 0, 0, 0, 1, 0, 69, 0, 0, 0, 0, ''), -- Speedbarge Crewmember
(330822, 0, 0, 0, 0, 0, 0, 1, 0, 69, 0, 0, 0, 0, ''), -- Speedbarge Crewmember
(330823, 0, 0, 0, 0, 0, 0, 1, 0, 233, 0, 0, 0, 0, ''), -- Speedbarge Crewmember
(330897, 0, 0, 0, 0, 0, 0, 1, 0, 234, 0, 0, 0, 0, ''), -- Speedbarge Crewmember
(330673, 0, 0, 0, 0, 0, 0, 1, 0, 69, 0, 0, 0, 0, ''), -- Speedbarge Crewmember
(330817, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Speedbarge Crewmember
(330790, 0, 0, 0, 0, 0, 0, 1, 0, 69, 0, 0, 0, 0, ''), -- Speedbarge Crewmember
(330797, 0, 0, 0, 0, 0, 0, 1, 0, 233, 0, 0, 0, 0, ''), -- Speedbarge Crewmember
(330876, 0, 0, 0, 0, 0, 0, 1, 0, 69, 0, 0, 0, 0, ''), -- Speedbarge Crewmember
(330889, 0, 0, 0, 0, 0, 0, 1, 0, 69, 0, 0, 0, 0, ''), -- Speedbarge Crewmember
(330909, 0, 0, 0, 0, 0, 0, 1, 0, 233, 0, 0, 0, 0, ''), -- Speedbarge Crewmember
(330689, 0, 0, 0, 0, 0, 0, 1, 0, 133, 0, 0, 0, 0, ''); -- Daisy
