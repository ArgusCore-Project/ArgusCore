-- Shattered Halls: Shattered Hand Legionnaire combat abilities.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (16700);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (16700);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(16700,0,0,0,0,0,100,0,1500,5000,240000,240000,11,30472,0,0,1,0,0,0,'Shattered Hand Legionnaire - In Combat - Cast ''Aura of Discipline'' on Self'),
(16700,0,1,0,13,0,100,0,10000,15000,0,0,11,15615,0,0,2,0,0,0,'Shattered Hand Legionnaire - On Victim Casting - Cast ''Pummel'' on Victim');
