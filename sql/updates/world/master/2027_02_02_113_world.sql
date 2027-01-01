-- Thousand Needles: Grimtotem and Freewind forces stand ready.
-- Animation and stand state of each spawn from a retail sniff (12.1.7.71586), taken
-- only where the spawn stands on the sniffed spot and kept that state while in view.
DELETE FROM `creature_addon` WHERE `guid` IN (329870, 329872, 329900, 329907, 329909, 329910, 329972, 329905, 329533, 329546, 329550, 329558, 329615, 329499, 329525, 329530, 329531, 329534, 329537, 329551, 329555, 329559, 329564, 329565, 329569, 329570, 329573, 329578, 329583, 329586, 329625, 329627, 329757, 329758, 329770, 329779, 329783, 329784, 329801, 329804, 329526, 329548, 329549, 329552, 329557, 329606, 329610, 329611, 329616, 329630, 329769, 329807, 329808, 329805, 329706, 329605, 273589, 273591);
INSERT INTO `creature_addon` (`guid`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(329870, 0, 0, 0, 0, 0, 0, 1, 0, 375, 0, 0, 0, 0, ''), -- Grimtotem Invader
(329872, 0, 0, 0, 0, 0, 0, 1, 0, 375, 0, 0, 0, 0, ''), -- Grimtotem Invader
(329900, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Invader
(329907, 0, 0, 0, 0, 0, 0, 1, 0, 375, 0, 0, 0, 0, ''), -- Grimtotem Invader
(329909, 0, 0, 0, 0, 0, 0, 1, 0, 375, 0, 0, 0, 0, ''), -- Grimtotem Invader
(329910, 0, 0, 0, 0, 0, 0, 1, 0, 375, 0, 0, 0, 0, ''), -- Grimtotem Invader
(329972, 0, 0, 0, 0, 0, 0, 2, 0, 214, 0, 0, 0, 0, ''), -- Starn
(329905, 0, 0, 0, 0, 0, 0, 1, 0, 375, 0, 0, 0, 0, ''), -- Cliffwatcher Longhorn
(329533, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Grimtotem Geomancer
(329546, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Grimtotem Geomancer
(329550, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Grimtotem Geomancer
(329558, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Grimtotem Geomancer
(329615, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Grimtotem Geomancer
(329499, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329525, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329530, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329531, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329534, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329537, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329551, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329555, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329559, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329564, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329565, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329569, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329570, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329573, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329578, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329583, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329586, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329625, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329627, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329757, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329758, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329770, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329779, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329783, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329784, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329801, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329804, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Grimtotem Stomper
(329526, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Grimtotem Reaver
(329548, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Grimtotem Reaver
(329549, 0, 0, 0, 0, 0, 0, 1, 0, 375, 0, 0, 0, 0, ''), -- Grimtotem Reaver
(329552, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Grimtotem Reaver
(329557, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Grimtotem Reaver
(329606, 0, 0, 0, 0, 0, 0, 1, 0, 375, 0, 0, 0, 0, ''), -- Grimtotem Reaver
(329610, 0, 0, 0, 0, 0, 0, 1, 0, 375, 0, 0, 0, 0, ''), -- Grimtotem Reaver
(329611, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Grimtotem Reaver
(329616, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Grimtotem Reaver
(329630, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Grimtotem Reaver
(329769, 0, 0, 0, 0, 0, 0, 1, 0, 375, 0, 0, 0, 0, ''), -- Grimtotem Reaver
(329807, 0, 0, 0, 0, 0, 0, 1, 0, 375, 0, 0, 0, 0, ''), -- Grimtotem Reaver
(329808, 0, 0, 0, 0, 0, 0, 1, 0, 375, 0, 0, 0, 0, ''), -- Grimtotem Reaver
(329805, 0, 0, 0, 0, 0, 0, 1, 0, 375, 0, 0, 0, 0, ''), -- Isha Gloomaxe
(329706, 0, 0, 0, 0, 0, 0, 1, 0, 468, 0, 0, 0, 0, ''), -- Elder Stormhoof
(329605, 0, 0, 0, 0, 0, 0, 1, 0, 375, 0, 0, 0, 0, ''), -- Grundig Darkcloud
(273589, 0, 0, 0, 0, 0, 0, 1, 0, 27, 0, 0, 0, 4, ''), -- Bound Fury
(273591, 0, 0, 0, 0, 0, 0, 1, 0, 27, 0, 0, 0, 4, ''); -- Bound Vortex
