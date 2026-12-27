-- Aysa Cloudsinger (55595) in the Chamber of Whispers: she did not call out to Dafeng.
-- Retail sniff 16:19:54-56: 1.45 s after the player enters area trigger 7037 (Dafeng, the Spirit of Air, 29785, in
-- progress) she says "Dafeng! What's wrong? Why are you hiding back here?" (broadcast text 54362, sound 27403, emote 1).
-- The line is linked behind the trigger's existing actions, so it comes at once instead of 1.45 s later.
DELETE FROM `creature_text` WHERE `CreatureID`=55595 AND `GroupID`=0;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(55595,0,0,'Dafeng! What''s wrong? Why are you hiding back here?',12,0,100,1,0,27403,0,54362,0,'Aysa Cloudsinger');

UPDATE `smart_scripts` SET `link`=2 WHERE `entryorguid`=7037 AND `source_type`=2 AND `id`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=7037 AND `source_type`=2 AND `id`=2;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(7037,2,2,0,61,0,100,0,0,0,0,0,0,1,0,0,1,19,55595,60,0,'Areatrigger (Chamber of Whispers) - Linked - Aysa Cloudsinger Talk 0');
