-- Darkened Horror (56007): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Shadow Geyser (128417) on its victim, first after 8.1-12.5 s, every 13.0-14.0 s
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (56007) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (56007) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(56007,0,0,0,0,0,100,0,8100,12500,13000,14000,0,11,128417,0,0,2,0,0,0,'Darkened Horror - In Combat - Cast ''Shadow Geyser''');
