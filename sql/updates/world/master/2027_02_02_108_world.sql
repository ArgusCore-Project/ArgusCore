-- Northern Barrens: guards rest, the wounded lie down, spies crouch.
-- Animation and stand state of each spawn from a retail sniff (12.1.7.71586), taken
-- only where the spawn stands on the sniffed spot and kept that state while in view.
DELETE FROM `creature_addon` WHERE `guid` IN (301764, 303310, 303311, 303634, 304042, 303161, 303136, 303160, 303162, 303135, 303843, 302792, 301946);
INSERT INTO `creature_addon` (`guid`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(301764, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Horde Guard
(303310, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Horde Guard
(303311, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Horde Guard
(303634, 0, 0, 0, 3, 0, 0, 1, 16, 0, 0, 0, 0, 0, ''), -- Hecklefang Hyena
(304042, 0, 0, 0, 0, 0, 0, 1, 0, 431, 0, 0, 0, 0, ''), -- Peon
(303161, 0, 0, 0, 8, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Dinah Halfmoon
(303136, 0, 0, 0, 7, 0, 0, 1, 1, 0, 0, 0, 0, 0, ''), -- Wounded Mor'shan Defender
(303160, 0, 0, 0, 7, 0, 0, 1, 1, 0, 0, 0, 0, 0, ''), -- Wounded Mor'shan Defender
(303162, 0, 0, 0, 7, 0, 0, 1, 1, 0, 0, 0, 0, 0, ''), -- Wounded Mor'shan Defender
(303135, 0, 0, 0, 0, 0, 0, 1, 1, 173, 0, 0, 0, 0, ''), -- Truun
(303843, 0, 0, 0, 7, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Grol'dom Kodo
(302792, 0, 0, 0, 0, 0, 0, 1, 0, 433, 0, 0, 0, 0, ''), -- Ta'jari
(301946, 0, 0, 0, 0, 0, 0, 1, 0, 433, 0, 0, 0, 0, ''); -- Shoe
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 415 WHERE `guid` IN (302190); -- Chief Engineer Foote
