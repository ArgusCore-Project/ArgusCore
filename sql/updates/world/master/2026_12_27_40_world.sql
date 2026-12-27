-- Escaped Horde Crewman (60554): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Double Thrust (128510) on its victim, first after 2.1-8.3 s, every 8.6-10.9 s
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (60554) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (60554) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(60554,0,0,0,0,0,100,0,2100,8300,8600,10900,0,11,128510,0,0,2,0,0,0,'Escaped Horde Crewman - In Combat - Cast ''Double Thrust''');
