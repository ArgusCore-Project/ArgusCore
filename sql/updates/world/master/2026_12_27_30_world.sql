-- Water Pincer (60411): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Phlogiston (128448) on its victim, first after 2.2-3.4 s, every 4.8-6.1 s
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (60411) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (60411) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(60411,0,0,0,0,0,100,0,2200,3400,4800,6100,0,11,128448,0,0,2,0,0,0,'Water Pincer - In Combat - Cast ''Phlogiston''');
