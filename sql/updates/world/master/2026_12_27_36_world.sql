-- Delora Lionheart (60851): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Piercing Strikes (128440) on its victim, first after 5.0-5.0 s, every 8.5-11.0 s (repeat time reconstructed: not seen twice in one fight)
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (60851) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (60851) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(60851,0,0,0,0,0,100,0,5000,5000,8500,11000,0,11,128440,0,0,2,0,0,0,'Delora Lionheart - In Combat - Cast ''Piercing Strikes''');
