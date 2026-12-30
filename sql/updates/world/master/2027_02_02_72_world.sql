-- Assault on Violet Hold: 14 creature templates had the friendly faction 35
-- (the default of a template that never got one). Each gets its own faction.

-- faction 14: Lyndras, Taldath the Destroyer, Web Invisible Stalker
UPDATE `creature_template` SET `faction` = 14 WHERE `faction` = 35 AND `entry` IN (
    102489, 102620, 104529);

-- faction 16:
--   Anub'esset, Blood-Princess Thal'ena, Festerface, Millificent Manastorm, Mindflayer Kaahrj,
--   Sael'orn
UPDATE `creature_template` SET `faction` = 16 WHERE `faction` = 35 AND `entry` IN (
    101950, 101976, 101995, 102246, 102387, 102431);

-- faction 954: Prison Cell
UPDATE `creature_template` SET `faction` = 954 WHERE `faction` = 35 AND `entry` IN (
    102671);

-- faction 974: Shivermaw
UPDATE `creature_template` SET `faction` = 974 WHERE `faction` = 35 AND `entry` IN (
    101951);

-- faction 1718: Violet Hold Guard
UPDATE `creature_template` SET `faction` = 1718 WHERE `faction` = 35 AND `entry` IN (
    102266);

-- faction 1720: Eredar Invader, Felguard Destroyer
UPDATE `creature_template` SET `faction` = 1720 WHERE `faction` = 35 AND `entry` IN (
    102270, 102272);
