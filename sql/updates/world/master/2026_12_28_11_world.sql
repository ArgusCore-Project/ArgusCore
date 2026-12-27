-- Plump Virmen (55483): stood idle instead of digging at the crops.
-- Retail sniff: 54 of the 59 spawns with any emote state update switch to emote state 173 for 3.6 s (3.2-3.7 s for the
-- middle half), then back to 0 for 2.4-3.6 s, over and over while out of combat.
-- The state is cleared on aggro so the animation cannot stay on during a fight.
DELETE FROM `smart_scripts` WHERE (`entryorguid`=55483 AND `source_type`=0 AND `id` IN (3,4)) OR (`entryorguid`=5548300 AND `source_type`=9);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(55483,0,3,0,1,0,100,0,2400,3600,6000,7200,0,80,5548300,0,0,0,0,0,1,0,0,0,'Plump Virmen - Out of Combat - Run Script'),
(55483,0,4,0,4,0,100,0,0,0,0,0,0,17,0,0,0,0,0,0,1,0,0,0,'Plump Virmen - On Aggro - Set Emote State 0'),
(5548300,9,0,0,0,0,100,0,0,0,0,0,0,17,173,0,0,0,0,0,1,0,0,0,'Plump Virmen - Script - Set Emote State 173'),
(5548300,9,1,0,0,0,100,0,3600,3600,0,0,0,17,0,0,0,0,0,0,1,0,0,0,'Plump Virmen - Script - Set Emote State 0');
