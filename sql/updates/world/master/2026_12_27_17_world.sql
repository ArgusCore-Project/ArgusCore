-- Barbed Ray (54976): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Poisoned Barb (128407) on its victim, first after 9.4-10.7 s, every 15.0-16.0 s
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (54976) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (54976) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(54976,0,0,0,0,0,100,0,9400,10700,15000,16000,0,11,128407,0,0,2,0,0,0,'Barbed Ray - In Combat - Cast ''Poisoned Barb''');
