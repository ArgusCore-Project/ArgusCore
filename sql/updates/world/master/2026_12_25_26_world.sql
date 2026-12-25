-- Outland: skinning loot for 5 creatures that had none; every item exists in 7.3.5. Each skin gives one item (group 1).
DELETE FROM `skinning_loot_template` WHERE `Entry` IN (20520,20775,21387,22072);
INSERT INTO `skinning_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(20520,0,21887,24.65,0,1,1,1,1,'Ethereum Prisoner - Knothide Leather'),
(20520,0,25649,30.63,0,1,1,2,3,'Ethereum Prisoner - Knothide Leather Scraps'),
(20520,0,25699,22.54,0,1,1,1,1,'Ethereum Prisoner - Crystal Infused Leather'),
(20520,0,25700,22.18,0,1,1,1,1,'Ethereum Prisoner - Fel Scales'),
(20775,0,21887,79.17,0,1,1,1,1,'Markaru - Knothide Leather'),
(20775,0,25649,20.83,0,1,1,2,3,'Markaru - Knothide Leather Scraps'),
(21387,0,21887,81.61,0,1,1,1,1,'Wyrmcult Blackwhelp - Knothide Leather'),
(21387,0,25649,18.39,0,1,1,2,3,'Wyrmcult Blackwhelp - Knothide Leather Scraps'),
(22072,0,21887,91.3,0,1,1,1,1,'Shadowsworn Drakonid - Knothide Leather'),
(22072,0,25649,8.7,0,1,1,2,2,'Shadowsworn Drakonid - Knothide Leather Scraps'),
(22072,0,35229,4.35,0,1,0,1,1,'Shadowsworn Drakonid - Nether Residue');
UPDATE `creature_template_difficulty` SET `SkinLootID`=20520 WHERE `Entry`=20520 AND `DifficultyID`=0 AND `SkinLootID`=0; -- Ethereum Prisoner
UPDATE `creature_template_difficulty` SET `SkinLootID`=20775 WHERE `Entry`=20775 AND `DifficultyID`=0 AND `SkinLootID`=0; -- Markaru
UPDATE `creature_template_difficulty` SET `SkinLootID`=21387 WHERE `Entry`=21387 AND `DifficultyID`=0 AND `SkinLootID`=0; -- Wyrmcult Blackwhelp
UPDATE `creature_template_difficulty` SET `SkinLootID`=80101 WHERE `Entry`=22054 AND `DifficultyID`=0 AND `SkinLootID`=0; -- Behemothon, King of the Colossi
UPDATE `creature_template_difficulty` SET `SkinLootID`=22072 WHERE `Entry`=22072 AND `DifficultyID`=0 AND `SkinLootID`=0; -- Shadowsworn Drakonid
