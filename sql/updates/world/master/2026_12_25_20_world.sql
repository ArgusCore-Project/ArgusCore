-- Grizzly Hills: combat abilities for 2 creatures that had no AI and never cast their spells.
-- Only creatures without an AIName or ScriptName are touched; every spell exists in 7.3.5.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (24460,26347);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (24460,26347);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(24460,0,0,0,9,0,100,0,0,5,10000,15000,11,6533,0,0,2,0,0,0,'Chillmere Tidehunter - Within 0-5 Range - Cast ''Net'' on Victim'),
(24460,0,1,0,9,0,100,0,5,30,1000,2000,11,38556,64,0,2,0,0,0,'Chillmere Tidehunter - Within 5-30 Range - Cast ''Throw'' on Victim'),
(26347,0,0,0,0,0,100,0,8000,12000,20000,30000,11,52702,0,0,2,0,0,0,'Runic War Golem - In Combat - Cast ''Rune Punch'' on Victim');
