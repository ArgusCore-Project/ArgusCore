-- Borean Tundra: combat abilities for 5 creatures that had no AI and never cast their spells.
-- Only creatures without an AIName or ScriptName are touched; every spell exists in 7.3.5.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (25383,25386,25764,25844,26103);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (25383,25386,25764,25844,26103);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(25383,0,0,0,0,0,100,0,4000,6000,6000,12000,11,40504,0,0,2,0,0,0,'En''kilah Abomination - In Combat - Cast ''Cleave'' on Victim'),
(25383,0,1,0,9,0,100,0,8,40,4000,6000,11,50335,0,0,2,0,0,0,'En''kilah Abomination - Within 8-40 Range - Cast ''Scourge Hook'' on Victim'),
(25386,0,0,0,0,0,100,0,1000,1000,1000,1000,11,31600,64,0,2,0,0,0,'En''kilah Crypt Fiend - In Combat - Cast ''Crypt Scarabs'' on Victim'),
(25764,0,0,0,0,0,100,0,0,2000,8000,12000,11,38556,0,0,2,0,0,0,'Kaskala Defender - In Combat - Cast ''Throw'' on Victim'),
(25844,0,0,0,0,0,100,0,5000,8000,60000,65000,11,5915,0,0,1,0,0,0,'Northsea Thug - In Combat - Cast ''Crazed'' on Self'),
(26103,0,0,0,0,0,100,0,4000,5000,20000,30000,11,50668,0,0,2,0,0,0,'Darkfallen Deathblade - In Combat - Cast ''Death Coil'' on Victim'),
(26103,0,1,0,0,0,100,0,2000,3000,8000,12000,11,50349,0,0,2,0,0,0,'Darkfallen Deathblade - In Combat - Cast ''Icy Touch'' on Victim');
