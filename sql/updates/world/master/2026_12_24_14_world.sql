-- Teraptor Hatchling (36740) had no loot, no skinning loot and no abilities. Retail: it opens with Rushing Charge (6268).
-- Drop and skinning chances from a retail drop table.
UPDATE `creature_template_difficulty` SET `LootID`=36740, `SkinLootID`=36740 WHERE `Entry`=36740;
DELETE FROM `creature_loot_template` WHERE `Entry`=36740;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(36740,0,4877,69.08,0,1,0,1,1,'Stone Arrowhead'),
(36740,0,4878,29.296,0,1,0,1,1,'Broken Bloodstained Bow'),
(36740,0,67257,3.221,0,1,0,1,1,'Kaja''mite Powder'),
(36740,0,67256,2.733,0,1,0,1,1,'Kaja''mite Dust'),
(36740,0,67252,2.084,0,1,0,1,1,'Kaja''mite Flakes'),
(36740,0,774,1.61,0,1,0,1,1,'Malachite'),
(36740,0,805,0.447,0,1,0,1,1,'Small Red Pouch'),
(36740,0,4496,0.257,0,1,0,1,1,'Small Brown Pouch'),
(36740,0,5572,0.041,0,1,0,1,1,'Small Green Pouch'),
(36740,0,828,0.027,0,1,0,1,1,'Small Blue Pouch'),
(36740,0,2598,0.027,0,1,0,1,1,'Pattern: Red Linen Robe');
DELETE FROM `skinning_loot_template` WHERE `Entry`=36740;
INSERT INTO `skinning_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(36740,0,2318,57.143,0,1,1,1,3,'Light Leather'),
(36740,0,2934,42.857,0,1,1,1,4,'Ruined Leather Scraps');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=36740 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=36740 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`comment`) VALUES
(36740,0,0,0,4,0,100,0,0,0,0,0,11,6268,0,0,0,2,'Teraptor Hatchling - On Aggro - Cast Rushing Charge'),
(36740,0,1,0,9,0,100,0,8,25,10000,15000,11,6268,0,0,0,2,'Teraptor Hatchling - Within 8-25 yards of its target - Cast Rushing Charge');
