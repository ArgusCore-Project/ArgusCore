-- Auchenai Crypts: combat abilities for 1 trash creature that had no AI and never cast their spells.
-- Only creatures without an AIName or ScriptName are touched; every spell exists in 7.3.5.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (18524);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (18524);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(18524,0,0,0,'',1,0,100,1,500,500,0,0,11,32885,0,0,1,0,0,0,'Angered Skeleton - Out of Combat - Cast ''Infuriate'' on Self');
