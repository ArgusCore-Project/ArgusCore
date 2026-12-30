-- Neltharion's Lair: 46 creature templates had the friendly faction 35
-- (the default of a template that never got one). Each gets its own faction.

-- faction 14: Drogbar, Rockbait Fisher, Sticky Vehicle Stalker, Ularogg Cragshaper
UPDATE `creature_template` SET `faction` = 14 WHERE `faction` = 35 AND `entry` IN (
    91004, 100713, 111865, 113206, 113506);

-- faction 16:
--   Angry Crowd, Blightshard Shaper, Burning Geode, Dargrul, Emberhusk Dominator, Embershard
--   Scorpion, Kraxa, Mightstone Breaker, Naraxas, Rockback Gnasher, Rockback Snapper, Rockbound
--   Pelter, Rockbound Trapper, Rokmora, Stoneclaw Grubmaster, Tarspitter Lurker, Tarspitter Slug,
--   Ularogg Cragshaper, Understone Demolisher, Understone Drudge, Understone Drummer, Vileshard
--   Chunk, Vileshard Crawler, Vileshard Hulk
UPDATE `creature_template` SET `faction` = 16 WHERE `faction` = 35 AND `entry` IN (
    90997, 90998, 91000, 91001, 91003, 91005, 91006, 91007, 91008, 92350, 92610, 96247,
    98406, 101437, 101438, 102232, 102253, 102287, 102404, 102430, 103271, 103459, 105300, 105633,
    105636, 105720, 105766, 105778, 109137, 113537, 113998);

-- faction 31: Blaze, Scaly, Slinky, Sparky, Turbax, Whipsnap
UPDATE `creature_template` SET `faction` = 31 WHERE `faction` = 35 AND `entry` IN (
    105742, 105743, 105744, 111861, 111882, 113204);

-- faction 190: Drums of War, Empty Barrel
UPDATE `creature_template` SET `faction` = 190 WHERE `faction` = 35 AND `entry` IN (
    92387, 92473);

-- faction 2156: Razormouth
UPDATE `creature_template` SET `faction` = 2156 WHERE `faction` = 35 AND `entry` IN (
    98384);

-- faction 2753: Slimetail
UPDATE `creature_template` SET `faction` = 2753 WHERE `faction` = 35 AND `entry` IN (
    105741);
