-- Maw of Souls: 25 creature templates had the friendly faction 35
-- (the default of a template that never got one). Each gets its own faction.

-- faction 14:
--   Captured Runecarver, Captured Shieldmaiden, Helheim, Seacursed Rower, Ymiron, the Fallen King
UPDATE `creature_template` SET `faction` = 14 WHERE `faction` = 35 AND `entry` IN (
    96756, 101013, 102108, 102325, 102327, 103115);

-- faction 16:
--   Cursed Falke, Enslaved Shieldmaiden, Helarjar Champion, Helya, Night Watch Mariner, Runecarver
--   Slave, Seacursed Mistmender, Seacursed Soulkeeper, Seacursed Swiftblade, Shroud Hound,
--   Skeletal Warrior, The Grimewalker, Waterlogged Soul Guard
UPDATE `creature_template` SET `faction` = 16 WHERE `faction` = 35 AND `entry` IN (
    96759, 97097, 97119, 97163, 97182, 97185, 97200, 97365, 98919, 98973, 99188, 102104,
    102375, 102894, 102896, 114712);

-- faction 190: Deceased Sorcerer, Decrepit Runecarver, Fallen Shieldmaiden
UPDATE `creature_template` SET `faction` = 190 WHERE `faction` = 35 AND `entry` IN (
    102742, 102769, 102830);
