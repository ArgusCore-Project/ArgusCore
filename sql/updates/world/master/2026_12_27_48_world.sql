-- Fe-Feng Hozen (57205): missing combat ability.
-- Retail sniff, timers measured from the start of each fight:
--   Impale (114974) on its victim, first after 3.6-9.6 s, every 15.7-16.1 s
-- Spawns that carry their own script do not read the entry script, so the same row is added to each of them.
DELETE FROM `smart_scripts` WHERE (`entryorguid`=57205 AND `source_type`=0) OR (`entryorguid`=-450544 AND `source_type`=0 AND `id`=1) OR (`entryorguid`=-450537 AND `source_type`=0 AND `id`=1) OR (`entryorguid`=-450457 AND `source_type`=0 AND `id`=1) OR (`entryorguid`=-450451 AND `source_type`=0 AND `id`=3) OR (`entryorguid`=-450448 AND `source_type`=0 AND `id`=3) OR (`entryorguid`=-450402 AND `source_type`=0 AND `id`=3) OR (`entryorguid`=-450341 AND `source_type`=0 AND `id`=1) OR (`entryorguid`=-450039 AND `source_type`=0 AND `id`=1) OR (`entryorguid`=-450036 AND `source_type`=0 AND `id`=1);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(57205,0,0,0,0,0,100,0,3600,9600,15700,16100,0,11,114974,0,0,2,0,0,0,'Fe-Feng Hozen - In Combat - Cast ''Impale'''),
(-450544,0,1,0,0,0,100,0,3600,9600,15700,16100,0,11,114974,0,0,2,0,0,0,'Fe-Feng Hozen - In Combat - Cast ''Impale'''),
(-450537,0,1,0,0,0,100,0,3600,9600,15700,16100,0,11,114974,0,0,2,0,0,0,'Fe-Feng Hozen - In Combat - Cast ''Impale'''),
(-450457,0,1,0,0,0,100,0,3600,9600,15700,16100,0,11,114974,0,0,2,0,0,0,'Fe-Feng Hozen - In Combat - Cast ''Impale'''),
(-450451,0,3,0,0,0,100,0,3600,9600,15700,16100,0,11,114974,0,0,2,0,0,0,'Fe-Feng Hozen - In Combat - Cast ''Impale'''),
(-450448,0,3,0,0,0,100,0,3600,9600,15700,16100,0,11,114974,0,0,2,0,0,0,'Fe-Feng Hozen - In Combat - Cast ''Impale'''),
(-450402,0,3,0,0,0,100,0,3600,9600,15700,16100,0,11,114974,0,0,2,0,0,0,'Fe-Feng Hozen - In Combat - Cast ''Impale'''),
(-450341,0,1,0,0,0,100,0,3600,9600,15700,16100,0,11,114974,0,0,2,0,0,0,'Fe-Feng Hozen - In Combat - Cast ''Impale'''),
(-450039,0,1,0,0,0,100,0,3600,9600,15700,16100,0,11,114974,0,0,2,0,0,0,'Fe-Feng Hozen - In Combat - Cast ''Impale'''),
(-450036,0,1,0,0,0,100,0,3600,9600,15700,16100,0,11,114974,0,0,2,0,0,0,'Fe-Feng Hozen - In Combat - Cast ''Impale''');
