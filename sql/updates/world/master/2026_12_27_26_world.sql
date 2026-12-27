-- Pei-Wu Tiger (55946): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Tiger Pounce (128272) on its victim, first after 3.2-11.7 s, every 15.0-20.0 s (repeat time reconstructed: not seen twice in one fight)
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (55946) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (55946) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(55946,0,0,0,0,0,100,0,3200,11700,15000,20000,0,11,128272,0,0,2,0,0,0,'Pei-Wu Tiger - In Combat - Cast ''Tiger Pounce''');
