-- Fe-Feng Wiseman (55601): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Hozen Shock (128413) on its victim, first after 5.6-10.2 s, every 10.9-11.0 s
--   Paint it Red! (128751) on its victim, first after 4.5-8.0 s, every 10.9-12.2 s
-- Not part of this fix: the out-of-combat Paint it Red! (128753) that nine painting spawns repeat every 6-8 s.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (55601) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (55601) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(55601,0,0,0,0,0,100,0,5600,10200,10900,11000,0,11,128413,0,0,2,0,0,0,'Fe-Feng Wiseman - In Combat - Cast ''Hozen Shock'''),
(55601,0,1,0,0,0,100,0,4500,8000,10900,12200,0,11,128751,0,0,2,0,0,0,'Fe-Feng Wiseman - In Combat - Cast ''Paint it Red!''');
