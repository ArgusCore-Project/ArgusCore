-- Alliance Priest (60877): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Smite (117935) on its victim, first after 3.1-4.0 s, every 3.3-4.8 s
--   Greater Heal (117933) on itself, first after 9.1-17.2 s, every 14.5-17.8 s
-- Not part of this fix: Drink Mana Potion (94527) and the rescue click of The Healing of Shen-zin Su.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (60877) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (60877) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(60877,0,0,0,0,0,100,0,3100,4000,3300,4800,0,11,117935,0,0,2,0,0,0,'Alliance Priest - In Combat - Cast ''Smite'''),
(60877,0,1,0,0,0,100,0,9100,17200,14500,17800,0,11,117933,0,0,1,0,0,0,'Alliance Priest - In Combat - Cast ''Greater Heal''');
