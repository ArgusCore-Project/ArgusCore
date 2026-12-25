-- Crystalsong Forest: combat abilities for 1 creature that had no AI and never cast their spells.
-- Only creatures without an AIName or ScriptName are touched; every spell exists in 7.3.5.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (29436);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (29436);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(29436,0,0,0,0,0,100,0,4000,8000,12000,24000,11,55216,0,0,2,0,0,0,'Icetouched Earthrager - In Combat - Cast ''Avalanche'' on Victim');
