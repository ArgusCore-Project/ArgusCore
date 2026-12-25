-- Lost Isles Alliance and SI:7: drops, skinning, herb gathering and pickpocketing as a user-supplied list of the zone gives them (the chances
-- are the list's, under 0.1% taken as 0.05%). Quest items the DB already drops for players on the quest keep their own chance.
DELETE FROM `creature_loot_template` WHERE `Entry`=35891 AND `QuestRequired`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(35891,0,2070,18.2,0,1,0,1,1,'SI:7 Infiltrator - Darnassian Bleu'),
(35891,0,2212,9.1,0,1,0,1,1,'SI:7 Infiltrator - Cracked Buckler'),
(35891,0,2589,54.5,0,1,0,1,1,'SI:7 Infiltrator - Linen Cloth');
UPDATE `creature_template_difficulty` SET `LootID`=35891 WHERE `Entry`=35891 AND `DifficultyID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=36092 AND `QuestRequired`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(36092,0,118,0.9,0,1,0,1,1,'SI:7 Assassin - Minor Healing Potion'),
(36092,0,159,3.9,0,1,0,1,1,'SI:7 Assassin - Refreshing Spring Water'),
(36092,0,766,0.6,0,1,0,1,1,'SI:7 Assassin - Flanged Mace'),
(36092,0,774,6.7,0,1,0,1,1,'SI:7 Assassin - Malachite'),
(36092,0,828,0.1,0,1,0,1,1,'SI:7 Assassin - Small Blue Pouch'),
(36092,0,1411,0.3,0,1,0,1,1,'SI:7 Assassin - Withered Staff'),
(36092,0,1412,0.1,0,1,0,1,1,'SI:7 Assassin - Crude Bastard Sword'),
(36092,0,1413,0.3,0,1,0,1,1,'SI:7 Assassin - Feeble Sword'),
(36092,0,1414,2.8,0,1,0,1,1,'SI:7 Assassin - Cracked Sledge'),
(36092,0,1415,0.2,0,1,0,1,1,'SI:7 Assassin - Carpenter''s Mallet'),
(36092,0,1416,0.2,0,1,0,1,1,'SI:7 Assassin - Rusty Hatchet'),
(36092,0,1417,0.4,0,1,0,1,1,'SI:7 Assassin - Beaten Battle Axe'),
(36092,0,1418,0.2,0,1,0,1,1,'SI:7 Assassin - Worn Leather Belt'),
(36092,0,1419,0.1,0,1,0,1,1,'SI:7 Assassin - Worn Leather Boots'),
(36092,0,1420,0.9,0,1,0,1,1,'SI:7 Assassin - Worn Leather Bracers'),
(36092,0,1422,0.3,0,1,0,1,1,'SI:7 Assassin - Worn Leather Gloves'),
(36092,0,1423,0.2,0,1,0,1,1,'SI:7 Assassin - Worn Leather Pants'),
(36092,0,1425,0.1,0,1,0,1,1,'SI:7 Assassin - Worn Leather Vest'),
(36092,0,1427,0.7,0,1,0,1,1,'SI:7 Assassin - Patchwork Shoes'),
(36092,0,1429,0.1,0,1,0,1,1,'SI:7 Assassin - Patchwork Cloak'),
(36092,0,1430,0.2,0,1,0,1,1,'SI:7 Assassin - Patchwork Gloves'),
(36092,0,1431,0.3,0,1,0,1,1,'SI:7 Assassin - Patchwork Pants'),
(36092,0,1433,0.1,0,1,0,1,1,'SI:7 Assassin - Patchwork Armor'),
(36092,0,2070,11.1,0,1,0,1,1,'SI:7 Assassin - Darnassian Bleu'),
(36092,0,2138,0.1,0,1,0,1,1,'SI:7 Assassin - Sharpened Letter Opener'),
(36092,0,2212,0.1,0,1,0,1,1,'SI:7 Assassin - Cracked Buckler'),
(36092,0,2213,1.6,0,1,0,1,1,'SI:7 Assassin - Worn Large Shield'),
(36092,0,2589,72.9,0,1,0,1,1,'SI:7 Assassin - Linen Cloth'),
(36092,0,2598,0.1,0,1,0,1,1,'SI:7 Assassin - Pattern: Red Linen Robe'),
(36092,0,2635,0.1,0,1,0,1,1,'SI:7 Assassin - Loose Chain Belt'),
(36092,0,2642,0.2,0,1,0,1,1,'SI:7 Assassin - Loose Chain Boots'),
(36092,0,2643,0.2,0,1,0,1,1,'SI:7 Assassin - Loose Chain Bracers'),
(36092,0,2646,0.7,0,1,0,1,1,'SI:7 Assassin - Loose Chain Pants'),
(36092,0,2648,0.1,0,1,0,1,1,'SI:7 Assassin - Loose Chain Vest'),
(36092,0,2773,0.3,0,1,0,1,1,'SI:7 Assassin - Cracked Shortbow'),
(36092,0,2774,0.9,0,1,0,1,1,'SI:7 Assassin - Rust-Covered Blunderbuss'),
(36092,0,3190,0.1,0,1,0,1,1,'SI:7 Assassin - Beatstick'),
(36092,0,3370,0.8,0,1,0,1,1,'SI:7 Assassin - Patchwork Belt'),
(36092,0,3373,0.2,0,1,0,1,1,'SI:7 Assassin - Patchwork Bracers'),
(36092,0,3609,0.05,0,1,0,1,1,'SI:7 Assassin - Plans: Copper Chain Vest'),
(36092,0,5571,0.1,0,1,0,1,1,'SI:7 Assassin - Small Black Pouch'),
(36092,0,5572,0.05,0,1,0,1,1,'SI:7 Assassin - Small Green Pouch'),
(36092,0,8177,0.8,0,1,0,1,1,'SI:7 Assassin - Practice Sword'),
(36092,0,8181,0.05,0,1,0,1,1,'SI:7 Assassin - Hunting Rifle'),
(36092,0,8182,0.2,0,1,0,1,1,'SI:7 Assassin - Pellet Rifle');
UPDATE `creature_template_difficulty` SET `LootID`=36092 WHERE `Entry`=36092 AND `DifficultyID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=36103 AND `QuestRequired`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(36103,0,118,5.7,0,1,0,1,1,'SI:7 Operative - Minor Healing Potion'),
(36103,0,159,2.9,0,1,0,1,1,'SI:7 Operative - Refreshing Spring Water'),
(36103,0,766,0.7,0,1,0,1,1,'SI:7 Operative - Flanged Mace'),
(36103,0,774,2.5,0,1,0,1,1,'SI:7 Operative - Malachite'),
(36103,0,805,0.1,0,1,0,1,1,'SI:7 Operative - Small Red Pouch'),
(36103,0,818,1.1,0,1,0,1,1,'SI:7 Operative - Tigerseye'),
(36103,0,1411,1.0,0,1,0,1,1,'SI:7 Operative - Withered Staff'),
(36103,0,1412,3.2,0,1,0,1,1,'SI:7 Operative - Crude Bastard Sword'),
(36103,0,1413,0.3,0,1,0,1,1,'SI:7 Operative - Feeble Sword'),
(36103,0,1414,0.1,0,1,0,1,1,'SI:7 Operative - Cracked Sledge'),
(36103,0,1415,0.5,0,1,0,1,1,'SI:7 Operative - Carpenter''s Mallet'),
(36103,0,1416,0.1,0,1,0,1,1,'SI:7 Operative - Rusty Hatchet'),
(36103,0,1417,0.8,0,1,0,1,1,'SI:7 Operative - Beaten Battle Axe'),
(36103,0,1419,0.7,0,1,0,1,1,'SI:7 Operative - Worn Leather Boots'),
(36103,0,1420,0.6,0,1,0,1,1,'SI:7 Operative - Worn Leather Bracers'),
(36103,0,1422,0.1,0,1,0,1,1,'SI:7 Operative - Worn Leather Gloves'),
(36103,0,1423,0.05,0,1,0,1,1,'SI:7 Operative - Worn Leather Pants'),
(36103,0,1425,0.7,0,1,0,1,1,'SI:7 Operative - Worn Leather Vest'),
(36103,0,1427,0.1,0,1,0,1,1,'SI:7 Operative - Patchwork Shoes'),
(36103,0,1429,0.1,0,1,0,1,1,'SI:7 Operative - Patchwork Cloak'),
(36103,0,1430,0.1,0,1,0,1,1,'SI:7 Operative - Patchwork Gloves'),
(36103,0,1431,3.1,0,1,0,1,1,'SI:7 Operative - Patchwork Pants'),
(36103,0,1433,0.1,0,1,0,1,1,'SI:7 Operative - Patchwork Armor'),
(36103,0,2070,9.9,0,1,0,1,1,'SI:7 Operative - Darnassian Bleu'),
(36103,0,2138,0.6,0,1,0,1,1,'SI:7 Operative - Sharpened Letter Opener'),
(36103,0,2212,0.05,0,1,0,1,1,'SI:7 Operative - Cracked Buckler'),
(36103,0,2213,1.6,0,1,0,1,1,'SI:7 Operative - Worn Large Shield'),
(36103,0,2589,51.8,0,1,0,1,1,'SI:7 Operative - Linen Cloth'),
(36103,0,2635,0.05,0,1,0,1,1,'SI:7 Operative - Loose Chain Belt'),
(36103,0,2642,0.8,0,1,0,1,1,'SI:7 Operative - Loose Chain Boots'),
(36103,0,2643,0.1,0,1,0,1,1,'SI:7 Operative - Loose Chain Bracers'),
(36103,0,2773,1.0,0,1,0,1,1,'SI:7 Operative - Cracked Shortbow'),
(36103,0,2774,0.1,0,1,0,1,1,'SI:7 Operative - Rust-Covered Blunderbuss'),
(36103,0,3373,0.2,0,1,0,1,1,'SI:7 Operative - Patchwork Bracers'),
(36103,0,3609,0.6,0,1,0,1,1,'SI:7 Operative - Plans: Copper Chain Vest'),
(36103,0,4560,0.05,0,1,0,1,1,'SI:7 Operative - Fine Scimitar'),
(36103,0,8177,0.1,0,1,0,1,1,'SI:7 Operative - Practice Sword'),
(36103,0,8182,0.1,0,1,0,1,1,'SI:7 Operative - Pellet Rifle');
DELETE FROM `pickpocketing_loot_template` WHERE `Entry`=36103;
INSERT INTO `pickpocketing_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(36103,0,118,13.6,0,1,0,1,1,'SI:7 Operative - Minor Healing Potion'),
(36103,0,774,4.5,0,1,0,1,1,'SI:7 Operative - Malachite'),
(36103,0,2070,9.1,0,1,0,1,1,'SI:7 Operative - Darnassian Bleu'),
(36103,0,4540,4.5,0,1,0,1,1,'SI:7 Operative - Tough Hunk of Bread'),
(36103,0,5363,31.8,0,1,0,1,1,'SI:7 Operative - Folded Handkerchief'),
(36103,0,6150,22.7,0,1,0,1,1,'SI:7 Operative - A Frayed Knot'),
(36103,0,49424,27.3,0,1,0,1,1,'SI:7 Operative - Gyrochoppa Keys');
UPDATE `creature_template_difficulty` SET `LootID`=36103, `PickPocketLootID`=36103 WHERE `Entry`=36103 AND `DifficultyID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=36129 AND `QuestRequired`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(36129,0,118,2.7,0,1,0,1,1,'Gyrochoppa Pilot - Minor Healing Potion'),
(36129,0,159,6.7,0,1,0,1,1,'Gyrochoppa Pilot - Refreshing Spring Water'),
(36129,0,766,13.3,0,1,0,1,1,'Gyrochoppa Pilot - Flanged Mace'),
(36129,0,774,2.0,0,1,0,1,1,'Gyrochoppa Pilot - Malachite'),
(36129,0,1416,1.3,0,1,0,1,1,'Gyrochoppa Pilot - Rusty Hatchet'),
(36129,0,1417,0.7,0,1,0,1,1,'Gyrochoppa Pilot - Beaten Battle Axe'),
(36129,0,1420,1.3,0,1,0,1,1,'Gyrochoppa Pilot - Worn Leather Bracers'),
(36129,0,2070,11.3,0,1,0,1,1,'Gyrochoppa Pilot - Darnassian Bleu'),
(36129,0,2138,0.7,0,1,0,1,1,'Gyrochoppa Pilot - Sharpened Letter Opener'),
(36129,0,2589,65.3,0,1,0,1,1,'Gyrochoppa Pilot - Linen Cloth'),
(36129,0,3370,0.7,0,1,0,1,1,'Gyrochoppa Pilot - Patchwork Belt'),
(36129,0,3373,1.3,0,1,0,1,1,'Gyrochoppa Pilot - Patchwork Bracers');
UPDATE `creature_template_difficulty` SET `LootID`=36129 WHERE `Entry`=36129 AND `DifficultyID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=36149 AND `QuestRequired`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(36149,0,118,0.5,0,1,0,1,1,'Alliance Sailor - Minor Healing Potion'),
(36149,0,159,3.9,0,1,0,1,1,'Alliance Sailor - Refreshing Spring Water'),
(36149,0,767,1.4,0,1,0,1,1,'Alliance Sailor - Long Bo Staff'),
(36149,0,774,5.7,0,1,0,1,1,'Alliance Sailor - Malachite'),
(36149,0,818,1.7,0,1,0,1,1,'Alliance Sailor - Tigerseye'),
(36149,0,1411,0.2,0,1,0,1,1,'Alliance Sailor - Withered Staff'),
(36149,0,1412,1.5,0,1,0,1,1,'Alliance Sailor - Crude Bastard Sword'),
(36149,0,1413,0.1,0,1,0,1,1,'Alliance Sailor - Feeble Sword'),
(36149,0,1414,0.1,0,1,0,1,1,'Alliance Sailor - Cracked Sledge'),
(36149,0,1415,1.5,0,1,0,1,1,'Alliance Sailor - Carpenter''s Mallet'),
(36149,0,1416,1.2,0,1,0,1,1,'Alliance Sailor - Rusty Hatchet'),
(36149,0,1417,0.1,0,1,0,1,1,'Alliance Sailor - Beaten Battle Axe'),
(36149,0,1418,1.2,0,1,0,1,1,'Alliance Sailor - Worn Leather Belt'),
(36149,0,1419,0.1,0,1,0,1,1,'Alliance Sailor - Worn Leather Boots'),
(36149,0,1420,0.2,0,1,0,1,1,'Alliance Sailor - Worn Leather Bracers'),
(36149,0,1422,0.1,0,1,0,1,1,'Alliance Sailor - Worn Leather Gloves'),
(36149,0,1423,0.1,0,1,0,1,1,'Alliance Sailor - Worn Leather Pants'),
(36149,0,1427,0.1,0,1,0,1,1,'Alliance Sailor - Patchwork Shoes'),
(36149,0,1429,5.6,0,1,0,1,1,'Alliance Sailor - Patchwork Cloak'),
(36149,0,1430,0.1,0,1,0,1,1,'Alliance Sailor - Patchwork Gloves'),
(36149,0,1431,0.2,0,1,0,1,1,'Alliance Sailor - Patchwork Pants'),
(36149,0,1433,5.6,0,1,0,1,1,'Alliance Sailor - Patchwork Armor'),
(36149,0,2070,4.5,0,1,0,1,1,'Alliance Sailor - Darnassian Bleu'),
(36149,0,2138,0.1,0,1,0,1,1,'Alliance Sailor - Sharpened Letter Opener'),
(36149,0,2212,0.1,0,1,0,1,1,'Alliance Sailor - Cracked Buckler'),
(36149,0,2213,3.0,0,1,0,1,1,'Alliance Sailor - Worn Large Shield'),
(36149,0,2589,62.4,0,1,0,1,1,'Alliance Sailor - Linen Cloth'),
(36149,0,2635,0.2,0,1,0,1,1,'Alliance Sailor - Loose Chain Belt'),
(36149,0,2642,0.2,0,1,0,1,1,'Alliance Sailor - Loose Chain Boots'),
(36149,0,2773,1.5,0,1,0,1,1,'Alliance Sailor - Cracked Shortbow'),
(36149,0,2774,0.1,0,1,0,1,1,'Alliance Sailor - Rust-Covered Blunderbuss'),
(36149,0,3189,0.1,0,1,0,1,1,'Alliance Sailor - Wood Chopper'),
(36149,0,3190,1.3,0,1,0,1,1,'Alliance Sailor - Beatstick'),
(36149,0,3370,0.1,0,1,0,1,1,'Alliance Sailor - Patchwork Belt'),
(36149,0,4560,1.5,0,1,0,1,1,'Alliance Sailor - Fine Scimitar'),
(36149,0,4563,0.1,0,1,0,1,1,'Alliance Sailor - Billy Club'),
(36149,0,5571,0.5,0,1,0,1,1,'Alliance Sailor - Small Black Pouch'),
(36149,0,8182,12.5,0,1,0,1,1,'Alliance Sailor - Pellet Rifle');
DELETE FROM `pickpocketing_loot_template` WHERE `Entry`=36149;
INSERT INTO `pickpocketing_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(36149,0,118,20.0,0,1,0,1,1,'Alliance Sailor - Minor Healing Potion'),
(36149,0,4536,20.0,0,1,0,1,1,'Alliance Sailor - Shiny Red Apple'),
(36149,0,4540,40.0,0,1,0,1,1,'Alliance Sailor - Tough Hunk of Bread'),
(36149,0,6150,40.0,0,1,0,1,1,'Alliance Sailor - A Frayed Knot');
UPDATE `creature_template_difficulty` SET `LootID`=36149, `PickPocketLootID`=36149 WHERE `Entry`=36149 AND `DifficultyID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=36153 AND `QuestRequired`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(36153,0,2070,1.3,0,1,0,1,1,'Alliance Captain - Darnassian Bleu'),
(36153,0,2589,98.1,0,1,0,1,1,'Alliance Captain - Linen Cloth');
UPDATE `creature_template_difficulty` SET `LootID`=36153 WHERE `Entry`=36153 AND `DifficultyID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=36346 AND `QuestRequired`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(36346,0,159,18.9,0,1,0,1,1,'SI:7 Operative - Refreshing Spring Water'),
(36346,0,828,18.9,0,1,0,1,1,'SI:7 Operative - Small Blue Pouch'),
(36346,0,1416,18.9,0,1,0,1,1,'SI:7 Operative - Rusty Hatchet'),
(36346,0,2589,62.2,0,1,0,1,1,'SI:7 Operative - Linen Cloth'),
(36346,0,2774,18.9,0,1,0,1,1,'SI:7 Operative - Rust-Covered Blunderbuss');
UPDATE `creature_template_difficulty` SET `LootID`=36346 WHERE `Entry`=36346 AND `DifficultyID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=36621 AND `QuestRequired`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(36621,0,118,0.3,0,1,0,1,1,'Alliance Wizard - Minor Healing Potion'),
(36621,0,159,1.0,0,1,0,1,1,'Alliance Wizard - Refreshing Spring Water'),
(36621,0,766,0.3,0,1,0,1,1,'Alliance Wizard - Flanged Mace'),
(36621,0,1416,19.6,0,1,0,1,1,'Alliance Wizard - Rusty Hatchet'),
(36621,0,1419,2.6,0,1,0,1,1,'Alliance Wizard - Worn Leather Boots'),
(36621,0,1420,0.3,0,1,0,1,1,'Alliance Wizard - Worn Leather Bracers'),
(36621,0,1423,0.3,0,1,0,1,1,'Alliance Wizard - Worn Leather Pants'),
(36621,0,1431,19.6,0,1,0,1,1,'Alliance Wizard - Patchwork Pants'),
(36621,0,1433,4.9,0,1,0,1,1,'Alliance Wizard - Patchwork Armor'),
(36621,0,2070,2.1,0,1,0,1,1,'Alliance Wizard - Darnassian Bleu'),
(36621,0,2589,69.1,0,1,0,1,1,'Alliance Wizard - Linen Cloth'),
(36621,0,2648,0.5,0,1,0,1,1,'Alliance Wizard - Loose Chain Vest'),
(36621,0,2774,0.5,0,1,0,1,1,'Alliance Wizard - Rust-Covered Blunderbuss'),
(36621,0,3190,0.3,0,1,0,1,1,'Alliance Wizard - Beatstick');
UPDATE `creature_template_difficulty` SET `LootID`=36621 WHERE `Entry`=36621 AND `DifficultyID`=0;
