-- Aysa Cloudsinger (64506), Battle for the Skies: she was silent when Zhao-Ren was brought down.
-- Retail sniff: each time the fireworks ground Zhao-Ren (Stunned by Fireworks, 125992) she calls out, first
-- "You've done it! ..." (broadcast text 64767, sound 27381), the second time "It's down! ..." (64768, sound 27382).
-- Both lines sit in one text group, so which of the two is spoken is random here instead of ordered.
-- Not part of this fix: "That's the way to do it!" (64766, sound 27380), heard once mid-fight with no visible trigger.
DELETE FROM `creature_text` WHERE `CreatureID`=64506;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(64506,0,0,'You''ve done it!  Now quickly, lets attack it while it''s grounded.',12,0,100,0,0,27381,0,64767,0,'Aysa Cloudsinger'),
(64506,0,1,'It''s down!  Let''s finish it off.',12,0,100,0,0,27382,0,64768,0,'Aysa Cloudsinger');

DELETE FROM `smart_scripts` WHERE `entryorguid`=64506 AND `source_type`=0 AND `id`=5;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(64506,0,5,0,38,0,100,0,1,1,0,0,0,1,0,0,0,1,0,0,0,'Aysa Cloudsinger - On Data 1 1 Set - Talk 0');
