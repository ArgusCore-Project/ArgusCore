-- Northrend: skinning loot for 4 creatures that had none; every item exists in 7.3.5.
DELETE FROM `skinning_loot_template` WHERE `Entry` IN (29380);
INSERT INTO `skinning_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(29380,0,39681,4,0,1,1,2,4,'Stormforged War Golem - Handful of Cobalt Bolts'),
(29380,0,39682,0.5,0,1,1,1,1,'Stormforged War Golem - Overcharged Capacitor'),
(29380,0,39690,9,0,1,1,1,3,'Stormforged War Golem - Volatile Blasting Trigger'),
(29380,0,41337,44,0,1,1,1,3,'Stormforged War Golem - Whizzed-Out Gizmo'),
(29380,0,41338,42,0,1,1,1,3,'Stormforged War Golem - Sprung Whirlygig'),
(29380,0,49050,0.5,0,1,1,1,1,'Stormforged War Golem - Schematic: Jeeves');
UPDATE `creature_template_difficulty` SET `SkinLootID`=80007 WHERE `Entry`=23874 AND `DifficultyID`=0 AND `SkinLootID`=0; -- Thornvine Creeper
UPDATE `creature_template_difficulty` SET `SkinLootID`=80103 WHERE `Entry`=24316 AND `DifficultyID`=0 AND `SkinLootID`=0; -- Iron Rune Sentinel
UPDATE `creature_template_difficulty` SET `SkinLootID`=29380 WHERE `Entry`=29380 AND `DifficultyID`=0 AND `SkinLootID`=0; -- Stormforged War Golem
UPDATE `creature_template_difficulty` SET `SkinLootID`=70210 WHERE `Entry`=31393 AND `DifficultyID`=0 AND `SkinLootID`=0; -- Crystal Wyrm
