-- Wintergrasp: combat abilities for 2 creatures that had no AI and never cast their spells.
-- Only creatures without an AIName or ScriptName are touched; every spell exists in 7.3.5.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (30842,30872);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (30842,30872);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(30842,0,0,0,0,0,100,0,4000,8000,12000,24000,11,38240,0,0,2,0,0,0,'Wandering Shadow - In Combat - Cast ''Chilling Touch'' on Victim'),
(30842,0,1,0,0,0,50,0,25000,30000,25000,30000,11,18267,0,0,2,0,0,0,'Wandering Shadow - In Combat - Cast ''Curse of Weakness'' on Victim'),
(30872,0,0,0,0,0,100,0,4000,8000,12000,20000,11,51131,0,0,2,0,0,0,'Shadow Revenant - In Combat - Cast ''Strangulate'' on Victim');
