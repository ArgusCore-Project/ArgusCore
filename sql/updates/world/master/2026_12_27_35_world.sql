-- Skyseeker Sailor (57317): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Piercing Strikes (128440) on its victim, first after 4.6-5.8 s, every 17.5-18.6 s
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (57317) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (57317) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(57317,0,0,0,0,0,100,0,4600,5800,17500,18600,0,11,128440,0,0,2,0,0,0,'Skyseeker Sailor - In Combat - Cast ''Piercing Strikes''');
