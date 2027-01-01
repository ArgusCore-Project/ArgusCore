-- The goblins of the Lost Isles hold out against the Oomlot Warriors: NPC damage stops at 85 percent health, the level
-- a retail sniff (12.1.7.71586) shows these fighters staying at.
DELETE FROM `creature_template_sparring` WHERE `Entry` IN (36471, 36600, 36615, 38120, 38122, 38124, 38387, 38513, 38514, 38515, 38516, 38517, 38738, 42473);
INSERT INTO `creature_template_sparring` (`Entry`, `NoNPCDamageBelowHealthPct`) VALUES
(36471, 85), -- Foreman Dampwick
(36600, 85), -- Geargrinder Gizmo
(36615, 85), -- Doc Zapnozzle
(38120, 85), -- Hobart Grapplehammer
(38122, 85), -- Bamm Megabomb
(38124, 85), -- Assistant Greely
(38387, 85), -- Sassy Hardwrench
(38513, 85), -- Evol Fingers
(38514, 85), -- Fizz Lighter
(38515, 85), -- Maxx Avalanche
(38516, 85), -- Sister Goldskimmer
(38517, 85), -- Slinky Sharpshiv
(38738, 85), -- Coach Crosscheck
(42473, 85); -- Grimy Greasefingers
