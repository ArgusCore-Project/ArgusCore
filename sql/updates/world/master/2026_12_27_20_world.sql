-- Plump Carrotcruncher (55504): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Carrot Breath (107944) on itself, first after 14.0-15.0 s, every 30.0-35.0 s (repeat time reconstructed: not seen twice in one fight)
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (55504) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (55504) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(55504,0,0,0,0,0,100,0,14000,15000,30000,35000,0,11,107944,0,0,1,0,0,0,'Plump Carrotcruncher - In Combat - Cast ''Carrot Breath''');
