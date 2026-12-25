-- Old Hillsbrad Foothills: combat abilities for 1 trash creature that had no AI and never cast their spells.
-- Only creatures without an AIName or ScriptName are touched; every spell exists in 7.3.5.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (2354);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (2354);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(2354,0,0,0,'',0,0,100,0,2200,2600,7400,8100,11,31279,0,0,2,0,0,0,'Vicious Gray Bear - In Combat - Cast ''Swipe'' on Victim');
