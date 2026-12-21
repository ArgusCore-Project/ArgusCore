-- Kezan, Good Help is Hard to Find (14069): 34830 Defiant Troll after the shocker (66306), as on a retail sniff
-- (12.1.7.71586, 2026-12-21, all eight trolls the player put to work): the troll faces the player, plays sound 12007
-- (ForestTrollMaleWoundCrit) and a one-shot exclamation, starts to run 2.3 to 3.3 seconds later, gets 13 to 24 yards
-- away, and despawns 5.8 to 7.1 seconds after the shock.
-- Ours started the random move with distance 0, which makes the creature stand idle: the troll never left.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 3483000 AND `source_type` = 9;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`,
    `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action_type`, `action_param1`, `action_param2`, `action_param3`,
    `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(3483000, 9, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 83, 16777216, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Defiant Troll - actionlist - remove npc_spellclick_spells flag'),
(3483000, 9, 1, 0, 0, 0, 100, 0, 0, 0, 0, 0, 28, 45111, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Defiant Troll - actionlist - remove Enrage (45111)'),
(3483000, 9, 2, 0, 0, 0, 100, 0, 0, 0, 0, 0, 28, 62248, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Defiant Troll - actionlist - remove sleep (62248)'),
(3483000, 9, 3, 0, 0, 0, 100, 0, 0, 0, 0, 0, 17, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Defiant Troll - actionlist - clear emote state'),
(3483000, 9, 4, 0, 0, 0, 100, 0, 0, 0, 0, 0, 33, 34830, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Defiant Troll - actionlist - give quest credit (34830)'),
(3483000, 9, 5, 0, 0, 0, 100, 0, 0, 0, 0, 0, 66, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Defiant Troll - actionlist - face invoker'),
(3483000, 9, 6, 0, 0, 0, 100, 0, 0, 0, 0, 0, 5, 5, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Defiant Troll - actionlist - play emote exclamation'),
(3483000, 9, 7, 0, 0, 0, 100, 0, 0, 0, 0, 0, 4, 12007, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Defiant Troll - actionlist - play sound 12007'),
(3483000, 9, 8, 0, 0, 0, 100, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Defiant Troll - actionlist - say text 0'),
(3483000, 9, 9, 0, 0, 0, 100, 0, 2500, 2500, 0, 0, 114, 20, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Defiant Troll - actionlist - run off (random move 20 yd)'),
(3483000, 9, 10, 0, 0, 0, 100, 0, 4000, 4000, 0, 0, 41, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Defiant Troll - actionlist - despawn');

-- The troll runs, not walks, when it leaves (random movement type AlwaysRun); it only moves at random after the shock.
DELETE FROM `creature_template_movement` WHERE `CreatureId` = 34830;
INSERT INTO `creature_template_movement` (`CreatureId`, `HoverInitiallyEnabled`, `Chase`, `Random`, `InteractionPauseTimer`) VALUES
(34830, NULL, NULL, 2, NULL);
