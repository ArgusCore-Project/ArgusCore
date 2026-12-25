-- Terokkar Forest: combat abilities for 8 creatures that had no AI and never cast their spells.
-- Only creatures without an AIName or ScriptName are touched; every spell exists in 7.3.5.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (18686,18689,21651,21652,22045,23066,23067,23068);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (18686,18689,21651,21652,22045,23066,23067,23068);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(18686,0,0,0,0,0,100,0,14000,19000,19000,25000,11,39212,0,0,5,0,0,0,'Doomsayer Jurim - In Combat - Cast ''Corruption'' on Random Hostile'),
(18686,0,1,0,0,0,100,0,9000,14000,11000,16000,11,38401,64,0,2,0,0,0,'Doomsayer Jurim - In Combat - Cast ''Incinerate'' on Victim'),
(18686,0,2,0,0,0,100,0,8000,14000,15000,21000,11,39210,64,0,5,0,0,0,'Doomsayer Jurim - In Combat - Cast ''Fear'' on Random Hostile'),
(18686,0,3,0,0,0,100,0,3000,8000,5000,11000,11,12493,32,0,2,0,0,0,'Doomsayer Jurim - In Combat - Cast ''Curse of Weakness'' on Victim'),
(18686,0,4,0,9,0,100,0,0,40,3400,4800,11,12471,0,0,2,0,0,0,'Doomsayer Jurim - Within 0-40 Range - Cast ''Shadow Bolt'' on Victim'),
(18689,0,0,0,0,0,100,0,3000,5000,11000,15000,11,39214,0,0,2,0,0,0,'Crippler - In Combat - Cast ''Pierce Armor'' on Victim'),
(18689,0,1,0,0,0,100,0,8000,12000,13000,18000,11,38621,0,0,2,0,0,0,'Crippler - In Combat - Cast ''Debilitating Strike'' on Victim'),
(18689,0,2,0,2,0,100,1,0,50,0,0,11,38882,0,0,1,0,0,0,'Crippler - Between 0-50% Health - Cast ''Bone Armor'' on Self'),
(21651,0,0,0,4,0,100,1,0,0,0,0,11,42247,32,0,1,0,0,0,'Time-Lost Skettis Reaver - On Aggro - Cast ''Battle Shout'' on Self'),
(21651,0,1,0,0,0,100,0,2500,5000,10000,15000,11,15496,0,0,2,0,0,0,'Time-Lost Skettis Reaver - In Combat - Cast ''Cleave'' on Victim'),
(21651,0,2,0,2,0,100,1,5,30,0,0,11,3019,32,0,1,0,0,0,'Time-Lost Skettis Reaver - Between 5-30% Health - Cast ''Frenzy'' on Self'),
(21652,0,0,0,4,0,100,1,0,0,0,0,11,37589,32,0,2,0,0,0,'Skettis Time-Shifter - On Aggro - Cast ''Shriveling Gaze'' on Victim'),
(21652,0,1,0,0,0,100,0,2500,5000,8500,10000,11,16006,0,0,2,0,0,0,'Skettis Time-Shifter - In Combat - Cast ''Chain Lightning'' on Victim'),
(22045,0,0,0,0,0,100,0,5000,10000,15000,20000,11,38621,32,0,2,0,0,0,'Vengeful Husk - In Combat - Cast ''Debilitating Strike'' on Victim'),
(23066,0,0,0,0,0,100,0,10000,15000,10000,15000,11,17843,0,0,1,0,0,0,'Talonpriest Ishaal - In Combat - Cast ''Flash Heal'' on Self'),
(23066,0,1,0,0,0,100,0,4000,5000,10000,15000,11,12160,0,0,1,0,0,0,'Talonpriest Ishaal - In Combat - Cast ''Rejuvenation'' on Self'),
(23066,0,2,0,0,0,100,0,1000,3000,10000,15000,11,15654,0,0,2,0,0,0,'Talonpriest Ishaal - In Combat - Cast ''Shadow Word: Pain'' on Victim'),
(23067,0,0,0,0,0,100,0,2000,3000,8000,12000,11,17165,0,0,2,0,0,0,'Talonpriest Skizzik - In Combat - Cast ''Mind Flay'' on Victim'),
(23067,0,1,0,0,0,100,0,10000,15000,15000,25000,11,22884,0,0,2,0,0,0,'Talonpriest Skizzik - In Combat - Cast ''Psychic Scream'' on Victim'),
(23067,0,2,0,0,0,100,0,7000,8000,7000,10000,11,32712,0,0,2,0,0,0,'Talonpriest Skizzik - In Combat - Cast ''Shadow Nova'' on Victim'),
(23068,0,0,0,0,0,100,0,4000,7000,10000,15000,11,15652,0,0,2,0,0,0,'Talonpriest Zellek - In Combat - Cast ''Head Smash'' on Victim'),
(23068,0,1,0,0,0,100,0,10000,15000,18000,25000,11,17173,0,0,2,0,0,0,'Talonpriest Zellek - In Combat - Cast ''Drain Life'' on Victim');
