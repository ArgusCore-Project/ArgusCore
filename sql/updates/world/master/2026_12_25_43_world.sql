-- The Underbog: Underbog Frenzy runs and casts Pierce Armor.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (20465);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (20465);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(20465,0,0,0,0,0,100,0,1200,9600,15350,17000,11,12097,0,0,2,0,0,0,'Underbog Frenzy - In Combat - Cast ''Pierce Armor'' on Victim'),
(20465,0,1,0,25,0,100,0,0,0,0,0,59,1,0,0,1,0,0,0,'Underbog Frenzy - On Reset - Set Run On');
