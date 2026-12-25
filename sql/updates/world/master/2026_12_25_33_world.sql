-- The Botanica: combat abilities for 3 trash creatures that had no AI and never cast their spells.
-- Only creatures without an AIName or ScriptName are touched; every spell exists in 7.3.5.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (18587,19557,19608);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (18587,19557,19608);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(18587,0,0,0,'',1,0,100,1,500,500,0,0,11,34201,0,0,1,0,0,0,'Frayer - Out of Combat - Cast ''Shift Form'' on Self'),
(19557,0,0,0,'',0,0,100,0,3950,12050,1200,13600,11,34644,0,0,2,0,0,0,'Greater Frayer - In Combat - Cast ''Lash'' on Victim'),
(19608,0,0,0,'',0,0,100,0,3850,11250,1050,14350,11,34644,0,0,2,0,0,0,'Frayer Wildling - In Combat - Cast ''Lash'' on Victim');
