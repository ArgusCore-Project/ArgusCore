-- Icecrown Citadel: combat abilities for 2 trash creatures that had no AI and never cast their spells.
-- Only creatures without an AIName or ScriptName are touched; every spell exists in 7.3.5.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (37028,37545);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (37028,37545);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(37028,0,0,0,'',0,0,100,0,2000,5000,5000,10000,11,69920,0,0,2,0,0,0,'Kor''kron Stalker - In Combat - Cast ''Sinister Strike'' on Victim'),
(37028,0,1,0,'',0,0,100,0,5000,10000,10000,20000,11,69921,0,0,2,0,0,0,'Kor''kron Stalker - In Combat - Cast ''Fan of Knives'' on Victim'),
(37545,0,0,0,'',0,0,100,0,3000,6000,3000,6000,11,70396,0,0,2,0,0,0,'Spire Minion - In Combat - Cast ''Ghoul Slash'' on Victim');
