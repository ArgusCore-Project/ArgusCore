-- Kezan and the Lost Isles: NPCs that talk, cheer, drink or work in short repeated emotes on retail.
-- Emotes and pauses per NPC from a retail sniff (12.1.7.71586).
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` IN (35778, 35780, 36466, 36518, 36524, 38745, 48984) AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `id` = 0 AND `entryorguid` IN (-392274, -392278, -392298, -392302, -392308, -392309, -392313, -393537, -393539, -393552, -252033, 35778, 35780, 36524, 36518, 36466);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(-392274, 0, 0, 0, '', 1, 0, 100, 0, 5000, 7500, 5000, 7500, 0, '', 10, 1, 25, 274, 6, 273, 5, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Kezan Citizen - Out of Combat - Play Random Emote (1, 25, 274, 6, 273, 5)'),
(-392278, 0, 0, 0, '', 1, 0, 100, 0, 5000, 7500, 5000, 7500, 0, '', 10, 1, 273, 6, 25, 5, 274, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Kezan Citizen - Out of Combat - Play Random Emote (1, 273, 6, 25, 5, 274)'),
(-392298, 0, 0, 0, '', 1, 0, 100, 0, 5000, 7500, 5000, 7500, 0, '', 10, 273, 6, 1, 25, 5, 274, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Kezan Citizen - Out of Combat - Play Random Emote (273, 6, 1, 25, 5, 274)'),
(-392302, 0, 0, 0, '', 1, 0, 100, 0, 5000, 7500, 5000, 7500, 0, '', 10, 5, 6, 25, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Kezan Citizen - Out of Combat - Play Random Emote (5, 6, 25)'),
(-392308, 0, 0, 0, '', 1, 0, 100, 0, 5000, 7500, 5000, 7500, 0, '', 10, 274, 1, 5, 273, 25, 6, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Kezan Citizen - Out of Combat - Play Random Emote (274, 1, 5, 273, 25, 6)'),
(-392309, 0, 0, 0, '', 1, 0, 100, 0, 5000, 7500, 5000, 7500, 0, '', 5, 467, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Kezan Citizen - Out of Combat - Play Emote 467'),
(-392313, 0, 0, 0, '', 1, 0, 100, 0, 5000, 7500, 5000, 7500, 0, '', 10, 5, 273, 274, 1, 6, 25, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Kezan Citizen - Out of Combat - Play Random Emote (5, 273, 274, 1, 6, 25)'),
(-393537, 0, 0, 0, '', 1, 0, 100, 0, 5000, 7500, 5000, 7500, 0, '', 10, 5, 273, 25, 1, 274, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Kezan Citizen - Out of Combat - Play Random Emote (5, 273, 25, 1, 274)'),
(-393539, 0, 0, 0, '', 1, 0, 100, 0, 5000, 7500, 5000, 7500, 0, '', 10, 273, 274, 6, 1, 5, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Kezan Citizen - Out of Combat - Play Random Emote (273, 274, 6, 1, 5)'),
(-393552, 0, 0, 0, '', 1, 0, 100, 0, 5000, 7500, 5000, 7500, 0, '', 10, 5, 25, 1, 273, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Kezan Citizen - Out of Combat - Play Random Emote (5, 25, 1, 273)'),
(-252033, 0, 0, 0, '', 1, 0, 100, 0, 7500, 30000, 7500, 30000, 0, '', 5, 14, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Troll Worker - Out of Combat - Play Emote 14'),
(35778, 0, 0, 0, '', 1, 0, 100, 0, 9500, 30000, 9500, 30000, 0, '', 10, 5, 4, 11, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Evol Fingers - Out of Combat - Play Random Emote (5, 4, 11)'),
(35780, 0, 0, 0, '', 1, 0, 100, 0, 11000, 30000, 11000, 30000, 0, '', 10, 4, 5, 11, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Fizz Lighter - Out of Combat - Play Random Emote (4, 5, 11)'),
(36524, 0, 0, 0, '', 1, 0, 100, 0, 3500, 7500, 3500, 7500, 0, '', 10, 11, 1, 273, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Slinky Sharpshiv - Out of Combat - Play Random Emote (11, 1, 273)'),
(36518, 0, 0, 0, '', 1, 0, 100, 0, 3500, 7500, 3500, 7500, 0, '', 10, 5, 6, 273, 274, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Bamm Megabomb - Out of Combat - Play Random Emote (5, 6, 273, 274)'),
(36466, 0, 0, 0, '', 1, 0, 100, 0, 3500, 7500, 3500, 7500, 0, '', 10, 25, 274, 11, 273, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Brett "Coins" McQuid - Out of Combat - Play Random Emote (25, 274, 11, 273)');
