-- Sunwell Plateau: Shadowsword Assassin abilities.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (25484);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (25484);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(25484,0,0,0,25,0,100,0,0,0,0,0,11,16380,2,0,1,0,0,0,'Shadowsword Assassin - On Reset - Cast ''Greater Invisibility'' on Self'),
(25484,0,1,0,4,0,100,0,0,0,0,0,11,46459,0,0,7,0,0,0,'Shadowsword Assassin - On Aggro - Cast ''Assassin''s Mark'' on Invoker'),
(25484,0,2,0,0,0,100,0,12000,15000,24000,28000,11,46463,0,0,5,30,0,0,'Shadowsword Assassin - In Combat - Cast ''Shadowstep'' on Random Hostile'),
(25484,0,3,0,9,0,100,0,10,35,5000,5000,11,46460,0,0,2,0,0,0,'Shadowsword Assassin - Within 10-35 Range - Cast ''Aimed Shot'' on Victim');
