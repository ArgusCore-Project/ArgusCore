-- Dafeng, the Spirit of Air (29785): "Locate Dafeng" was never credited and the Frightened Winds never blew.
-- Retail sniff: entering area trigger 7037 behind the wind chamber credits Air Chamber Crossed Credit (55666; no spell
-- carries this credit) and Dafeng (55592) casts Forcecast Trigger Aysa Wind Chamber Rear (104616) on the player, whose
-- triggered spell 104615 hits Aysa Cloudsinger (55595). The Frightened Winds (55665) alternate every 10.9 s between
-- Frightened Winds Aura (104333, hits everything in the passage once a second) and Frightened Winds Offtime Aura (105678).
DELETE FROM `areatrigger_scripts` WHERE `entry`=7037;
INSERT INTO `areatrigger_scripts` (`entry`,`ScriptName`) VALUES
(7037,'SmartTrigger');

UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=55665;
DELETE FROM `smart_scripts` WHERE (`entryorguid`=7037 AND `source_type`=2) OR (`entryorguid`=55665 AND `source_type`=0);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(7037,2,0,1,46,0,100,0,0,0,0,0,0,33,55666,0,0,0,0,7,0,0,0,'Areatrigger (Chamber of Whispers) - On Trigger - Quest Credit ''Dafeng, the Spirit of Air'''),
(7037,2,1,0,61,0,100,0,0,0,0,0,0,86,104616,2,10,451599,55592,7,0,0,0,'Areatrigger (Chamber of Whispers) - Linked - Dafeng Cast ''Forcecast Trigger Aysa Wind Chamber Rear'' on Invoker'),
(55665,0,0,1,1,0,100,0,0,0,21780,21780,0,28,105678,0,0,0,0,1,0,0,0,'Frightened Winds - Out of Combat - Remove Aura ''Frightened Winds Offtime Aura'''),
(55665,0,1,0,61,0,100,0,0,0,0,0,0,11,104333,0,0,0,0,1,0,0,0,'Frightened Winds - Linked - Cast ''Frightened Winds Aura'''),
(55665,0,2,3,1,0,100,0,10890,10890,21780,21780,0,28,104333,0,0,0,0,1,0,0,0,'Frightened Winds - Out of Combat - Remove Aura ''Frightened Winds Aura'''),
(55665,0,3,0,61,0,100,0,0,0,0,0,0,11,105678,0,0,0,0,1,0,0,0,'Frightened Winds - Linked - Cast ''Frightened Winds Offtime Aura''');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=7037 AND `SourceId`=2;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=104615;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,7037,2,0,47,0,29785,8,0,0,0,0,'','Areatrigger 7037 triggers only while Quest 29785 is in progress'),
(13,1,104615,0,0,31,0,3,55595,0,0,0,0,'','Trigger Aysa Wind Chamber Rear - target Aysa Cloudsinger');
