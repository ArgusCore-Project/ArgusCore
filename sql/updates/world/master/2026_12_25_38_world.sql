-- Drak'Tharon Keep: combat abilities for 1 trash creature that had no AI and never cast their spells.
-- Only creatures without an AIName or ScriptName are touched; every spell exists in 7.3.5.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (27431);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (27431);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(27431,0,0,0,'',0,0,100,0,0,0,30000,30000,11,49724,0,0,1,0,0,0,'Drakkari Commander - In Combat - Cast ''Battle Shout'' on Self'),
(27431,0,1,0,'1',0,0,100,0,4000,7000,8000,10000,11,49807,0,0,1,0,0,0,'Drakkari Commander - In Combat - Cast ''Whirlwind'' on Self'),
(27431,0,2,0,'2',0,0,100,0,4000,7000,8000,10000,11,24236,0,0,1,0,0,0,'Drakkari Commander - In Combat - Cast ''Whirlwind'' on Self'),
(27431,0,3,0,'',2,0,100,1,0,30,0,0,11,8269,0,0,1,0,0,0,'Drakkari Commander - Between 0-30% Health - Cast ''Frenzy'' on Self');
