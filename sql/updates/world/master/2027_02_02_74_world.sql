-- Black Rook Hold: 2 creature templates had the friendly faction 35
-- (the default of a template that never got one). Each gets its own faction.

-- faction 16: Ancient Widow, Quivering Egg Sac
UPDATE `creature_template` SET `faction` = 16 WHERE `faction` = 35 AND `entry` IN (
    98637, 111193);
