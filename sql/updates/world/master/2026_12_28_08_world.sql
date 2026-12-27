-- Morning Breeze Villager (57419), spawns 451450, 451445, 451475, 451470, 451469, 451455: stood silent instead of chatting.
-- Retail sniff: these six villagers stand in three pairs and play emote 396, 273 or 5 (226 / 155 / 78 times seen),
-- 2.4 s apart at the shortest, 3.6 s in the median. The other eight spawns never emote.
-- Reconstructed: one of the three emotes at random (396 three times, 273 twice, 5 once in the pool) every 2.4-7.3 s.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=57419 AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (-451450,-451445,-451475,-451470,-451469,-451455) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(-451450,0,0,0,1,0,100,0,2400,7300,2400,7300,0,10,396,396,396,273,273,5,1,0,0,0,'Morning Breeze Villager - Out of Combat - Play Random Emote'),
(-451445,0,0,0,1,0,100,0,2400,7300,2400,7300,0,10,396,396,396,273,273,5,1,0,0,0,'Morning Breeze Villager - Out of Combat - Play Random Emote'),
(-451475,0,0,0,1,0,100,0,2400,7300,2400,7300,0,10,396,396,396,273,273,5,1,0,0,0,'Morning Breeze Villager - Out of Combat - Play Random Emote'),
(-451470,0,0,0,1,0,100,0,2400,7300,2400,7300,0,10,396,396,396,273,273,5,1,0,0,0,'Morning Breeze Villager - Out of Combat - Play Random Emote'),
(-451469,0,0,0,1,0,100,0,2400,7300,2400,7300,0,10,396,396,396,273,273,5,1,0,0,0,'Morning Breeze Villager - Out of Combat - Play Random Emote'),
(-451455,0,0,0,1,0,100,0,2400,7300,2400,7300,0,10,396,396,396,273,273,5,1,0,0,0,'Morning Breeze Villager - Out of Combat - Play Random Emote');
