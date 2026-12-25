-- Outland: pickpocket loot for 18 creatures that had none; every item exists in 7.3.5.
DELETE FROM `pickpocketing_loot_template` WHERE `Entry` IN (16847,16905,16977,17057,18974,19174,19442,19457,21189,22018,22143,22144,22148,22821,22822,23022,23188,38030);
INSERT INTO `pickpocketing_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(16847,0,3928,6,0,1,0,1,1,'Debilitated Mag''har Grunt - Superior Healing Potion'),
(16847,0,5428,40,0,1,0,1,1,'Debilitated Mag''har Grunt - An Exotic Cookbook'),
(16847,0,8950,11,0,1,0,1,1,'Debilitated Mag''har Grunt - Homemade Cherry Pie'),
(16847,0,8952,18,0,1,0,1,1,'Debilitated Mag''har Grunt - Roasted Quail'),
(16847,0,16885,33,0,1,0,1,1,'Debilitated Mag''har Grunt - Heavy Junkbox'),
(16847,0,22829,1,0,1,0,1,1,'Debilitated Mag''har Grunt - Super Healing Potion'),
(16847,0,27855,1,0,1,0,1,1,'Debilitated Mag''har Grunt - Mag''har Grainbread'),
(16905,0,3419,33.94,0,1,0,1,1,'Unyielding Sorcerer - Red Rose'),
(16905,0,3928,9.7,0,1,0,1,1,'Unyielding Sorcerer - Superior Healing Potion'),
(16905,0,7910,0.61,0,1,0,1,1,'Unyielding Sorcerer - Star Ruby'),
(16905,0,8948,32.73,0,1,0,1,1,'Unyielding Sorcerer - Dried King Bolete'),
(16905,0,16885,40,0,1,0,1,1,'Unyielding Sorcerer - Heavy Junkbox'),
(16977,0,22829,10,0,1,0,1,1,'Arch Mage Xintor - Super Healing Potion'),
(16977,0,27859,60,0,1,0,1,1,'Arch Mage Xintor - Zangar Caps'),
(16977,0,29569,40,0,1,0,1,1,'Arch Mage Xintor - Strong Junkbox'),
(16977,0,29575,10,0,1,0,1,1,'Arch Mage Xintor - A Jack-o''-Lantern'),
(17057,0,22829,36.36,0,1,0,1,1,'Blacktalon the Savage - Super Healing Potion'),
(17057,0,29569,54.55,0,1,0,1,1,'Blacktalon the Savage - Strong Junkbox'),
(17057,0,29572,27.27,0,1,0,1,1,'Blacktalon the Savage - Aboriginal Carvings'),
(17057,0,30610,9.09,0,1,0,1,1,'Blacktalon the Savage - Smoked Black Bear Meat'),
(18974,0,27854,9.09,0,1,0,1,1,'Z''kral - Smoked Talbuk Venison'),
(18974,0,27855,9.09,0,1,0,1,1,'Z''kral - Mag''har Grainbread'),
(18974,0,29569,27.27,0,1,0,1,1,'Z''kral - Strong Junkbox'),
(18974,0,29570,54.55,0,1,0,1,1,'Z''kral - A Gnome Effigy'),
(19174,0,29569,46.67,0,1,0,1,1,'Chieftain Mummaki - Strong Junkbox'),
(19174,0,29572,53.33,0,1,0,1,1,'Chieftain Mummaki - Aboriginal Carvings'),
(19174,0,30610,20,0,1,0,1,1,'Chieftain Mummaki - Smoked Black Bear Meat'),
(19442,0,5428,21.43,0,1,0,1,1,'Worg Master Kruush - An Exotic Cookbook'),
(19442,0,8950,7.14,0,1,0,1,1,'Worg Master Kruush - Homemade Cherry Pie'),
(19442,0,8952,14.29,0,1,0,1,1,'Worg Master Kruush - Roasted Quail'),
(19442,0,16885,57.14,0,1,0,1,1,'Worg Master Kruush - Heavy Junkbox'),
(19457,0,22829,10,0,1,0,1,1,'Grillok "Darkeye" - Super Healing Potion'),
(19457,0,27859,40,0,1,0,1,1,'Grillok "Darkeye" - Zangar Caps'),
(19457,0,29569,40,0,1,0,1,1,'Grillok "Darkeye" - Strong Junkbox'),
(19457,0,29575,30,0,1,0,1,1,'Grillok "Darkeye" - A Jack-o''-Lantern'),
(21189,0,8952,34.29,0,1,0,1,1,'Crystal Flayer - Roasted Quail'),
(21189,0,22829,2.86,0,1,0,1,1,'Crystal Flayer - Super Healing Potion'),
(21189,0,29569,20,0,1,0,1,1,'Crystal Flayer - Strong Junkbox'),
(21189,0,29572,48.57,0,1,0,1,1,'Crystal Flayer - Aboriginal Carvings'),
(22018,0,22829,20,0,1,0,1,1,'Eclipsion Cavalier - Super Healing Potion'),
(22018,0,27855,10,0,1,0,1,1,'Eclipsion Cavalier - Mag''har Grainbread'),
(22018,0,27856,10,0,1,0,1,1,'Eclipsion Cavalier - Skethyl Berries'),
(22018,0,29569,35,0,1,0,1,1,'Eclipsion Cavalier - Strong Junkbox'),
(22018,0,29571,25,0,1,0,1,1,'Eclipsion Cavalier - A Steamy Romance Novel'),
(22018,0,30458,10,0,1,0,1,1,'Eclipsion Cavalier - Stromgarde Muenster'),
(22143,0,22829,12.73,0,1,0,1,1,'Gordunni Back-Breaker - Super Healing Potion'),
(22143,0,27854,23.64,0,1,0,1,1,'Gordunni Back-Breaker - Smoked Talbuk Venison'),
(22143,0,27855,5.45,0,1,0,1,1,'Gordunni Back-Breaker - Mag''har Grainbread'),
(22143,0,29569,41.82,0,1,0,1,1,'Gordunni Back-Breaker - Strong Junkbox'),
(22143,0,29570,27.27,0,1,0,1,1,'Gordunni Back-Breaker - A Gnome Effigy'),
(22144,0,22829,13.04,0,1,0,1,1,'Gordunni Elementalist - Super Healing Potion'),
(22144,0,27854,13.04,0,1,0,1,1,'Gordunni Elementalist - Smoked Talbuk Venison'),
(22144,0,27855,10.87,0,1,0,1,1,'Gordunni Elementalist - Mag''har Grainbread'),
(22144,0,29569,41.3,0,1,0,1,1,'Gordunni Elementalist - Strong Junkbox'),
(22144,0,29570,36.96,0,1,0,1,1,'Gordunni Elementalist - A Gnome Effigy'),
(22148,0,22829,9.09,0,1,0,1,1,'Gordunni Head-Splitter - Super Healing Potion'),
(22148,0,23436,6.06,0,1,0,1,1,'Gordunni Head-Splitter - Living Ruby'),
(22148,0,27854,15.15,0,1,0,1,1,'Gordunni Head-Splitter - Smoked Talbuk Venison'),
(22148,0,27855,3.03,0,1,0,1,1,'Gordunni Head-Splitter - Mag''har Grainbread'),
(22148,0,29569,51.52,0,1,0,1,1,'Gordunni Head-Splitter - Strong Junkbox'),
(22148,0,29570,15.15,0,1,0,1,1,'Gordunni Head-Splitter - A Gnome Effigy'),
(22821,0,22829,14.29,0,1,0,1,1,'Ethereum Avenger - Super Healing Potion'),
(22821,0,23438,1.43,0,1,0,1,1,'Ethereum Avenger - Star of Elune'),
(22821,0,23439,1.43,0,1,0,1,1,'Ethereum Avenger - Noble Topaz'),
(22821,0,27855,7.14,0,1,0,1,1,'Ethereum Avenger - Mag''har Grainbread'),
(22821,0,27856,8.57,0,1,0,1,1,'Ethereum Avenger - Skethyl Berries'),
(22821,0,29569,27.14,0,1,0,1,1,'Ethereum Avenger - Strong Junkbox'),
(22821,0,29571,30,0,1,0,1,1,'Ethereum Avenger - A Steamy Romance Novel'),
(22821,0,30458,18.57,0,1,0,1,1,'Ethereum Avenger - Stromgarde Muenster'),
(22822,0,22829,16.67,0,1,0,1,1,'Ethereum Nullifier - Super Healing Potion'),
(22822,0,27855,8.33,0,1,0,1,1,'Ethereum Nullifier - Mag''har Grainbread'),
(22822,0,27856,11.11,0,1,0,1,1,'Ethereum Nullifier - Skethyl Berries'),
(22822,0,29569,41.67,0,1,0,1,1,'Ethereum Nullifier - Strong Junkbox'),
(22822,0,29571,25,0,1,0,1,1,'Ethereum Nullifier - A Steamy Romance Novel'),
(22822,0,30458,11.11,0,1,0,1,1,'Ethereum Nullifier - Stromgarde Muenster'),
(23022,0,27854,16.67,0,1,0,1,1,'Gordunni Soulreaper - Smoked Talbuk Venison'),
(23022,0,27855,16.67,0,1,0,1,1,'Gordunni Soulreaper - Mag''har Grainbread'),
(23022,0,29569,16.67,0,1,0,1,1,'Gordunni Soulreaper - Strong Junkbox'),
(23022,0,29570,66.67,0,1,0,1,1,'Gordunni Soulreaper - A Gnome Effigy'),
(23188,0,27855,20,0,1,0,1,1,'Dragonmaw Transporter - Mag''har Grainbread'),
(23188,0,29569,40,0,1,0,1,1,'Dragonmaw Transporter - Strong Junkbox'),
(23188,0,29570,80,0,1,0,1,1,'Dragonmaw Transporter - A Gnome Effigy'),
(38030,0,22829,5.56,0,1,0,1,1,'Crown Underling - Super Healing Potion'),
(38030,0,23441,5.56,0,1,0,1,1,'Crown Underling - Nightseye'),
(38030,0,27859,27.78,0,1,0,1,1,'Crown Underling - Zangar Caps'),
(38030,0,29569,44.44,0,1,0,1,1,'Crown Underling - Strong Junkbox'),
(38030,0,29575,33.33,0,1,0,1,1,'Crown Underling - A Jack-o''-Lantern');
UPDATE `creature_template_difficulty` SET `PickPocketLootID`=16847 WHERE `Entry`=16847 AND `DifficultyID`=0 AND `PickPocketLootID`=0; -- Debilitated Mag'har Grunt
UPDATE `creature_template_difficulty` SET `PickPocketLootID`=16905 WHERE `Entry`=16905 AND `DifficultyID`=0 AND `PickPocketLootID`=0; -- Unyielding Sorcerer
UPDATE `creature_template_difficulty` SET `PickPocketLootID`=16977 WHERE `Entry`=16977 AND `DifficultyID`=0 AND `PickPocketLootID`=0; -- Arch Mage Xintor
UPDATE `creature_template_difficulty` SET `PickPocketLootID`=17057 WHERE `Entry`=17057 AND `DifficultyID`=0 AND `PickPocketLootID`=0; -- Blacktalon the Savage
UPDATE `creature_template_difficulty` SET `PickPocketLootID`=18974 WHERE `Entry`=18974 AND `DifficultyID`=0 AND `PickPocketLootID`=0; -- Z'kral
UPDATE `creature_template_difficulty` SET `PickPocketLootID`=19174 WHERE `Entry`=19174 AND `DifficultyID`=0 AND `PickPocketLootID`=0; -- Chieftain Mummaki
UPDATE `creature_template_difficulty` SET `PickPocketLootID`=19442 WHERE `Entry`=19442 AND `DifficultyID`=0 AND `PickPocketLootID`=0; -- Worg Master Kruush
UPDATE `creature_template_difficulty` SET `PickPocketLootID`=19457 WHERE `Entry`=19457 AND `DifficultyID`=0 AND `PickPocketLootID`=0; -- Grillok "Darkeye"
UPDATE `creature_template_difficulty` SET `PickPocketLootID`=21189 WHERE `Entry`=21189 AND `DifficultyID`=0 AND `PickPocketLootID`=0; -- Crystal Flayer
UPDATE `creature_template_difficulty` SET `PickPocketLootID`=22018 WHERE `Entry`=22018 AND `DifficultyID`=0 AND `PickPocketLootID`=0; -- Eclipsion Cavalier
UPDATE `creature_template_difficulty` SET `PickPocketLootID`=22143 WHERE `Entry`=22143 AND `DifficultyID`=0 AND `PickPocketLootID`=0; -- Gordunni Back-Breaker
UPDATE `creature_template_difficulty` SET `PickPocketLootID`=22144 WHERE `Entry`=22144 AND `DifficultyID`=0 AND `PickPocketLootID`=0; -- Gordunni Elementalist
UPDATE `creature_template_difficulty` SET `PickPocketLootID`=22148 WHERE `Entry`=22148 AND `DifficultyID`=0 AND `PickPocketLootID`=0; -- Gordunni Head-Splitter
UPDATE `creature_template_difficulty` SET `PickPocketLootID`=22821 WHERE `Entry`=22821 AND `DifficultyID`=0 AND `PickPocketLootID`=0; -- Ethereum Avenger
UPDATE `creature_template_difficulty` SET `PickPocketLootID`=22822 WHERE `Entry`=22822 AND `DifficultyID`=0 AND `PickPocketLootID`=0; -- Ethereum Nullifier
UPDATE `creature_template_difficulty` SET `PickPocketLootID`=23022 WHERE `Entry`=23022 AND `DifficultyID`=0 AND `PickPocketLootID`=0; -- Gordunni Soulreaper
UPDATE `creature_template_difficulty` SET `PickPocketLootID`=23188 WHERE `Entry`=23188 AND `DifficultyID`=0 AND `PickPocketLootID`=0; -- Dragonmaw Transporter
UPDATE `creature_template_difficulty` SET `PickPocketLootID`=38030 WHERE `Entry`=38030 AND `DifficultyID`=0 AND `PickPocketLootID`=0; -- Crown Underling
