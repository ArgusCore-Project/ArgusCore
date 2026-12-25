-- Lost Isles sea creatures: their abilities as a user-supplied list of the zone gives them. Retail casts Vicious Bite once in the
-- sniff (timers our choice); Strange Tentacle's Shadow Bolt is not in the sniff (timers our choice).
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (33420,34763,36681) AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=33420 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=34763 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=36681 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(33420,0,0,0,0,0,100,0,0,2000,3500,5000,11,71812,0,0,0,2,0,0,0,'Strange Tentacle - In Combat - Cast Shadow Bolt'),
(34763,0,0,0,0,0,100,0,3000,6000,10000,14000,11,69203,0,0,0,2,0,0,0,'Daggertooth Shark - In Combat - Cast Vicious Bite'),
(36681,0,0,0,0,0,100,0,3000,6000,10000,14000,11,69203,0,0,0,2,0,0,0,'Ravenous Lurker - In Combat - Cast Vicious Bite');
