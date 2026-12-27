-- Huojin Monk (65558): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Jab (128630) on its victim, first after 0.0-3.0 s, every 3.2-3.7 s
--   Blackout Kick (128631) on its victim, first after 3.2-4.5 s, every 5.6-8.0 s
--   Spinning Crane Kick (128632) on itself, first after 2.5-7.9 s, every 32.8-46.9 s
--   Fists of Fury (128635) on itself, first after 6.8-13.0 s, every 28.7-40.9 s
--   Healing Sphere (128643) on itself, first after 1.4-12.8 s, every 16.5-34.4 s
--   Combat Roll (117312) on its victim, first after 8.5-8.7 s, every 22.0-23.0 s
-- Faction 2395 as sniffed (was 35, which is friendly to everything, so the monk never fought the hozen).
-- On entering combat the monk casts Ji Yuan Guardian Aura (105305) and 100% Threat Reduction (99203) on itself.
-- Not part of this fix: the monk is a personal guardian of the player and nothing summons it yet; Healing Sphere (128641) on the player.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (65558) AND `ScriptName`='';
UPDATE `creature_template` SET `faction`=2395 WHERE `entry`=65558;

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (65558) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(65558,0,0,0,4,0,100,0,0,0,0,0,0,11,105305,0,0,1,0,0,0,'Huojin Monk - On Aggro - Cast ''Ji Yuan Guardian Aura'''),
(65558,0,1,0,4,0,100,0,0,0,0,0,0,11,99203,0,0,1,0,0,0,'Huojin Monk - On Aggro - Cast ''100% Threat Reduction'''),
(65558,0,2,0,0,0,100,0,0,3000,3200,3700,0,11,128630,0,0,2,0,0,0,'Huojin Monk - In Combat - Cast ''Jab'''),
(65558,0,3,0,0,0,100,0,3200,4500,5600,8000,0,11,128631,0,0,2,0,0,0,'Huojin Monk - In Combat - Cast ''Blackout Kick'''),
(65558,0,4,0,0,0,100,0,2500,7900,32800,46900,0,11,128632,0,0,1,0,0,0,'Huojin Monk - In Combat - Cast ''Spinning Crane Kick'''),
(65558,0,5,0,0,0,100,0,6800,13000,28700,40900,0,11,128635,0,0,1,0,0,0,'Huojin Monk - In Combat - Cast ''Fists of Fury'''),
(65558,0,6,0,0,0,100,0,1400,12800,16500,34400,0,11,128643,0,0,1,0,0,0,'Huojin Monk - In Combat - Cast ''Healing Sphere'''),
(65558,0,7,0,0,0,100,0,8500,8700,22000,23000,0,11,117312,0,0,2,0,0,0,'Huojin Monk - In Combat - Cast ''Combat Roll''');
