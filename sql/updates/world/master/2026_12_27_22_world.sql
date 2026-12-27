-- Fe-Feng Ruffian (55632): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Display of Fury (128414) on itself, first after 5.6-9.3 s, every 15.0-20.0 s (repeat time reconstructed: not seen twice in one fight)
-- The sniff shows the Ruffians attackable and fighting (unit flags without IMMUNE_TO_PC / IMMUNE_TO_NPC); both bits are cleared.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (55632) AND `ScriptName`='';
UPDATE `creature_template` SET `unit_flags`=`unit_flags`&~768 WHERE `entry`=55632;

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (55632) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(55632,0,0,0,0,0,100,0,5600,9300,15000,20000,0,11,128414,0,0,1,0,0,0,'Fe-Feng Ruffian - In Combat - Cast ''Display of Fury''');
