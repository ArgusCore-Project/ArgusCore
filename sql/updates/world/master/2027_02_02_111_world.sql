-- Southern Barrens: soldiers, miners and prowlers hold their retail pose.
-- Animation and stand state of each spawn from a retail sniff (12.1.7.71586), taken
-- only where the spawn stands on the sniffed spot and kept that state while in view.
DELETE FROM `creature_addon` WHERE `guid` IN (298472, 299297, 299295, 299396, 299113, 299114, 299150, 299154, 299325, 299348, 299350, 299358, 299123, 299321, 299322, 298825, 298826, 298880, 298884, 298887, 298903, 299059, 298475, 298470, 299303, 299307, 298768, 298773, 298719);
INSERT INTO `creature_addon` (`guid`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(298472, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Gann Stonespire
(299297, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Takar the Seer
(299295, 0, 0, 0, 8, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Doan Karhan
(299396, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Hecklefang Scavenger
(299113, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Plains Prowler
(299114, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Plains Prowler
(299150, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Plains Prowler
(299154, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Plains Prowler
(299325, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Plains Prowler
(299348, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Plains Prowler
(299350, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Plains Prowler
(299358, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Plains Prowler
(299123, 0, 0, 0, 8, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Northwatch Recon
(299321, 0, 0, 0, 8, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Northwatch Recon
(299322, 0, 0, 0, 0, 0, 0, 1, 0, 69, 0, 0, 0, 0, ''), -- Northwatch Recon
(298825, 0, 0, 0, 0, 0, 0, 1, 0, 375, 0, 0, 0, 0, ''), -- Desolation Raider
(298826, 0, 0, 0, 0, 0, 0, 1, 0, 375, 0, 0, 0, 0, ''), -- Desolation Raider
(298880, 0, 0, 0, 0, 0, 0, 1, 0, 375, 0, 0, 0, 0, ''), -- Desolation Raider
(298884, 0, 0, 0, 0, 0, 0, 1, 0, 375, 0, 0, 0, 0, ''), -- Desolation Raider
(298887, 0, 0, 0, 0, 0, 0, 1, 0, 375, 0, 0, 0, 0, ''), -- Desolation Raider
(298903, 0, 0, 0, 8, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Desolation Raider
(299059, 0, 0, 0, 0, 0, 0, 1, 0, 333, 0, 0, 0, 0, ''), -- Triumph Vanguard
(298475, 0, 0, 0, 0, 0, 0, 1, 0, 433, 0, 0, 0, 0, ''), -- Weezil Slipshadow
(298470, 0, 0, 0, 8, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Barrens Brave
(299303, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Northwatch Rifleman
(299307, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Northwatch Rifleman
(298768, 0, 0, 0, 0, 0, 0, 1, 0, 376, 0, 0, 0, 0, ''), -- Hurlston Stonesthrow
(298773, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, ''), -- Twinbraid's Bodyguard
(298719, 0, 0, 0, 0, 0, 0, 1, 0, 233, 0, 0, 0, 0, ''); -- Frazzlecraz Miner
