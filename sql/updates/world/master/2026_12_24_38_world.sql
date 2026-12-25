-- Lost Isles sea creatures: drops, skinning, herb gathering and pickpocketing as a user-supplied list of the zone gives them (the chances
-- are the list's, under 0.1% taken as 0.05%). Quest items the DB already drops for players on the quest keep their own chance.
DELETE FROM `creature_loot_template` WHERE `Entry`=33420 AND `QuestRequired`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(33420,0,766,0.2,0,1,0,1,1,'Strange Tentacle - Flanged Mace'),
(33420,0,767,0.2,0,1,0,1,1,'Strange Tentacle - Long Bo Staff'),
(33420,0,1411,0.2,0,1,0,1,1,'Strange Tentacle - Withered Staff'),
(33420,0,1427,0.2,0,1,0,1,1,'Strange Tentacle - Patchwork Shoes'),
(33420,0,2213,3.2,0,1,0,1,1,'Strange Tentacle - Worn Large Shield'),
(33420,0,2635,3.5,0,1,0,1,1,'Strange Tentacle - Loose Chain Belt'),
(33420,0,2773,2.8,0,1,0,1,1,'Strange Tentacle - Cracked Shortbow'),
(33420,0,3370,0.5,0,1,0,1,1,'Strange Tentacle - Patchwork Belt'),
(33420,0,4560,0.3,0,1,0,1,1,'Strange Tentacle - Fine Scimitar'),
(33420,0,55974,5.2,0,1,0,1,1,'Strange Tentacle - Inert Elemental Particle'),
(33420,0,55983,90.3,0,1,0,1,1,'Strange Tentacle - Inert Elemental Scintilla');
DELETE FROM `skinning_loot_template` WHERE `Entry`=33420;
INSERT INTO `skinning_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(33420,0,765,27.3,0,1,0,1,1,'Strange Tentacle - Silverleaf'),
(33420,0,785,19.7,0,1,0,1,1,'Strange Tentacle - Mageroyal'),
(33420,0,2447,31.3,0,1,0,1,1,'Strange Tentacle - Peacebloom'),
(33420,0,2449,21.7,0,1,0,1,1,'Strange Tentacle - Earthroot');
UPDATE `creature_template_difficulty` SET `LootID`=33420, `SkinLootID`=33420 WHERE `Entry`=33420 AND `DifficultyID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=34763 AND `QuestRequired`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(34763,0,49626,39.2,0,1,0,1,1,'Daggertooth Shark - Dented Fish Scale'),
(34763,0,49627,56.7,0,1,0,1,1,'Daggertooth Shark - Broken Fishbones');
UPDATE `creature_template_difficulty` SET `LootID`=34763 WHERE `Entry`=34763 AND `DifficultyID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=36681 AND `QuestRequired`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(36681,0,766,0.3,0,1,0,1,1,'Ravenous Lurker - Flanged Mace'),
(36681,0,768,0.05,0,1,0,1,1,'Ravenous Lurker - Lumberjack Axe'),
(36681,0,828,0.4,0,1,0,1,1,'Ravenous Lurker - Small Blue Pouch'),
(36681,0,2406,0.5,0,1,0,1,1,'Ravenous Lurker - Pattern: Fine Leather Boots'),
(36681,0,3189,0.1,0,1,0,1,1,'Ravenous Lurker - Wood Chopper'),
(36681,0,3609,0.4,0,1,0,1,1,'Ravenous Lurker - Plans: Copper Chain Vest'),
(36681,0,4496,0.05,0,1,0,1,1,'Ravenous Lurker - Small Brown Pouch'),
(36681,0,4561,0.05,0,1,0,1,1,'Ravenous Lurker - Scalping Tomahawk'),
(36681,0,4565,0.05,0,1,0,1,1,'Ravenous Lurker - Simple Dagger'),
(36681,0,5571,0.05,0,1,0,1,1,'Ravenous Lurker - Small Black Pouch'),
(36681,0,8177,0.1,0,1,0,1,1,'Ravenous Lurker - Practice Sword'),
(36681,0,8181,0.05,0,1,0,1,1,'Ravenous Lurker - Hunting Rifle'),
(36681,0,8182,0.1,0,1,0,1,1,'Ravenous Lurker - Pellet Rifle'),
(36681,0,49626,66.6,0,1,0,1,1,'Ravenous Lurker - Dented Fish Scale'),
(36681,0,49627,27.2,0,1,0,1,1,'Ravenous Lurker - Broken Fishbones');
DELETE FROM `skinning_loot_template` WHERE `Entry`=36681;
INSERT INTO `skinning_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(36681,0,2318,25.4,0,1,0,1,1,'Ravenous Lurker - Light Leather'),
(36681,0,2934,74.6,0,1,0,1,1,'Ravenous Lurker - Ruined Leather Scraps');
UPDATE `creature_template_difficulty` SET `LootID`=36681, `SkinLootID`=36681 WHERE `Entry`=36681 AND `DifficultyID`=0;
