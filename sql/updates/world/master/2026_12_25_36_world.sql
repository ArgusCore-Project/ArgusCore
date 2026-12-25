-- Black Temple: combat abilities for 2 trash creatures that had no AI and never cast their spells.
-- Only creatures without an AIName or ScriptName are touched; every spell exists in 7.3.5.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (22965,23399);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (22965,23399);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(22965,0,0,0,'',0,0,100,0,6000,15000,15000,20000,11,41388,0,0,2,0,0,0,'Enslaved Servant - In Combat - Cast ''Uppercut'' on Victim'),
(22965,0,1,0,'',0,0,100,0,0,15000,15000,30000,11,41389,0,0,2,0,0,0,'Enslaved Servant - In Combat - Cast ''Kidney Shot'' on Victim'),
(23399,0,0,0,'',0,0,100,0,0,6000,6000,9000,11,41245,0,0,5,20,0,0,'Suffering Soul Fragment - In Combat - Cast ''Soul Blast'' on Random Hostile');
-- Black Temple: Ashtongue Primalist, Storm Fury and Bonechewer Taskmaster abilities.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (22847,22848,23028);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (22847,22848,23028);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(22847,0,0,0,0,0,100,0,0,6000,12000,15000,11,41187,0,0,2,0,0,0,'Ashtongue Primalist - In Combat - Cast ''Multi-Shot'' on Victim'),
(22847,0,1,0,0,0,100,0,0,1000,2000,2000,11,41188,64,0,2,0,0,0,'Ashtongue Primalist - In Combat - Cast ''Shoot'' on Victim'),
(22847,0,2,0,9,0,100,0,0,5,15000,15000,11,39584,0,0,1,0,0,0,'Ashtongue Primalist - Within 0-5 Range - Cast ''Sweeping Wing Clip'' on Self'),
(22847,0,3,0,0,0,100,0,0,10000,15000,20000,11,41186,0,0,5,30,0,0,'Ashtongue Primalist - In Combat - Cast ''Wyvern Sting'' on Random Hostile'),
(22847,0,4,0,25,0,100,0,0,0,0,0,11,39535,0,0,1,0,0,0,'Ashtongue Primalist - On Reset - Cast ''Summon Feral Spirit'' on Self'),
(22848,0,0,0,0,0,100,0,5000,5000,30000,30000,11,39582,0,0,5,50,0,0,'Storm Fury - In Combat - Cast ''Storm Blink'' on Random Hostile'),
(22848,0,1,0,0,0,100,0,6000,6000,30000,30000,11,39581,0,0,1,0,0,0,'Storm Fury - In Combat - Cast ''Storm Blink'' on Self'),
(22848,0,2,0,0,0,100,0,17000,17000,30000,30000,28,39580,0,0,1,0,0,0,'Storm Fury - In Combat - Remove Aura ''Lightning Cloud'' from Self'),
(23028,0,0,0,0,0,100,0,8000,18000,14000,14000,11,40851,0,0,1,0,0,0,'Bonechewer Taskmaster - In Combat - Cast ''Disgruntled'' on Self');
