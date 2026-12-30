-- Eye of Azshara: 8 creature templates had the friendly faction 35
-- (the default of a template that never got one). Each gets its own faction.

-- faction 14: Call the Seas, Lightning Stalker, Sinkhole, Weatherman
UPDATE `creature_template` SET `faction` = 14 WHERE `faction` = 35 AND `entry` IN (
    97063, 97263, 97713, 97844);

-- faction 16: Cove Seagull, Sand Dune
UPDATE `creature_template` SET `faction` = 16 WHERE `faction` = 35 AND `entry` IN (
    97853, 99901);

-- faction 190: Brightscale Darters, Skittering Softshell
UPDATE `creature_template` SET `faction` = 190 WHERE `faction` = 35 AND `entry` IN (
    99908, 100688);
