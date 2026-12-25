-- Karazhan: combat abilities for 2 trash creatures that had no AI and never cast their spells.
-- Only creatures without an AIName or ScriptName are touched; every spell exists in 7.3.5.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (16539,16596);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (16539,16596);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(16539,0,0,0,'',0,0,100,0,0,1000,2000,3000,11,30180,64,0,2,0,0,0,'Homunculus - In Combat - Cast ''Firebolt'' on Victim'),
(16596,0,0,0,'',0,0,100,0,2000,12000,14000,20000,11,29935,0,0,2,0,0,0,'Greater Fleshbeast - In Combat - Cast ''Gaping Maw'' on Victim'),
(16596,0,1,0,'',0,0,100,0,2000,8000,9000,15000,11,29939,0,0,2,0,0,0,'Greater Fleshbeast - In Combat - Cast ''Infectious Poison'' on Victim');
-- Karazhan: Coldmist Stalker stealth and poison; its death count stays with the instance script.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (16170);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (16170);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(16170,0,0,0,25,0,100,0,0,0,0,0,11,22766,2,0,1,0,0,0,'Coldmist Stalker - On Reset - Cast ''Sneak'' on Self'),
(16170,0,1,0,25,0,100,0,0,0,0,0,11,29291,2,0,1,0,0,0,'Coldmist Stalker - On Reset - Cast ''Chilling Poison'' on Self');
