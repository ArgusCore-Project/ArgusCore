-- Lost Isles raptors: drops, skinning, herb gathering and pickpocketing as a user-supplied list of the zone gives them (the chances
-- are the list's, under 0.1% taken as 0.05%). Quest items the DB already drops for players on the quest keep their own chance.
DELETE FROM `creature_loot_template` WHERE `Entry`=36735 AND `QuestRequired`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(36735,0,5124,100.0,0,1,0,1,1,'Teraptor Matriarch - Small Raptor Tooth');
UPDATE `creature_template_difficulty` SET `LootID`=36735 WHERE `Entry`=36735 AND `DifficultyID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=38187 AND `QuestRequired`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(38187,0,727,0.05,0,1,0,1,1,'Spiny Raptor - Notched Shortsword'),
(38187,0,766,0.05,0,1,0,1,1,'Spiny Raptor - Flanged Mace'),
(38187,0,767,0.05,0,1,0,1,1,'Spiny Raptor - Long Bo Staff'),
(38187,0,774,1.2,0,1,0,1,1,'Spiny Raptor - Malachite'),
(38187,0,1411,0.05,0,1,0,1,1,'Spiny Raptor - Withered Staff'),
(38187,0,1412,0.1,0,1,0,1,1,'Spiny Raptor - Crude Bastard Sword'),
(38187,0,1413,0.1,0,1,0,1,1,'Spiny Raptor - Feeble Sword'),
(38187,0,1414,0.3,0,1,0,1,1,'Spiny Raptor - Cracked Sledge'),
(38187,0,1415,0.6,0,1,0,1,1,'Spiny Raptor - Carpenter''s Mallet'),
(38187,0,1416,0.1,0,1,0,1,1,'Spiny Raptor - Rusty Hatchet'),
(38187,0,1417,0.1,0,1,0,1,1,'Spiny Raptor - Beaten Battle Axe'),
(38187,0,1418,0.1,0,1,0,1,1,'Spiny Raptor - Worn Leather Belt'),
(38187,0,1419,0.6,0,1,0,1,1,'Spiny Raptor - Worn Leather Boots'),
(38187,0,1420,0.1,0,1,0,1,1,'Spiny Raptor - Worn Leather Bracers'),
(38187,0,1422,0.3,0,1,0,1,1,'Spiny Raptor - Worn Leather Gloves'),
(38187,0,1423,0.05,0,1,0,1,1,'Spiny Raptor - Worn Leather Pants'),
(38187,0,1425,0.1,0,1,0,1,1,'Spiny Raptor - Worn Leather Vest'),
(38187,0,1427,0.1,0,1,0,1,1,'Spiny Raptor - Patchwork Shoes'),
(38187,0,1429,0.4,0,1,0,1,1,'Spiny Raptor - Patchwork Cloak'),
(38187,0,1431,0.1,0,1,0,1,1,'Spiny Raptor - Patchwork Pants'),
(38187,0,1433,0.1,0,1,0,1,1,'Spiny Raptor - Patchwork Armor'),
(38187,0,1696,27.3,0,1,0,1,1,'Spiny Raptor - Curved Raptor Talon'),
(38187,0,1697,71.6,0,1,0,1,1,'Spiny Raptor - Keen Raptor Tooth'),
(38187,0,2138,0.05,0,1,0,1,1,'Spiny Raptor - Sharpened Letter Opener'),
(38187,0,2140,0.2,0,1,0,1,1,'Spiny Raptor - Carving Knife'),
(38187,0,2213,0.3,0,1,0,1,1,'Spiny Raptor - Worn Large Shield'),
(38187,0,2553,0.05,0,1,0,1,1,'Spiny Raptor - Recipe: Elixir of Minor Agility'),
(38187,0,2598,0.6,0,1,0,1,1,'Spiny Raptor - Pattern: Red Linen Robe'),
(38187,0,2642,0.4,0,1,0,1,1,'Spiny Raptor - Loose Chain Boots'),
(38187,0,2643,0.1,0,1,0,1,1,'Spiny Raptor - Loose Chain Bracers'),
(38187,0,2646,0.3,0,1,0,1,1,'Spiny Raptor - Loose Chain Pants'),
(38187,0,2648,0.1,0,1,0,1,1,'Spiny Raptor - Loose Chain Vest'),
(38187,0,2773,0.1,0,1,0,1,1,'Spiny Raptor - Cracked Shortbow'),
(38187,0,2774,0.1,0,1,0,1,1,'Spiny Raptor - Rust-Covered Blunderbuss'),
(38187,0,3189,0.05,0,1,0,1,1,'Spiny Raptor - Wood Chopper'),
(38187,0,3190,0.05,0,1,0,1,1,'Spiny Raptor - Beatstick'),
(38187,0,3370,0.1,0,1,0,1,1,'Spiny Raptor - Patchwork Belt'),
(38187,0,3373,0.1,0,1,0,1,1,'Spiny Raptor - Patchwork Bracers'),
(38187,0,3609,0.05,0,1,0,1,1,'Spiny Raptor - Plans: Copper Chain Vest'),
(38187,0,4496,0.05,0,1,0,1,1,'Spiny Raptor - Small Brown Pouch'),
(38187,0,4562,0.3,0,1,0,1,1,'Spiny Raptor - Severing Axe'),
(38187,0,4563,0.05,0,1,0,1,1,'Spiny Raptor - Billy Club'),
(38187,0,4565,0.05,0,1,0,1,1,'Spiny Raptor - Simple Dagger'),
(38187,0,5572,1.3,0,1,0,1,1,'Spiny Raptor - Small Green Pouch'),
(38187,0,8177,0.1,0,1,0,1,1,'Spiny Raptor - Practice Sword'),
(38187,0,8179,0.05,0,1,0,1,1,'Spiny Raptor - Cadet''s Bow'),
(38187,0,8182,0.4,0,1,0,1,1,'Spiny Raptor - Pellet Rifle'),
(38187,0,67252,1.2,0,1,0,1,1,'Spiny Raptor - Kaja''mite Flakes'),
(38187,0,67256,1.4,0,1,0,1,1,'Spiny Raptor - Kaja''mite Dust'),
(38187,0,67257,0.7,0,1,0,1,1,'Spiny Raptor - Kaja''mite Powder');
DELETE FROM `skinning_loot_template` WHERE `Entry`=38187;
INSERT INTO `skinning_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(38187,0,2318,34.7,0,1,0,1,1,'Spiny Raptor - Light Leather'),
(38187,0,2934,65.3,0,1,0,1,1,'Spiny Raptor - Ruined Leather Scraps');
UPDATE `creature_template_difficulty` SET `LootID`=38187, `SkinLootID`=38187 WHERE `Entry`=38187 AND `DifficultyID`=0;
DELETE FROM `skinning_loot_template` WHERE `Entry`=36740;
INSERT INTO `skinning_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(36740,0,2318,57.1,0,1,0,1,1,'Teraptor Hatchling - Light Leather'),
(36740,0,2934,42.9,0,1,0,1,1,'Teraptor Hatchling - Ruined Leather Scraps');
UPDATE `creature_template_difficulty` SET `SkinLootID`=36740 WHERE `Entry`=36740 AND `DifficultyID`=0;
