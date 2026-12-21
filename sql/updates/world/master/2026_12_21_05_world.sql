-- Kezan: 35075 Kezan Citizen uses the same script as 35063 (npc_kezan_citizen): the crowd in the stands of the football
-- pitch emotes and throws Kaja'Cola cans as on a retail sniff, whichever of the two entries a spectator is. Its one
-- SmartAI row (a random emote on gossip hello: talk, wave, exclamation, question) moves into the script unchanged.
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'npc_kezan_citizen' WHERE `entry` = 35075;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 35075 AND `source_type` = 0;
