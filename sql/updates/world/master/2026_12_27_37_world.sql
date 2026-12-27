-- Aysa Cloudsinger (56417): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Tempered Fury (117275) on its victim, first after 0.0-1.2 s, every 2.4-3.6 s
-- Not part of this fix: her single Combat Roll (117312), seen once with no usable timing.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (56417) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (56417) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(56417,0,0,0,0,0,100,0,0,1200,2400,3600,0,11,117275,0,0,2,0,0,0,'Aysa Cloudsinger - In Combat - Cast ''Tempered Fury''');
