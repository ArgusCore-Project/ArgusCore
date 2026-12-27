-- Plump Virmen (55483): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Back Kick (107936) on its victim, first after 2.4-4.0 s, every 10.8-11.0 s
--   Tail Thrash (107938) on its victim, first after 7.3-12.0 s, every 23.0-24.0 s
--   Carrot Breath (107944) on itself, first after 9.1-11.6 s, every 30.0-35.0 s (repeat time reconstructed: not seen twice in one fight)
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (55483) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (55483) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(55483,0,0,0,0,0,100,0,2400,4000,10800,11000,0,11,107936,0,0,2,0,0,0,'Plump Virmen - In Combat - Cast ''Back Kick'''),
(55483,0,1,0,0,0,100,0,7300,12000,23000,24000,0,11,107938,0,0,2,0,0,0,'Plump Virmen - In Combat - Cast ''Tail Thrash'''),
(55483,0,2,0,0,0,100,0,9100,11600,30000,35000,0,11,107944,0,0,1,0,0,0,'Plump Virmen - In Combat - Cast ''Carrot Breath''');
