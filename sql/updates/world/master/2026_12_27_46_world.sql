-- Amberleaf Scamp (54130): missing combat ability.
-- Retail sniff, timers measured from the start of each fight:
--   Take this! (109081) on its victim, first after 2.4-5.8 s, every 6.0-6.1 s
-- Spawns that carry their own script do not read the entry script, so the same row is added to each of them.
DELETE FROM `smart_scripts` WHERE (`entryorguid`=54130 AND `source_type`=0) OR (`entryorguid`=-450297 AND `source_type`=0 AND `id`=2) OR (`entryorguid`=-450296 AND `source_type`=0 AND `id`=2) OR (`entryorguid`=-450286 AND `source_type`=0 AND `id`=2) OR (`entryorguid`=-450284 AND `source_type`=0 AND `id`=2);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(54130,0,0,0,0,0,100,0,2400,5800,6000,6100,0,11,109081,0,0,2,0,0,0,'Amberleaf Scamp - In Combat - Cast ''Take this!'''),
(-450297,0,2,0,0,0,100,0,2400,5800,6000,6100,0,11,109081,0,0,2,0,0,0,'Amberleaf Scamp - In Combat - Cast ''Take this!'''),
(-450296,0,2,0,0,0,100,0,2400,5800,6000,6100,0,11,109081,0,0,2,0,0,0,'Amberleaf Scamp - In Combat - Cast ''Take this!'''),
(-450286,0,2,0,0,0,100,0,2400,5800,6000,6100,0,11,109081,0,0,2,0,0,0,'Amberleaf Scamp - In Combat - Cast ''Take this!'''),
(-450284,0,2,0,0,0,100,0,2400,5800,6000,6100,0,11,109081,0,0,2,0,0,0,'Amberleaf Scamp - In Combat - Cast ''Take this!''');
