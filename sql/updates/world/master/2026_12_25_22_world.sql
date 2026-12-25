-- Icecrown: combat abilities for 7 creatures that had no AI and never cast their spells.
-- Only creatures without an AIName or ScriptName are touched; every spell exists in 7.3.5.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (30689,31255,31322,31815,31843,32267,32505);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (30689,31255,31322,31815,31843,32267,32505);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(30689,0,0,0,0,0,100,0,4250,7750,9500,13250,11,15496,0,0,2,0,0,0,'Chained Abomination - In Combat - Cast ''Cleave'' on Victim'),
(30689,0,1,0,0,0,100,0,2500,5000,2500,5000,11,50335,0,0,2,0,0,0,'Chained Abomination - In Combat - Cast ''Scourge Hook'' on Victim'),
(31255,0,0,0,0,0,100,0,5200,9500,11750,16250,11,60960,0,0,1,0,0,0,'Saronite Shaper - In Combat - Cast ''War Stomp'' on Self'),
(31322,0,0,0,0,0,100,0,5200,9500,11750,16250,11,60960,0,0,1,0,0,0,'Saronite Shaper - In Combat - Cast ''War Stomp'' on Self'),
(31815,0,0,0,0,0,100,0,3500,5750,7500,9250,11,36405,0,0,1,0,0,0,'Bone Giant - In Combat - Cast ''Stomp'' on Self'),
(31843,0,0,0,0,0,100,0,3200,5500,7750,13250,11,48374,0,0,2,0,0,0,'Reanimated Miner - In Combat - Cast ''Puncture Wound'' on Victim'),
(31843,0,1,0,0,0,100,0,6500,8250,11500,16250,11,43104,0,0,2,0,0,0,'Reanimated Miner - In Combat - Cast ''Deep Wound'' on Victim'),
(32267,0,0,0,0,0,100,0,3200,5500,7750,13250,11,48374,0,0,2,0,0,0,'Animated Laborer - In Combat - Cast ''Puncture Wound'' on Victim'),
(32505,0,0,0,4,0,100,0,0,0,0,0,11,36788,0,0,1,0,0,0,'Vargul Wanderer - On Aggro - Cast ''Diminish Soul'' on Self');
