-- Fang-she (55292): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Serpent Strike (128409) on its victim, first after 11.0-12.0 s, every 11.0-14.0 s (repeat time reconstructed: not seen twice in one fight)
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (55292) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (55292) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(55292,0,0,0,0,0,100,0,11000,12000,11000,14000,0,11,128409,0,0,2,0,0,0,'Fang-she - In Combat - Cast ''Serpent Strike''');
