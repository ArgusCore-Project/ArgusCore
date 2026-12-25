-- Howling Fjord: combat abilities for 6 creatures that had no AI and never cast their spells.
-- Only creatures without an AIName or ScriptName are touched; every spell exists in 7.3.5.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (23874,23932,24169,24340,24546,24871);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (23874,23932,24169,24340,24546,24871);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(23874,0,0,0,1,0,100,0,4000,6000,4000,6000,11,33907,32,0,1,0,0,0,'Thornvine Creeper - Out of Combat - Cast ''Thorns'' on Self'),
(23874,0,1,0,0,0,100,0,4000,6000,12000,16000,11,31287,0,0,2,0,0,0,'Thornvine Creeper - In Combat - Cast ''Entangling Roots'' on Victim'),
(23932,0,0,0,0,0,100,0,6000,8000,12000,14000,11,42870,0,0,2,0,0,0,'Yanis the Mystic - In Combat - Cast ''Throw Dragonflayer Harpoon'' on Victim'),
(23932,0,1,0,0,0,100,0,2000,4000,16000,18000,11,58747,0,0,5,25,0,0,'Yanis the Mystic - In Combat - Cast ''Intercept'' on Random Hostile'),
(24169,0,0,0,0,0,100,0,6000,8000,12000,14000,11,48245,0,0,2,0,0,0,'Dragonflayer Lieutenant - In Combat - Cast ''Head Slash'' on Victim'),
(24169,0,1,0,0,0,100,0,10000,14000,18000,25000,11,48250,0,0,1,0,0,0,'Dragonflayer Lieutenant - In Combat - Cast ''Risky Feint'' on Self'),
(24340,0,0,0,0,0,100,0,2000,5000,6000,8000,11,49742,0,0,2,0,0,0,'Rampaging Earth Elemental - In Combat - Cast ''Call Boulder'' on Victim'),
(24546,0,0,0,0,0,100,0,2000,4000,2000,12000,11,49956,0,0,2,0,0,0,'Rotgill - In Combat - Cast ''Searing Wound'' on Victim'),
(24546,0,1,0,2,0,100,1,0,25,0,0,11,8599,0,0,1,0,0,0,'Rotgill - Between 0-25% Health - Cast ''Enrage'' on Self'),
(24871,0,0,0,0,0,100,0,10000,30000,30000,60000,11,49841,32,0,2,0,0,0,'Risen Vrykul Ancestor - In Combat - Cast ''Perturbing Strike'' on Victim');
