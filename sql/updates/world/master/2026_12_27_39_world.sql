-- Jojo Ironbrow (56419): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Charge (81574) on its victim, first after 0.0-0.0 s, every 37.7-54.7 s
--   Pillar Strike (120383) on its victim, first after 2.4-6.9 s, every 15.0-17.0 s
--   Pillar Sweep (120372) on its victim, first after 7.6-7.6 s, every 20.0-30.0 s (repeat time reconstructed: not seen twice in one fight)
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (56419) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (56419) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(56419,0,0,0,0,0,100,0,0,0,37700,54700,0,11,81574,0,0,2,0,0,0,'Jojo Ironbrow - In Combat - Cast ''Charge'''),
(56419,0,1,0,0,0,100,0,2400,6900,15000,17000,0,11,120383,0,0,2,0,0,0,'Jojo Ironbrow - In Combat - Cast ''Pillar Strike'''),
(56419,0,2,0,0,0,100,0,7600,7600,20000,30000,0,11,120372,0,0,2,0,0,0,'Jojo Ironbrow - In Combat - Cast ''Pillar Sweep''');
