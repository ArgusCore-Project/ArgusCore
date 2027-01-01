-- Kezan: trolls, looters and party guests hold their retail pose.
-- Animation and stand state of each spawn from a retail sniff (12.1.7.71586), taken
-- only where the spawn stands on the sniffed spot and kept that state while in view.
DELETE FROM `creature_addon` WHERE `guid` IN (251589, 251632, 251635, 251641, 251648, 251650, 251670, 251671, 251682, 251683, 251686, 251703);
INSERT INTO `creature_addon` (`guid`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(251589, 0, 0, 0, 0, 0, 0, 1, 0, 412, 0, 0, 0, 0, '45111'), -- Defiant Troll
(251632, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, '45111'), -- Defiant Troll
(251635, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, '45111'), -- Defiant Troll
(251641, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, '45111'), -- Defiant Troll
(251648, 0, 0, 0, 0, 0, 0, 1, 0, 10, 0, 0, 0, 0, '45111'), -- Defiant Troll
(251650, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, '45111'), -- Defiant Troll
(251670, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, '45111'), -- Defiant Troll
(251671, 0, 0, 0, 0, 0, 0, 1, 0, 412, 0, 0, 0, 0, '45111'), -- Defiant Troll
(251682, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, '45111'), -- Defiant Troll
(251683, 0, 0, 0, 0, 0, 0, 1, 0, 10, 0, 0, 0, 0, '45111'), -- Defiant Troll
(251686, 0, 0, 0, 0, 0, 0, 1, 0, 412, 0, 0, 0, 0, '45111'), -- Defiant Troll
(251703, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, '45111'); -- Defiant Troll
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 465 WHERE `guid` IN (252892, 252896, 253006, 253016, 253019, 253027, 253030, 253035, 253058, 253278); -- Hired Looter
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 64 WHERE `guid` IN (252663, 252727, 252733); -- Kezan Partygoer
UPDATE `creature_addon` SET `StandState` = 1, `emote` = 0 WHERE `guid` IN (252693, 252696); -- Kezan Partygoer
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 431 WHERE `guid` IN (252707); -- Kezan Partygoer
UPDATE `creature_addon` SET `StandState` = 8, `emote` = 0 WHERE `guid` IN (252745, 252763); -- Kezan Partygoer
