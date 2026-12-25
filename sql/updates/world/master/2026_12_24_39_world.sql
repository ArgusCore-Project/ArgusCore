-- Lost Isles monkeys, pygmies, jungle beasts and turtles: drops, skinning, herb gathering and pickpocketing as a user-supplied list of the zone gives them (the chances
-- are the list's, under 0.1% taken as 0.05%). Quest items the DB already drops for players on the quest keep their own chance.
DELETE FROM `creature_loot_template` WHERE `Entry`=34699 AND `QuestRequired`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(34699,0,54619,24.8,0,1,0,1,1,'Bomb-Throwing Monkey - Banana Peel'),
(34699,0,54620,65.4,0,1,0,1,1,'Bomb-Throwing Monkey - Empty Banana Kaja''Cola Bottle'),
(34699,0,54621,4.5,0,1,0,1,1,'Bomb-Throwing Monkey - Crushed Fez'),
(34699,0,67252,1.8,0,1,0,1,1,'Bomb-Throwing Monkey - Kaja''mite Flakes'),
(34699,0,67256,1.0,0,1,0,1,1,'Bomb-Throwing Monkey - Kaja''mite Dust'),
(34699,0,67257,1.3,0,1,0,1,1,'Bomb-Throwing Monkey - Kaja''mite Powder');
DELETE FROM `skinning_loot_template` WHERE `Entry`=34699;
INSERT INTO `skinning_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(34699,0,2318,33.3,0,1,0,1,1,'Bomb-Throwing Monkey - Light Leather'),
(34699,0,2934,66.7,0,1,0,1,1,'Bomb-Throwing Monkey - Ruined Leather Scraps');
UPDATE `creature_template_difficulty` SET `LootID`=34699, `SkinLootID`=34699 WHERE `Entry`=34699 AND `DifficultyID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=35812 AND `QuestRequired`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(35812,0,828,0.05,0,1,0,1,1,'Smart Mining Monkey - Small Blue Pouch'),
(35812,0,4408,0.05,0,1,0,1,1,'Smart Mining Monkey - Schematic: Mechanical Squirrel Box'),
(35812,0,5571,0.05,0,1,0,1,1,'Smart Mining Monkey - Small Black Pouch'),
(35812,0,5572,0.05,0,1,0,1,1,'Smart Mining Monkey - Small Green Pouch'),
(35812,0,54619,29.2,0,1,0,1,1,'Smart Mining Monkey - Banana Peel'),
(35812,0,54620,59.9,0,1,0,1,1,'Smart Mining Monkey - Empty Banana Kaja''Cola Bottle'),
(35812,0,54621,10.0,0,1,0,1,1,'Smart Mining Monkey - Crushed Fez'),
(35812,0,67252,1.0,0,1,0,1,1,'Smart Mining Monkey - Kaja''mite Flakes'),
(35812,0,67256,1.5,0,1,0,1,1,'Smart Mining Monkey - Kaja''mite Dust'),
(35812,0,67257,3.7,0,1,0,1,1,'Smart Mining Monkey - Kaja''mite Powder');
UPDATE `creature_template_difficulty` SET `LootID`=35812 WHERE `Entry`=35812 AND `DifficultyID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=35838 AND `QuestRequired`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(35838,0,118,4.3,0,1,0,1,1,'Pygmy Witchdoctor - Minor Healing Potion'),
(35838,0,159,6.9,0,1,0,1,1,'Pygmy Witchdoctor - Refreshing Spring Water'),
(35838,0,1412,1.7,0,1,0,1,1,'Pygmy Witchdoctor - Crude Bastard Sword'),
(35838,0,1414,0.9,0,1,0,1,1,'Pygmy Witchdoctor - Cracked Sledge'),
(35838,0,1415,0.9,0,1,0,1,1,'Pygmy Witchdoctor - Carpenter''s Mallet'),
(35838,0,1417,1.7,0,1,0,1,1,'Pygmy Witchdoctor - Beaten Battle Axe'),
(35838,0,1418,2.6,0,1,0,1,1,'Pygmy Witchdoctor - Worn Leather Belt'),
(35838,0,1419,2.6,0,1,0,1,1,'Pygmy Witchdoctor - Worn Leather Boots'),
(35838,0,1425,0.9,0,1,0,1,1,'Pygmy Witchdoctor - Worn Leather Vest'),
(35838,0,1431,0.9,0,1,0,1,1,'Pygmy Witchdoctor - Patchwork Pants'),
(35838,0,2213,1.7,0,1,0,1,1,'Pygmy Witchdoctor - Worn Large Shield'),
(35838,0,2598,0.9,0,1,0,1,1,'Pygmy Witchdoctor - Pattern: Red Linen Robe'),
(35838,0,2643,13.8,0,1,0,1,1,'Pygmy Witchdoctor - Loose Chain Bracers'),
(35838,0,2648,1.7,0,1,0,1,1,'Pygmy Witchdoctor - Loose Chain Vest'),
(35838,0,2773,19.8,0,1,0,1,1,'Pygmy Witchdoctor - Cracked Shortbow'),
(35838,0,2774,15.5,0,1,0,1,1,'Pygmy Witchdoctor - Rust-Covered Blunderbuss'),
(35838,0,4536,12.1,0,1,0,1,1,'Pygmy Witchdoctor - Shiny Red Apple');
UPDATE `creature_template_difficulty` SET `LootID`=35838 WHERE `Entry`=35838 AND `DifficultyID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=35904 AND `QuestRequired`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(35904,0,4813,31.6,0,1,0,1,1,'Jungle Cat - Small Leather Collar'),
(35904,0,4814,67.5,0,1,0,1,1,'Jungle Cat - Discolored Fang');
DELETE FROM `skinning_loot_template` WHERE `Entry`=35904;
INSERT INTO `skinning_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(35904,0,2318,45.5,0,1,0,1,1,'Jungle Cat - Light Leather'),
(35904,0,2934,54.5,0,1,0,1,1,'Jungle Cat - Ruined Leather Scraps');
UPDATE `creature_template_difficulty` SET `LootID`=35904, `SkinLootID`=35904 WHERE `Entry`=35904 AND `DifficultyID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=36719 AND `QuestRequired`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(36719,0,4877,33.8,0,1,0,1,1,'Pterrordax Scavenger - Stone Arrowhead'),
(36719,0,4878,66.2,0,1,0,1,1,'Pterrordax Scavenger - Broken Bloodstained Bow'),
(36719,0,67252,23.1,0,1,0,1,1,'Pterrordax Scavenger - Kaja''mite Flakes');
UPDATE `creature_template_difficulty` SET `LootID`=36719 WHERE `Entry`=36719 AND `DifficultyID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=36732 AND `QuestRequired`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(36732,0,49624,96.2,0,1,0,1,1,'Ancient Island Turtle - Tiny Scaly Tail'),
(36732,0,54625,1.3,0,1,0,1,1,'Ancient Island Turtle - Twitchy Scaly Tail');
DELETE FROM `skinning_loot_template` WHERE `Entry`=36732;
INSERT INTO `skinning_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(36732,0,2934,100.0,0,1,0,1,1,'Ancient Island Turtle - Ruined Leather Scraps');
UPDATE `creature_template_difficulty` SET `LootID`=36732, `SkinLootID`=36732 WHERE `Entry`=36732 AND `DifficultyID`=0;
