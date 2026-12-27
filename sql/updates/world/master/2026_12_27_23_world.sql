-- Fe-Feng Firethief (55633): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Shoot ALL the fireworks! (109104) on itself, first after 1.2-2.5 s, every 10.9-11.0 s
--   Shoot (127940) on its victim, first after 6.1-7.5 s, every 4.7-5.0 s
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (55633) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (55633) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(55633,0,0,0,0,0,100,0,1200,2500,10900,11000,0,11,109104,0,0,1,0,0,0,'Fe-Feng Firethief - In Combat - Cast ''Shoot ALL the fireworks!'''),
(55633,0,1,0,0,0,100,0,6100,7500,4700,5000,0,11,127940,0,0,2,0,0,0,'Fe-Feng Firethief - In Combat - Cast ''Shoot''');
