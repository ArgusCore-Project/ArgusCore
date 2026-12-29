-- Glinting Sand (222684) had no loot table for its loot id 49255.
-- Reconstructed from public drop data, not sniffed: 3 Timeless Coin
-- (currency 777) on every loot. The 4% drop of Rolo's Riddle (item 102225)
-- is left out because that item has no ItemSparse row in the 7.3.5 client
-- data, so the core cannot create it.
DELETE FROM `gameobject_loot_template` WHERE `Entry` = 49255;
INSERT INTO `gameobject_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(49255, 2, 777, 100, 0, 1, 0, 3, 3, 'Glinting Sand - Timeless Coin');
