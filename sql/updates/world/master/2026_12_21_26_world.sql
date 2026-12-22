-- Life of the Party (14113, 14153): the outfit (66927 female, 66928 male) force-casts Life of the Party: Outfit -
-- Secondary (66985), which disarms main hand, off hand and ranged. Only the outfit was removed when the quest ended,
-- so the player stayed disarmed. Removing the outfit now removes 66985 too.
DELETE FROM `spell_linked_spell` WHERE `spell_trigger` IN (-66927, -66928) AND `spell_effect` = -66985;
INSERT INTO `spell_linked_spell` (`spell_trigger`, `spell_effect`, `type`, `comment`) VALUES
(-66927, -66985, 0, 'Life Of The Party: Outfit - Female removed - remove Outfit - Secondary'),
(-66928, -66985, 0, 'Life of the Party: Outfit - Male removed - remove Outfit - Secondary');

-- Pirate Party Crashers (14115): the guests (35202) cower and run about in panic as on retail
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'npc_kezan_panicked_partygoer' WHERE `entry` = 35202;
