-- Outland: loot for 6 creatures that had none; every item exists in 7.3.5.
DELETE FROM `creature_loot_template` WHERE `Entry` IN (16836,18369,20158,20498,21040,21166);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(16836,0,23460,100,1,1,0,1,1,'Escaped Dreghood - Broken Blood Sample'),
(18369,0,25460,80,1,1,0,1,1,'Corki - Bleeding Hollow Supply Crate'),
(20158,0,23339,100,1,1,0,1,1,'Slime-Covered Corpse - Arelion''s Journal'),
(20158,0,29110,100,1,1,0,1,1,'Slime-Covered Corpse - Ruined Scented Candle'),
(20158,0,29111,100,1,1,0,1,1,'Slime-Covered Corpse - Box of Stale Candy'),
(20498,0,21929,0.4,0,1,0,1,1,'Sundered Shard - Flame Spessarite'),
(20498,0,22573,20,0,1,0,1,3,'Sundered Shard - Mote of Earth'),
(20498,0,22903,0.03,0,1,0,1,1,'Sundered Shard - Recipe: Insane Strength Potion'),
(20498,0,23077,0.3,0,1,0,1,1,'Sundered Shard - Blood Garnet'),
(20498,0,23079,0.5,0,1,0,1,1,'Sundered Shard - Deep Peridot'),
(20498,0,23107,0.5,0,1,0,1,1,'Sundered Shard - Shadow Draenite'),
(20498,0,23112,0.4,0,1,0,1,1,'Sundered Shard - Golden Draenite'),
(20498,0,23117,0.4,0,1,0,1,1,'Sundered Shard - Azure Moonstone'),
(20498,0,23884,0.03,0,1,0,1,1,'Sundered Shard - Schematic: Mana Potion Injector'),
(20498,0,24189,100,0,1,0,1,1,'Sundered Shard - Crystalline Fragments'),
(21040,0,22785,12.5,0,1,0,1,1,'Outraged Raven''s Wood Sapling - Felweed'),
(21040,0,22787,25,0,1,0,1,1,'Outraged Raven''s Wood Sapling - Ragveil'),
(21040,0,25813,12.5,0,1,0,1,1,'Outraged Raven''s Wood Sapling - Small Mushroom'),
(21040,0,29453,37.5,0,1,0,1,1,'Outraged Raven''s Wood Sapling - Sporeggar Mushroom'),
(21166,0,30451,15,1,1,0,1,1,'Illidari Dreadlord - Lohn''goron, Bow of the Torn-Heart');
UPDATE `creature_template_difficulty` SET `LootID`=16836 WHERE `Entry`=16836 AND `DifficultyID`=0 AND `LootID`=0; -- Escaped Dreghood
UPDATE `creature_template_difficulty` SET `LootID`=18369 WHERE `Entry`=18369 AND `DifficultyID`=0 AND `LootID`=0; -- Corki
UPDATE `creature_template_difficulty` SET `LootID`=20158 WHERE `Entry`=20158 AND `DifficultyID`=0 AND `LootID`=0; -- Slime-Covered Corpse
UPDATE `creature_template_difficulty` SET `LootID`=20498 WHERE `Entry`=20498 AND `DifficultyID`=0 AND `LootID`=0; -- Sundered Shard
UPDATE `creature_template_difficulty` SET `LootID`=21040 WHERE `Entry`=21040 AND `DifficultyID`=0 AND `LootID`=0; -- Outraged Raven's Wood Sapling
UPDATE `creature_template_difficulty` SET `LootID`=21166 WHERE `Entry`=21166 AND `DifficultyID`=0 AND `LootID`=0; -- Illidari Dreadlord
