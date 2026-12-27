-- Dai-Lo Farmer (56241,65473): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Palm Strike (128435) on its victim, first after 3.9-11.0 s, every 13.7-14.0 s
--   Round Kick (128436) on its victim, first after 4.2-12.0 s, every 14.0-18.0 s (repeat time reconstructed: not seen twice in one fight)
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (56241,65473) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (56241,65473) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(56241,0,0,0,0,0,100,0,3900,11000,13700,14000,0,11,128435,0,0,2,0,0,0,'Dai-Lo Farmer - In Combat - Cast ''Palm Strike'''),
(56241,0,1,0,0,0,100,0,4200,12000,14000,18000,0,11,128436,0,0,2,0,0,0,'Dai-Lo Farmer - In Combat - Cast ''Round Kick'''),
(65473,0,0,0,0,0,100,0,3900,11000,13700,14000,0,11,128435,0,0,2,0,0,0,'Dai-Lo Farmer - In Combat - Cast ''Palm Strike'''),
(65473,0,1,0,0,0,100,0,4200,12000,14000,18000,0,11,128436,0,0,2,0,0,0,'Dai-Lo Farmer - In Combat - Cast ''Round Kick''');
