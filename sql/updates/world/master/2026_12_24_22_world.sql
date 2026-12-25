-- Orc Scout (36100), the Infrared = Infradead companion: follows the player and fights with the warrior spells retail shows
-- him using: Charge on each new target, Rend, Heroic Strike, Thunderclap, Battle Shout every ~20 s and his threat pulse every ~5 s
-- (the timers are read from the retail sniff).
UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=36100;
DELETE FROM `smart_scripts` WHERE `entryorguid`=36100 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(36100,0,0,0,54,0,100,0,0,0,0,0,29,3,0,0,0,23,0,0,0,'Orc Scout - Just Summoned - Follow the player'),
(36100,0,1,0,4,0,100,0,0,0,0,0,11,69305,0,0,0,1,0,0,0,'Orc Scout - On Aggro - Cast Battle Shout'),
(36100,0,2,0,9,0,100,0,8,25,12000,16000,11,100,0,0,0,2,0,0,0,'Orc Scout - Victim 8-25 yd - Cast Charge'),
(36100,0,3,0,0,0,100,0,5000,6000,5000,6000,11,68830,0,0,0,1,0,0,0,'Orc Scout - In Combat - Cast Orc Scout: Threat'),
(36100,0,4,0,0,0,100,0,2000,4000,15000,20000,11,11977,0,0,0,2,0,0,0,'Orc Scout - In Combat - Cast Rend'),
(36100,0,5,0,0,0,100,0,3000,5000,4000,6000,11,25710,0,0,0,2,0,0,0,'Orc Scout - In Combat - Cast Heroic Strike'),
(36100,0,6,0,0,0,100,0,6000,9000,12000,15000,11,8078,0,0,0,1,0,0,0,'Orc Scout - In Combat - Cast Thunderclap'),
(36100,0,7,0,0,0,100,0,20000,20000,20000,22000,11,69305,0,0,0,1,0,0,0,'Orc Scout - In Combat - Cast Battle Shout');

-- The Orc Scout aura (68338) is not kept over a logout; it is given back on login, anywhere on the Lost Isles, while
-- Infrared = Infradead (14238) is in progress or complete, and that brings the scout back. Not on accepting the quest, where
-- Kilag Gorefang gives it.
DELETE FROM `spell_area` WHERE `spell`=68338 AND `area`=4720;
INSERT INTO `spell_area` (`spell`,`area`,`quest_start`,`quest_end`,`aura_spell`,`racemask`,`gender`,`flags`,`quest_start_status`,`quest_end_status`) VALUES
(68338,4720,14238,0,0,0,2,5,10,0);
