-- Li the Tamer (68986): stood without her idle emotes.
-- Retail sniff: she plays one emote every 30.3 s while the player is near; seen were 3 (4x), 17 (2x), 23 (2x), 21 and 94.
-- Reconstructed: one of these five at random every 30.3 s.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=68986 AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid`=68986 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(68986,0,0,0,1,0,100,0,30300,30300,30300,30300,0,10,3,17,23,21,94,0,1,0,0,0,'Li the Tamer - Out of Combat - Play Random Emote');
