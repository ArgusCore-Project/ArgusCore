-- Stormwind Harbor: dock workers, engineers and guards are at work.
-- Animation and stand state of each spawn from a retail sniff (12.1.7.71586), taken
-- only where the spawn stands on the sniffed spot and kept that state while in view.
DELETE FROM `creature_addon` WHERE `guid` IN (313639, 313657, 313664, 313550, 313558, 313620, 313621, 313643, 313594, 313595, 313596, 313597);
INSERT INTO `creature_addon` (`guid`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(313639, 0, 0, 0, 0, 0, 0, 1, 1, 233, 0, 0, 0, 0, ''), -- Steam Tank Engineer
(313657, 0, 0, 0, 0, 0, 0, 1, 1, 69, 0, 0, 0, 0, ''), -- Steam Tank Engineer
(313664, 0, 0, 0, 0, 0, 0, 1, 1, 233, 0, 0, 0, 0, ''), -- Steam Tank Engineer
(313550, 0, 0, 0, 0, 0, 0, 1, 1, 234, 0, 0, 0, 0, '83610'), -- Stormwind Dock Worker
(313558, 0, 0, 0, 0, 0, 0, 1, 1, 234, 0, 0, 0, 0, '83610'), -- Stormwind Dock Worker
(313620, 0, 0, 0, 8, 0, 0, 1, 1, 234, 0, 0, 0, 0, '83610'), -- Stormwind Dock Worker
(313621, 0, 0, 0, 8, 0, 0, 1, 1, 234, 0, 0, 0, 0, '83610'), -- Stormwind Dock Worker
(313643, 0, 0, 0, 0, 0, 0, 1, 1, 234, 0, 0, 0, 0, '83610'), -- Stormwind Dock Worker
(313594, 0, 0, 0, 0, 0, 0, 1, 1, 333, 0, 0, 0, 0, ''), -- Stormwind Harbor Guard
(313595, 0, 0, 0, 0, 0, 0, 1, 1, 333, 0, 0, 0, 0, ''), -- Stormwind Harbor Guard
(313596, 0, 0, 0, 0, 0, 0, 1, 1, 333, 0, 0, 0, 0, ''), -- Stormwind Harbor Guard
(313597, 0, 0, 0, 0, 0, 0, 1, 1, 333, 0, 0, 0, 0, ''); -- Stormwind Harbor Guard
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 455 WHERE `guid` IN (251933); -- Sea Gull
