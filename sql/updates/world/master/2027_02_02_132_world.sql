-- The Lost Isles battles against the Alliance and the Brutes go on without end: NPC damage stops at 85 percent health, the level
-- a retail sniff (12.1.7.71586) shows these fighters staying at.
DELETE FROM `creature_template_sparring` WHERE `Entry` IN (39044, 39065, 39066, 39147, 39589, 39591);
INSERT INTO `creature_template_sparring` (`Entry`, `NoNPCDamageBelowHealthPct`) VALUES
(39044, 85), -- Orc Battlesworn
(39065, 85), -- Aggra
(39066, 85), -- Kilag Gorefang
(39147, 85), -- Bastia
(39589, 85), -- Brute Bodyguard
(39591, 85); -- Orc Battlesworn
