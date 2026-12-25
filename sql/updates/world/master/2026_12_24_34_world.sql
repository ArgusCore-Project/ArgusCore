-- Lost Isles pygmies, jungle and the Mechachicken: abilities from a user-supplied list of the zone. Deadly Egg Barrage repeats every
-- 2.3-3.7 s as the retail sniff shows; the other timers are our choice (Shadow Bolt is in the sniff once).
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (35838,35904,36719,38224) AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=35838 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=35904 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=36719 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=38224 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(35838,0,0,0,0,0,100,0,0,1000,3400,4800,11,9613,0,0,0,2,0,0,0,'Pygmy Witchdoctor - In Combat - Cast Shadow Bolt'),
(35838,0,1,0,2,0,100,0,0,40,12000,16000,11,11986,0,0,0,1,0,0,0,'Pygmy Witchdoctor - Between 0-40% Health - Cast Healing Wave'),
(35838,0,2,0,0,0,100,0,5000,10000,20000,25000,11,18503,0,0,0,2,0,0,0,'Pygmy Witchdoctor - In Combat - Cast Hex'),
(35904,0,0,0,0,0,100,0,2000,4000,6000,9000,11,31289,0,0,0,2,0,0,0,'Jungle Cat - In Combat - Cast Claw'),
(36719,0,0,0,0,0,100,0,4000,8000,15000,20000,11,31273,0,0,0,1,0,0,0,'Pterrordax Scavenger - In Combat - Cast Screech'),
(38224,0,0,0,0,0,100,0,2000,4000,2300,3700,11,71657,0,0,0,2,0,0,0,'Mechachicken - In Combat - Cast Deadly Egg Barrage');
