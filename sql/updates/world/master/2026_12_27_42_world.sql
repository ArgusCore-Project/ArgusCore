-- Horde Druid (60770): no abilities; it only used its melee swing.
-- Retail sniff, timers measured from the start of each fight:
--   Wrath (117767) on its victim, first after 0.8-3.2 s, every 2.4-2.5 s
--   Healing Touch (117765) on itself, first after 0.5-9.9 s, every 14.0-15.0 s
-- Not part of this fix: Drink Mana Potion (94527) and the rescue click (117950 / 117932) of The Healing of Shen-zin Su.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (60770) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (60770) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(60770,0,0,0,0,0,100,0,800,3200,2400,2500,0,11,117767,0,0,2,0,0,0,'Horde Druid - In Combat - Cast ''Wrath'''),
(60770,0,1,0,0,0,100,0,500,9900,14000,15000,0,11,117765,0,0,1,0,0,0,'Horde Druid - In Combat - Cast ''Healing Touch''');
