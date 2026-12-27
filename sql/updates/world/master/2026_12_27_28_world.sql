-- Darkened Terror (56008): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Backhanded Swipes (128424) on its victim, first after 3.5-7.4 s, every 9.7-11.0 s
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (56008) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (56008) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(56008,0,0,0,0,0,100,0,3500,7400,9700,11000,0,11,128424,0,0,2,0,0,0,'Darkened Terror - In Combat - Cast ''Backhanded Swipes''');
