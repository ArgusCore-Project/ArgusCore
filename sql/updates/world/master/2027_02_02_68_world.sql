-- Return to Karazhan: 75 creature templates had the friendly faction 35
-- (the default of a template that never got one). Each gets its own faction.

-- faction 14: Command Ship, Dancing Vehicle Stalker, Mana Devourer, Web
UPDATE `creature_template` SET `faction` = 14 WHERE `faction` = 35 AND `entry` IN (
    114252, 114913, 114938, 115030, 115032, 115033, 115034, 115057, 115118, 115123, 115124, 116494);

-- faction 16:
--   Abstract Nullifier, Ancient Tome, Arcane Warden, Arcanid, Backup Singer, Baron Rafe Dreuger,
--   Bishop, Burning Tiles, Chest Board, Coldmist Widow, Damaged Golem, Erudite Slayer, Fel Bat,
--   Forlorn Spirit, Ghostly Baker, Ghostly Chef, Ghostly Philanthropist, Ghostly Steward, Infused
--   Pyromancer, King, Knight, Lady Catriona Von'Indi, Lady Keira Berrybuck, Lord Crispin Ference,
--   Maiden of Virtue, Mana Confluence, Mana-Gorged Wyrm, Moroes, Phantom Guardsman, Phantom Guest,
--   Queen, Rat, Reformed Maiden, Rook, Shrieking Terror, Skeletal Hound, Skeletal Usher, Skeletal
--   Waiter, Spectral Apprentice, Spectral Attendant, Spectral Charger, Spectral Journeyman,
--   Spectral Patron, Spectral Retainer, Spectral Sentry, Spectral Stable Hand, Spectral Valet,
--   Spider, The Curator, Undying Servant, Virtuous Lady, Wholesome Hostess, Wrathguard
--   Flamebringer
UPDATE `creature_template` SET `faction` = 16 WHERE `faction` = 35 AND `entry` IN (
    113971, 114247, 114312, 114317, 114318, 114319, 114321, 114334, 114338, 114364, 114541, 114542,
    114544, 114624, 114625, 114626, 114627, 114628, 114629, 114632, 114633, 114634, 114636, 114637,
    114714, 114715, 114716, 114783, 114792, 114794, 114796, 114801, 114802, 114803, 114804, 115019,
    115020, 115386, 115388, 115395, 115401, 115402, 115406, 115407, 115417, 115418, 115419, 115484,
    115486, 115488, 115746, 115757, 115765, 116549, 116550);

-- faction 31: Rat
UPDATE `creature_template` SET `faction` = 31 WHERE `faction` = 35 AND `entry` IN (
    116495);

-- faction 190: Spider
UPDATE `creature_template` SET `faction` = 190 WHERE `faction` = 35 AND `entry` IN (
    116491);

-- faction 1375: Dreadbeast, Greater Shadowbat, Shadowbat, Shadowbeast
UPDATE `creature_template` SET `faction` = 1375 WHERE `faction` = 35 AND `entry` IN (
    115059, 115061, 115062, 115063);

-- faction 1683: Image of Medivh
UPDATE `creature_template` SET `faction` = 1683 WHERE `faction` = 35 AND `entry` IN (
    115038);

-- faction 2780: Shadow Spitter
UPDATE `creature_template` SET `faction` = 2780 WHERE `faction` = 35 AND `entry` IN (
    115734);
