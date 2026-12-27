-- Deepscale Fleshripper (60858): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Rip Flesh (128533) on itself, first after 4.7-7.0 s, every 12.2-15.9 s
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (60858) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (60858) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(60858,0,0,0,0,0,100,0,4700,7000,12200,15900,0,11,128533,0,0,1,0,0,0,'Deepscale Fleshripper - In Combat - Cast ''Rip Flesh''');
