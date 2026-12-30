-- Deadmines, normal difficulty: 26 creatures carried melee damage modifiers of 5 to
-- 57.5 (Ogre Bodyguard 15, Glubtok 16, Defias Reaper 21, Helix Gearbreaker 57.5 at
-- an attack time of 0.5 s). With the 7.3.5 base damage of a level 14-16 creature an
-- Ogre Bodyguard hit a level 17 tank with 2,000 health for about 1,100.
-- The elite creatures of the other level 15-25 dungeons (Ragefire Chasm, Wailing
-- Caverns, Shadowfang Keep, Stockade, Gnomeregan, Razorfen Kraul) have 1.7 or 1, the
-- normal ones 1. Deadmines gets the same: 1.7 for elites and bosses, 1 for the rest.
-- These are values chosen to match the neighbouring dungeons, not measured ones.
-- Heroic rows are untouched. A row is only changed while it is above the new value.
-- Elite (old value): Foe Reaper 5000 17.7, Glubtok 16, Helix Gearbreaker 57.5, Lumbering Oaf 8.5
--   Defias Reaper 21, Defias Watcher 21, Admiral Ripsnarl 15, "Captain" Cookie 15
--   Ogre Henchman 15, Ogre Bodyguard 15, Goblin Overseer 15, Defias Blood Wizard 20.8
--   Defias Envoker 20.8, Defias Overseer 15, Defias Enforcer 15, Defias Shadowguard 17.9
--   Defias Squallshaper 20.8, Defias Pirate 15, Oaf Lackey 5
UPDATE `creature_template_difficulty` SET `DamageModifier` = 1.7 WHERE `DifficultyID` = 0 AND `DamageModifier` > 1.7 AND `Entry` IN (
    43778, 47162, 47296, 47297, 47403, 47404, 47626, 47739, 48230, 48262, 48279, 48417, 48418, 48421,
    48445, 48502, 48505, 48521, 48522);

-- Normal (old value): Defias Cannon 7, Mining Powder 7, Defias Miner 7, Defias Digger 7
--   Monstrous Parrot 7, Ol' Beaky 7, Sunwing Squawker 5
UPDATE `creature_template_difficulty` SET `DamageModifier` = 1 WHERE `DifficultyID` = 0 AND `DamageModifier` > 1 AND `Entry` IN (
    48266, 48284, 48419, 48420, 48447, 48450, 48451);
