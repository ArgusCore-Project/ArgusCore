-- Guardian of the Elders (56274): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Pounce (125218) on its victim, first after 12.0-13.0 s, every 15.0-20.0 s (repeat time reconstructed: not seen twice in one fight)
--   Spirit Sting (125236) on its victim, first after 13.0-14.0 s, every 15.0-20.0 s (repeat time reconstructed: not seen twice in one fight)
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (56274) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (56274) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(56274,0,0,0,0,0,100,0,12000,13000,15000,20000,0,11,125218,0,0,2,0,0,0,'Guardian of the Elders - In Combat - Cast ''Pounce'''),
(56274,0,1,0,0,0,100,0,13000,14000,15000,20000,0,11,125236,0,0,2,0,0,0,'Guardian of the Elders - In Combat - Cast ''Spirit Sting''');
