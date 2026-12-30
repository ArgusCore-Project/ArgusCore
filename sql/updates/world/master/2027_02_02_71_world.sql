-- Halls of Valor: 23 creature templates had the friendly faction 35
-- (the default of a template that never got one). Each gets its own faction.

-- faction 14: Eye of the Storm, Static Field
UPDATE `creature_template` SET `faction` = 14 WHERE `faction` = 35 AND `entry` IN (
    97795, 101758);

-- faction 16:
--   Angerhoof Bull, Arthfael, Chosen of Eyir, Ebonclaw Worg, Fenryr, Hymdall, Hyrja, Steeljaw
--   Grizzly, Storm Drake, Valarjar Marksman, Valarjar Purifier, Valarjar Runecarver, Valarjar
--   Shieldmaiden, Valarjar Trapper
UPDATE `creature_template` SET `faction` = 16 WHERE `faction` = 35 AND `entry` IN (
    94960, 95674, 95832, 95833, 96608, 96611, 96640, 96648, 96664, 96677, 96934, 97197,
    99891, 101638, 101640, 103801);

-- faction 190: Eyir, Halls of Valor, Mug of Mead
UPDATE `creature_template` SET `faction` = 190 WHERE `faction` = 35 AND `entry` IN (
    93628, 101712, 102423);

-- faction 1885: Valarjar Falconer
UPDATE `creature_template` SET `faction` = 1885 WHERE `faction` = 35 AND `entry` IN (
    99804);

-- faction 2575: Gildedfur Stag
UPDATE `creature_template` SET `faction` = 2575 WHERE `faction` = 35 AND `entry` IN (
    96609);
