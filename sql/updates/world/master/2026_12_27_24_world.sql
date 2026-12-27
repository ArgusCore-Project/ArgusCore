-- Fe-Feng Firethief (57466): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Set Ablaze (109098) on its victim, first after 4.9-8.2 s, every 20.0-21.0 s
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (57466) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (57466) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(57466,0,0,0,0,0,100,0,4900,8200,20000,21000,0,11,109098,0,0,2,0,0,0,'Fe-Feng Firethief - In Combat - Cast ''Set Ablaze''');
