-- Deadmines, Glubtok: the creatures that carry the fire wall of the second phase
-- stood in the room as plain hostile level 85 creatures and attacked whoever
-- fought the boss, on normal difficulty too. They are passengers of the
-- Firewall Platter (48974 carries eight level 1 creatures, each of those four
-- level 2 creatures), cannot be fought and fight nobody.
-- The seat layout is the one of the 4.3.4 encounter, not sniffed on 7.3.5.

-- trigger (128) and never aggressive (2)
UPDATE `creature_template` SET `flags_extra` = `flags_extra` | 130 WHERE `entry` IN (48974, 48975, 48976, 49039, 49040, 49041, 49042);

DELETE FROM `npc_spellclick_spells` WHERE `npc_entry` IN (48974, 48975, 49039, 49040);
INSERT INTO `npc_spellclick_spells` (`npc_entry`, `spell_id`, `cast_flags`, `user_type`) VALUES
(48974, 46598, 1, 1),
(48975, 47020, 1, 1),
(49039, 47020, 1, 1),
(49040, 47020, 1, 1);

DELETE FROM `vehicle_template_accessory` WHERE `entry` IN (48974, 48975, 49039, 49040);
INSERT INTO `vehicle_template_accessory` (`entry`, `accessory_entry`, `seat_id`, `minion`, `description`, `summontype`, `summontimer`) VALUES
(48974, 48975, 0, 1, 'Glubtok Firewall Platter - Level 1a', 5, 0),
(48974, 49039, 1, 1, 'Glubtok Firewall Platter - Level 1b', 5, 0),
(48974, 49040, 2, 1, 'Glubtok Firewall Platter - Level 1c', 5, 0),
(48974, 49040, 3, 1, 'Glubtok Firewall Platter - Level 1c', 5, 0),
(48974, 48975, 4, 1, 'Glubtok Firewall Platter - Level 1a', 5, 0),
(48974, 49039, 5, 1, 'Glubtok Firewall Platter - Level 1b', 5, 0),
(48974, 49040, 6, 1, 'Glubtok Firewall Platter - Level 1c', 5, 0),
(48974, 49040, 7, 1, 'Glubtok Firewall Platter - Level 1c', 5, 0),
(48975, 48976, 0, 1, 'Glubtok Firewall Platter Level 1a - Level 2a', 5, 0),
(48975, 48976, 1, 1, 'Glubtok Firewall Platter Level 1a - Level 2a', 5, 0),
(48975, 48976, 4, 1, 'Glubtok Firewall Platter Level 1a - Level 2a', 5, 0),
(48975, 48976, 5, 1, 'Glubtok Firewall Platter Level 1a - Level 2a', 5, 0),
(49039, 49041, 0, 1, 'Glubtok Firewall Platter Level 1b - Level 2b', 5, 0),
(49039, 49041, 1, 1, 'Glubtok Firewall Platter Level 1b - Level 2b', 5, 0),
(49039, 49041, 4, 1, 'Glubtok Firewall Platter Level 1b - Level 2b', 5, 0),
(49039, 49041, 5, 1, 'Glubtok Firewall Platter Level 1b - Level 2b', 5, 0),
(49040, 49042, 0, 1, 'Glubtok Firewall Platter Level 1c - Level 2c', 5, 0),
(49040, 49042, 1, 1, 'Glubtok Firewall Platter Level 1c - Level 2c', 5, 0),
(49040, 49042, 4, 1, 'Glubtok Firewall Platter Level 1c - Level 2c', 5, 0),
(49040, 49042, 5, 1, 'Glubtok Firewall Platter Level 1c - Level 2c', 5, 0);
