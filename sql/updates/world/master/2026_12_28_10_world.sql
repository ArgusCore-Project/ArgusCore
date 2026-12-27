-- Water Pincer (60411): never played its idle animation.
-- Retail sniff: 29 of 33 spawns play one-shot anim kit 2354 out of combat, 8.4-9.7 s apart (172 times seen).
DELETE FROM `smart_scripts` WHERE `entryorguid`=60411 AND `source_type`=0 AND `id`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(60411,0,1,0,1,0,100,0,8400,9700,8400,9700,0,128,2354,0,0,0,0,0,1,0,0,0,'Water Pincer - Out of Combat - Play One Shot Anim Kit 2354');
