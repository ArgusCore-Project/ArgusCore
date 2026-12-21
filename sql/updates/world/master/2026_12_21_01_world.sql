-- Kezan, 34840 Hot Rod: speed and action bar as on a retail sniff (12.1.7.71586, 2026-12-21).
-- The sniff creates the car with a run speed of 14 yards a second and a walk speed of 2 (rates 2 and 0.8); Punch It
-- (66300, +50%) raises it to 21. Ours had the default rates (1.14286 and 1), so the car ran at 8 yards a second.
UPDATE `creature_template` SET `speed_walk` = 0.8, `speed_run` = 2 WHERE `entry` = 34840;

-- The vehicle bar on retail is Punch It, Honk Horn, Radio. Ours showed the Radio twice and Honk Horn third.
DELETE FROM `creature_template_spell` WHERE `CreatureID` = 34840;
INSERT INTO `creature_template_spell` (`CreatureID`, `Index`, `Spell`, `VerifiedBuild`) VALUES
(34840, 0, 66300, 71586),
(34840, 1, 66298, 71586),
(34840, 2, 66299, 71586);
