-- Ji Firepaw (56418): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Jab (128630) on its victim, first after 0.0-0.0 s, every 3.6-3.7 s
--   Blackout Kick (128631) on its victim, first after 4.8-4.9 s, every 5.4-6.0 s
--   Healing Sphere (128643) on itself, first after 10.0-10.2 s, every 40.0-40.0 s (repeat time reconstructed: not seen twice in one fight)
-- Not part of this fix: Turtle Rumble (131505), cast about every 36-41 s regardless of combat during The Healing of Shen-zin Su.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (56418) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (56418) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(56418,0,0,0,0,0,100,0,0,0,3600,3700,0,11,128630,0,0,2,0,0,0,'Ji Firepaw - In Combat - Cast ''Jab'''),
(56418,0,1,0,0,0,100,0,4800,4900,5400,6000,0,11,128631,0,0,2,0,0,0,'Ji Firepaw - In Combat - Cast ''Blackout Kick'''),
(56418,0,2,0,0,0,100,0,10000,10200,40000,40000,0,11,128643,0,0,1,0,0,0,'Ji Firepaw - In Combat - Cast ''Healing Sphere''');
