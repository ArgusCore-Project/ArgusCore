-- Zangarmarsh: combat abilities for 9 creatures that had no AI and never cast their spells.
-- Only creatures without an AIName or ScriptName are touched; every spell exists in 7.3.5.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (18212,18214,18680,18682,20090,20290,20291,20293,22044);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (18212,18214,18680,18682,20090,20290,20291,20293,22044);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(18212,0,0,0,2,0,100,1,5,10,0,0,11,3019,32,0,1,0,0,0,'Mudfin Frenzy - Between 5-10% Health - Cast ''Frenzy'' on Self'),
(18214,0,0,0,2,0,100,1,20,80,0,0,11,3391,0,0,2,0,0,0,'Fenclaw Thrasher - Between 20-80% Health - Cast ''Thrash'' on Victim'),
(18680,0,0,0,4,0,100,0,0,0,0,0,11,32039,0,0,2,0,0,0,'Marticar - On Aggro - Cast ''Magnetic Pull'' on Victim'),
(18680,0,1,0,9,0,100,0,0,8,12000,16000,11,35493,0,0,2,0,0,0,'Marticar - Within 0-8 Range - Cast ''Forked Lightning Tether'' on Victim'),
(18680,0,2,0,9,0,100,0,10,40,12000,16000,11,32039,0,0,5,0,0,0,'Marticar - Within 10-40 Range - Cast ''Magnetic Pull'' on Random Hostile'),
(18682,0,0,0,9,0,100,0,0,5,12000,16000,11,35238,0,0,5,0,0,0,'Bog Lurker - Within 0-5 Range - Cast ''War Stomp'' on Random Hostile'),
(18682,0,1,0,2,0,100,0,0,50,22000,26000,11,34163,0,0,1,0,0,0,'Bog Lurker - Between 0-50% Health - Cast ''Fungal Regrowth'' on Self'),
(20090,0,0,0,2,0,100,1,5,15,0,0,11,11831,32,0,2,0,0,0,'Bloodscale Sentry - Between 5-15% Health - Cast ''Frost Nova'' on Victim'),
(20290,0,0,0,4,0,100,1,0,0,0,0,11,35319,32,0,1,0,0,0,'Lagoon Eel - On Aggro - Cast ''Electric Skin'' on Self'),
(20291,0,0,0,2,0,100,1,20,80,0,0,11,6870,32,0,2,0,0,0,'Lagoon Walker - Between 20-80% Health - Cast ''Moss Covered Feet'' on Victim'),
(20291,0,1,0,2,0,100,1,10,40,0,0,11,7948,0,0,1,0,0,0,'Lagoon Walker - Between 10-40% Health - Cast ''Wild Regeneration'' on Self'),
(20293,0,0,0,4,0,100,1,0,0,0,0,11,3248,0,0,1,0,0,0,'Bogstrok Clacker - On Aggro - Cast ''Improved Blocking'' on Self'),
(22044,0,0,0,2,0,100,1,20,80,0,0,11,744,32,0,2,0,0,0,'Cavern Crawler - Between 20-80% Health - Cast ''Poison'' on Victim');
