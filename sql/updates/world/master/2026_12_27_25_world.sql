-- Thornbranch Scamp (55640): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Mirror Images (109126) on itself, first after 5.8-10.5 s, once per fight
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (55640) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (55640) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(55640,0,0,0,0,0,100,1,5800,10500,0,0,0,11,109126,0,0,1,0,0,0,'Thornbranch Scamp - In Combat - Cast ''Mirror Images''');
