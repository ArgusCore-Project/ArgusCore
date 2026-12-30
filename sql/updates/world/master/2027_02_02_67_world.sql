-- Blackfathom Deeps: 52 creature templates had the friendly faction 35
-- (the default of a template that never got one). Each gets its own faction.

-- faction 14: Aku'mai
UPDATE `creature_template` SET `faction` = 14 WHERE `faction` = 35 AND `entry` IN (
    75408);

-- faction 16: Guardian of the Deep
UPDATE `creature_template` SET `faction` = 16 WHERE `faction` = 35 AND `entry` IN (
    74508, 75410);

-- faction 18:
--   Blindlight Bilefin, Blindlight Murloc, Blindlight Razorjaw, Blindlight Rotmouth, Deep Terror,
--   Thruk
UPDATE `creature_template` SET `faction` = 18 WHERE `faction` = 35 AND `entry` IN (
    74505, 74719, 74720, 74984, 75463, 75640, 75641, 75642, 75643, 75658, 75980);

-- faction 128:
--   Aku'mai, Aku'mai the Devourer, Deep Terror, Domina, Executioner Gore, Gelihast, Ghamoo-Ra,
--   Lady Sarevess, Pahboo-Ra, Subjugator Kor'ul, Twilight Aquamancer, Twilight Disciple, Twilight
--   Lord Bathiel, Twilight Shadow, Twilight Shadowmage, Twilight Storm Mender, Twilight Tormentor
UPDATE `creature_template` SET `faction` = 128 WHERE `faction` = 35 AND `entry` IN (
    74351, 74353, 74363, 74380, 74382, 74446, 74476, 74518, 74565, 74728, 74747, 74980,
    74983, 74988, 74989, 75011, 75012, 75034, 75046, 75058, 75155, 75158, 75285, 75286,
    75550, 75553, 76005, 76012, 76036, 76037, 76038, 76039, 76954, 77232);

-- faction 190: Bloodtail Grouper, Blue Shale Crawler
UPDATE `creature_template` SET `faction` = 190 WHERE `faction` = 35 AND `entry` IN (
    74724, 75522);

-- faction 350: Razorshell Snapjaw
UPDATE `creature_template` SET `faction` = 350 WHERE `faction` = 35 AND `entry` IN (
    74722);

-- faction 2000: Blue Shale Crawler
UPDATE `creature_template` SET `faction` = 2000 WHERE `faction` = 35 AND `entry` IN (
    74509);
