-- Scarlet Halls: the Books (59209) of Flameweaver Koegler's room cannot be
-- selected or attacked, but were hostile level 86 creatures without the
-- "never aggressive" flag and hit whoever walked past the shelves.
UPDATE `creature_template` SET `flags_extra` = `flags_extra` | 2 WHERE `entry` = 59209;
