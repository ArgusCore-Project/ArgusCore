-- The fighting pairs of Kalimdor spar without end: NPC damage stops at 85 percent health, the level
-- a retail sniff (12.1.7.71586) shows these fighters staying at.
DELETE FROM `creature_template_sparring` WHERE `Entry` IN (3374, 3375, 39153, 41431, 41439, 41444, 41447, 45907, 38624, 38658);
INSERT INTO `creature_template_sparring` (`Entry`, `NoNPCDamageBelowHealthPct`) VALUES
(3374, 85), -- Bael'dun Excavator
(3375, 85), -- Bael'dun Foreman
(39153, 85), -- Excavation Raider
(41431, 85), -- Grimtotem Invader
(41439, 85), -- Freewind Warrior
(41444, 85), -- Brienna Starglow
(41447, 85), -- Bor'zehn
(45907, 85), -- Feralas Sentinel
(38624, 85), -- Northwatch Defender
(38658, 85); -- Rageroar Grunt
