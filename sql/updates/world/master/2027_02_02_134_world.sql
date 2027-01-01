-- Eastern Kingdoms: NPCs that talk, cheer, drink or work in short repeated emotes on retail.
-- Emotes and pauses per NPC from a retail sniff (12.1.7.71586).
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` IN (2502, 25078, 25096, 52654) AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `id` = 0 AND `entryorguid` IN (52654, 2502, 25096, 25078);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(52654, 0, 0, 0, '', 1, 0, 100, 0, 2500, 16000, 2500, 16000, 0, '', 10, 1, 274, 5, 6, 273, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Bwemba - Out of Combat - Play Random Emote (1, 274, 5, 6, 273)'),
(2502, 0, 0, 0, '', 1, 0, 100, 0, 6000, 7500, 6000, 7500, 0, '', 5, 430, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, '"Shaky" Phillipe - Out of Combat - Play Emote 430'),
(25096, 0, 0, 0, '', 1, 0, 100, 0, 11000, 30000, 11000, 30000, 0, '', 5, 25, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Crewman Gearspinner - Out of Combat - Play Emote 25'),
(25078, 0, 0, 0, '', 1, 0, 100, 0, 2000, 25500, 2000, 25500, 0, '', 10, 273, 274, 66, 25, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Captain Krick Wrenchnozzle - Out of Combat - Play Random Emote (273, 274, 66, 25)');
