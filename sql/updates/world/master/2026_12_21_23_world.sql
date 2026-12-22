-- Life of the Party (14113, 14153): the second Kezan Partygoer (35186) counts for the quest as on retail, where giving
-- it what it wants credits a Partygoer entertained (35175) just like the first. Its SmartAI listened for the need auras
-- as if they were the party spells and gave no credit; it now uses the same script as 35175.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 35186 AND `source_type` = 0;
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'npc_kezan_partygoer' WHERE `entry` = 35186;
