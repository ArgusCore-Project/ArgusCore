-- Kezan: Hobart Grapplehammer's Micro Mechachicken show in the KTC Headquarters (chapter 1, phase 378)

-- Retail has one Micro Mechachicken on the testing platform; the world had four stacked on the same spot.
DELETE FROM `creature` WHERE `guid` IN (252136, 252231, 252239) AND `id`=48519;

-- Retail shows the chicken at normal size and without auras. 89125 (Grow) is a 20 s +120% scale aura and
-- 71423 is the Lost Isles egg quest's overload aura, so neither belongs on the spawn.
UPDATE `creature_template_addon` SET `auras`='' WHERE `entry`=48519;

-- The show's lines repeated on different intervals (each row's repeat was its start time + 355 s), so
-- after the first pass the lines drifted apart. All lines now share one 355 s cycle (our choice: the sniff
-- did not see a full cycle).
UPDATE `smart_scripts` SET `event_param3`=355000, `event_param4`=355000
    WHERE `entryorguid` IN (48494, 48496) AND `source_type`=0 AND `event_type`=60;

-- The opening as timed on retail, relative to "Prepare the Micro Mechachicken!" (kept at 5 s).
-- The lines after "I'll soon be revered..." keep their times: retail had at least 33 s without a line there.
UPDATE `smart_scripts` SET `event_param1`=7300,  `event_param2`=7300  WHERE `entryorguid`=48496 AND `source_type`=0 AND `id`=0;
UPDATE `smart_scripts` SET `event_param1`=13500, `event_param2`=13500 WHERE `entryorguid`=48496 AND `source_type`=0 AND `id`=1;
UPDATE `smart_scripts` SET `event_param1`=19500, `event_param2`=19500 WHERE `entryorguid`=48494 AND `source_type`=0 AND `id`=1;
UPDATE `smart_scripts` SET `event_param1`=26800, `event_param2`=26800 WHERE `entryorguid`=48496 AND `source_type`=0 AND `id`=2;
UPDATE `smart_scripts` SET `event_param1`=29200, `event_param2`=29200 WHERE `entryorguid`=48496 AND `source_type`=0 AND `id`=3;
UPDATE `smart_scripts` SET `event_param1`=31600, `event_param2`=31600 WHERE `entryorguid`=48494 AND `source_type`=0 AND `id`=2;
UPDATE `smart_scripts` SET `event_param1`=38200, `event_param2`=38200 WHERE `entryorguid`=48496 AND `source_type`=0 AND `id`=4;
UPDATE `smart_scripts` SET `event_param1`=39400, `event_param2`=39400 WHERE `entryorguid`=48494 AND `source_type`=0 AND `id`=3;
UPDATE `smart_scripts` SET `event_param1`=45400, `event_param2`=45400 WHERE `entryorguid`=48494 AND `source_type`=0 AND `id`=4;
UPDATE `smart_scripts` SET `event_param1`=51500, `event_param2`=51500 WHERE `entryorguid`=48494 AND `source_type`=0 AND `id`=5;

-- The chicken grows from "begins to grow" (140 s) until "quickly shrinks back to normal" (200 s), on the same
-- cycle as the lines. 89125 lasts 20 s, so it is recast every 20 s (our choice: the sniff did not reach this
-- part of the show). The explosion at 235 s is left out: no spell for it is known.
UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=48519;
DELETE FROM `smart_scripts` WHERE `entryorguid`=48519 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`,
    `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action_type`, `action_param1`, `action_param2`, `target_type`, `comment`) VALUES
(48519, 0, 0, 0, 60, 0, 100, 0, 140000, 140000, 355000, 355000, 11, 89125, 2, 1, 'Micro Mechachicken - On Update - Cast Micro Mechachicken: Grow'),
(48519, 0, 1, 0, 60, 0, 100, 0, 160000, 160000, 355000, 355000, 11, 89125, 2, 1, 'Micro Mechachicken - On Update - Cast Micro Mechachicken: Grow'),
(48519, 0, 2, 0, 60, 0, 100, 0, 180000, 180000, 355000, 355000, 11, 89125, 2, 1, 'Micro Mechachicken - On Update - Cast Micro Mechachicken: Grow'),
(48519, 0, 3, 0, 60, 0, 100, 0, 200000, 200000, 355000, 355000, 28, 89125, 0, 1, 'Micro Mechachicken - On Update - Remove Micro Mechachicken: Grow');

-- Brute Enforcer (35304): on retail they speak only when a player walks right past them (the sniff has two lines,
-- at 1.2 and 2.8 yd, one enforcer each time), never on a timer. 5 yd keeps it to the enforcer passed, and the
-- 60-90 s cooldown is our choice.
UPDATE `smart_scripts` SET `event_type`=10, `event_param1`=1, `event_param2`=5, `event_param3`=60000, `event_param4`=90000, `event_param5`=1,
    `comment`='Brute Enforcer - Within 5 yd OOC LoS - Say Line 0'
    WHERE `entryorguid`=35304 AND `source_type`=0 AND `id`=2;

-- Kaja'Cola (70478): the drink gives the 10 min buff, tosses the empty can and the player yells an idea
DELETE FROM `spell_script_names` WHERE `spell_id`=70478 AND `ScriptName`='spell_kezan_kaja_cola';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (70478, 'spell_kezan_kaja_cola');

-- Kezan: NPCs stacked on the very same spot. On the retail sniff each of these spots shows one NPC at a time (where
-- two guids share a spot they appear one after the other, as a phase change recreates the NPC). Removing the extra
-- copies brings the party to 70 Kezan Partygoers (retail shows up to 71 at once). For the three football-field citizen
-- pairs the copy kept is the one with the retail height and aura. No pool, spawn group, formation or guid script
-- uses these guids.
DELETE FROM `creature_addon` WHERE `guid` IN (252156,252166,252165,253728,252152,253721,252591,252520,252576,252637,252503,252515,252538,252554,252572,252590,252596,252617,252543,252558,252647,252529,252611,252525,252557,252567,252655,252581,252640,253286,253287,252579,252606,252622,252641,252583,252656,252597,251917);
DELETE FROM `creature` WHERE `guid` IN (252156,252166,252165,253728,252152,253721,252591,252520,252576,252637,252503,252515,252538,252554,252572,252590,252596,252617,252543,252558,252647,252529,252611,252525,252557,252567,252655,252581,252640,253286,253287,252579,252606,252622,252641,252583,252656,252597,251917) AND `map`=648;

-- Off to the Bank: Candy Cane (26712) and Chip Endale (26711) both offered their version, so a player got both.
-- Today's retail lets the player pick with "It's All in the Image" (90869), which 7.3.5 does not have; in 7.3.5 the
-- partner follows the player's gender: Candy Cane for male goblins, Chip Endale for female ones. Each chain then
-- continues on its own (26712 -> 14109 -> 14113, 26711 -> 14110 -> 14153).
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=19 AND `SourceEntry` IN (26711, 26712) AND `ConditionTypeOrReference`=20;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`,
    `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(19, 0, 26712, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, '', 'Off to the Bank (Candy Cane) - male goblins only'),
(19, 0, 26711, 0, 0, 20, 0, 1, 0, 0, 0, 0, 0, '', 'Off to the Bank (Chip Endale) - female goblins only');

-- Goblin Supermodels' gas fight on the shore (chapter 1, phase 378), as on the retail sniff: four ELM bunnies (24021)
-- channel Gas Fighter: Gas Hose (69821) on one supermodel each, and the supermodels spray Gas Fighter: Gas Stream
-- (69813) on the bunny (37046) standing at another supermodel's spot: 37056 at 37055's, 37057 at 37054's. The sniff
-- did not see 37054's and 37055's stream; they spray back at their opponent's spot (our choice). The supermodels
-- used to cast an unrelated Shadow Channelling at nothing.
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (37054, 37056, 37057) AND `source_type`=0 AND `id`=0 AND `action_param1`=51733;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (-251776, -251789, -251792, -251794, -251790, -251780, -251777, -251778) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`,
    `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action_type`, `action_param1`, `action_param2`, `target_type`, `target_param1`, `target_param2`, `comment`) VALUES
(-251789, 0, 0, 0, 1, 0, 100, 0, 3000, 3000, 0, 0, 11, 69821, 0, 10, 251780, 37055, 'ELM General Purpose Bunny - Out of Combat - Cast Gas Fighter: Gas Hose on Goblin Supermodel'),
(-251792, 0, 0, 0, 1, 0, 100, 0, 3000, 3000, 0, 0, 11, 69821, 0, 10, 251778, 37057, 'ELM General Purpose Bunny - Out of Combat - Cast Gas Fighter: Gas Hose on Goblin Supermodel'),
(-251794, 0, 0, 0, 1, 0, 100, 0, 3000, 3000, 0, 0, 11, 69821, 0, 10, 251790, 37054, 'ELM General Purpose Bunny - Out of Combat - Cast Gas Fighter: Gas Hose on Goblin Supermodel'),
(-251776, 0, 0, 0, 1, 0, 100, 0, 3000, 3000, 0, 0, 11, 69821, 0, 10, 251777, 37056, 'ELM General Purpose Bunny - Out of Combat - Cast Gas Fighter: Gas Hose on Goblin Supermodel'),
(-251777, 0, 0, 0, 1, 0, 100, 0, 3000, 3000, 0, 0, 11, 69813, 0, 10, 251774, 37046, 'Goblin Supermodel - Out of Combat - Cast Gas Fighter: Gas Stream'),
(-251778, 0, 0, 0, 1, 0, 100, 0, 3000, 3000, 0, 0, 11, 69813, 0, 10, 251788, 37046, 'Goblin Supermodel - Out of Combat - Cast Gas Fighter: Gas Stream'),
(-251780, 0, 0, 0, 1, 0, 100, 0, 3000, 3000, 0, 0, 11, 69813, 0, 10, 251773, 37046, 'Goblin Supermodel - Out of Combat - Cast Gas Fighter: Gas Stream'),
(-251790, 0, 0, 0, 1, 0, 100, 0, 3000, 3000, 0, 0, 11, 69813, 0, 10, 251781, 37046, 'Goblin Supermodel - Out of Combat - Cast Gas Fighter: Gas Stream');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=37055;

-- Kezan: NPCs of two look-alike entries stacked on one spot (Kezan Citizen 35063/35075, KTC Waiter/Waitress,
-- Partygoers). On retail such a spot holds one NPC whose entry differs from one appearance to the next, so the sniff
-- import added a second spawn for the other entry. One spawn per spot is kept: the one covering more phases, else the
-- older guid (at the football field, the citizen with the retail aura). No script, group, pool, formation or path uses
-- the removed guids.
DELETE FROM `creature_addon` WHERE `guid` IN (251940, 251952, 251993, 252060, 252194, 252230, 252542, 252563, 252609, 252638, 252665, 252749, 253179, 253272, 253439, 253658, 253722, 253724, 253726, 44000193, 44000194, 44000195, 44000197, 44000198, 44000199, 44000200, 44000201, 44000225, 44000226, 44000227, 44000228, 44000231, 44000232, 44000235, 44000236, 44000363, 44000364, 44000365, 44000409, 44000411, 44000421, 44000424, 44000430, 44000443, 44000455, 44000463, 44000465, 44000468, 44000471, 44000472, 44000473, 44000475, 44000477, 44000484, 44001317, 44001319);
DELETE FROM `creature` WHERE `guid` IN (251940, 251952, 251993, 252060, 252194, 252230, 252542, 252563, 252609, 252638, 252665, 252749, 253179, 253272, 253439, 253658, 253722, 253724, 253726, 44000193, 44000194, 44000195, 44000197, 44000198, 44000199, 44000200, 44000201, 44000225, 44000226, 44000227, 44000228, 44000231, 44000232, 44000235, 44000236, 44000363, 44000364, 44000365, 44000409, 44000411, 44000421, 44000424, 44000430, 44000443, 44000455, 44000463, 44000465, 44000468, 44000471, 44000472, 44000473, 44000475, 44000477, 44000484, 44001317, 44001319) AND `map`=648;

-- Kezan Partygoer in the KTC Headquarters pool (35185): swims about the pool instead of a 24 yd random walk along the
-- pool floor and out of the water (npc_kezan_pool_partygoer; the gossip emotes move into it)
UPDATE `creature_template` SET `AIName`='', `ScriptName`='npc_kezan_pool_partygoer' WHERE `entry`=35185;
DELETE FROM `smart_scripts` WHERE `entryorguid`=35185 AND `source_type`=0;
UPDATE `creature` SET `MovementType`=0, `wander_distance`=0 WHERE `id`=35185;
-- The swim ability is a static flag (CREATURE_STATIC_FLAG_CAN_SWIM 0x10000000); UNIT_FLAG_CAN_SWIM in unit_flags is
-- rejected at load, which is why the earlier attempt left them walking on the bottom
UPDATE `creature_template` SET `unit_flags`=`unit_flags` & ~32768 WHERE `entry`=35185;
UPDATE `creature_template_difficulty` SET `StaticFlags1`=`StaticFlags1` | 0x10000000 WHERE `Entry`=35185;

-- Kezan loot: mobs dropped nothing. On the retail sniff they drop copper (ranges below are the sniff's samples:
-- Pirate Party Crasher 1-8 over 12 kills, Rebellious Troll 2-6 over 5, Hired Looter 0-7 over 13, Villa Mook 3-6 over 3)
-- and now and then a grey item (Native Cloak, Crude Bastard Sword, Loose Chain Gloves: 3 in 30 kills). The greys come
-- from the low-level grey reference 24073, at 10% (our choice from those 3 in 30).
UPDATE `creature_template_difficulty` SET `GoldMin`=1, `GoldMax`=8, `LootID`=35200 WHERE `Entry`=35200 AND `DifficultyID`=0;
UPDATE `creature_template_difficulty` SET `GoldMin`=2, `GoldMax`=6, `LootID`=35294 WHERE `Entry`=35294 AND `DifficultyID`=0;
UPDATE `creature_template_difficulty` SET `GoldMin`=0, `GoldMax`=7 WHERE `Entry`=35234 AND `DifficultyID`=0;
UPDATE `creature_template_difficulty` SET `GoldMin`=3, `GoldMax`=6 WHERE `Entry`=35609 AND `DifficultyID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry` IN (35200, 35294, 35234) AND `ItemType`=1 AND `Item`=24073;
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(35294, 1, 24073, 10, 0, 1, 0, 1, 1, 'Rebellious Troll - low-level greys'),
(35234, 1, 24073, 10, 0, 1, 0, 1, 1, 'Hired Looter - low-level greys');

-- Pirate Party Crashers (35200): they stood idle until attacked. Retail has them fight the guests (npc_kezan_pirate_party_crasher),
-- two of them run a loop round the party, and the ones at the entrance run in.
UPDATE `creature_template` SET `AIName`='', `ScriptName`='npc_kezan_pirate_party_crasher' WHERE `entry`=35200;
DELETE FROM `smart_scripts` WHERE `entryorguid`=35200 AND `source_type`=0;
-- The loop as the retail sniff shows it (two pirates, run, about 50 s a round). Spawns 252493 and 252368 stand on it.
DELETE FROM `waypoint_path` WHERE `PathId` IN (2524930, 2523680);
INSERT INTO `waypoint_path` (`PathId`, `MoveType`, `Flags`, `Velocity`, `Comment`) VALUES
(2524930, 1, 0, NULL, 'Pirate Party Crasher - run round the party'),
(2523680, 1, 0, NULL, 'Pirate Party Crasher - run round the party');
DELETE FROM `waypoint_path_node` WHERE `PathId` IN (2524930, 2523680);
INSERT INTO `waypoint_path_node` (`PathId`, `NodeId`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `Delay`) VALUES
(2524930, 0, -8518.3, 1364.5, 101.8, NULL, 0),
(2524930, 1, -8498.4, 1382.7, 101.8, NULL, 0),
(2524930, 2, -8461.6, 1382.9, 101.8, NULL, 0),
(2524930, 3, -8450.4, 1370.4, 102.1, NULL, 0),
(2524930, 4, -8449.0, 1344.4, 102.3, NULL, 0),
(2524930, 5, -8449.9, 1319.5, 101.8, NULL, 0),
(2524930, 6, -8467.5, 1298.4, 102.2, NULL, 0),
(2524930, 7, -8500.8, 1299.0, 102.2, NULL, 0),
(2524930, 8, -8518.1, 1323.0, 101.7, NULL, 0),
(2523680, 0, -8449.0, 1344.4, 102.3, NULL, 0),
(2523680, 1, -8449.9, 1319.5, 101.8, NULL, 0),
(2523680, 2, -8467.5, 1298.4, 102.2, NULL, 0),
(2523680, 3, -8500.8, 1299.0, 102.2, NULL, 0),
(2523680, 4, -8518.1, 1323.0, 101.7, NULL, 0),
(2523680, 5, -8518.3, 1364.5, 101.8, NULL, 0),
(2523680, 6, -8498.4, 1382.7, 101.8, NULL, 0),
(2523680, 7, -8461.6, 1382.9, 101.8, NULL, 0),
(2523680, 8, -8450.4, 1370.4, 102.1, NULL, 0);
UPDATE `creature` SET `MovementType`=2, `wander_distance`=0 WHERE `guid` IN (252493, 252368);
UPDATE `creature_addon` SET `PathId`=2524930 WHERE `guid`=252493;
UPDATE `creature_addon` SET `PathId`=2523680 WHERE `guid`=252368;
-- The other wanderers among them (an entrance pirate) stay put; they run in by script
UPDATE `creature` SET `MovementType`=0, `wander_distance`=0 WHERE `id`=35200 AND `guid` NOT IN (252493, 252368);

-- Pirate Party Crasher (35200) loot: the retail drop table (item and chance per kill, in %) the user supplied for it.
DELETE FROM `creature_loot_template` WHERE `Entry`=35200;
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(35200, 0, 117, 8.851, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Tough Jerky'),
(35200, 0, 159, 4.200, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Refreshing Spring Water'),
(35200, 0, 4496, 0.998, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Small Brown Pouch'),
(35200, 0, 774, 0.925, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Malachite'),
(35200, 0, 805, 0.895, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Small Red Pouch'),
(35200, 0, 5571, 0.853, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Small Black Pouch'),
(35200, 0, 5572, 0.850, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Small Green Pouch'),
(35200, 0, 828, 0.792, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Small Blue Pouch'),
(35200, 0, 818, 0.154, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Tigerseye'),
(35200, 0, 2654, 0.115, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Flimsy Chain Pants'),
(35200, 0, 3363, 0.112, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Frayed Belt'),
(35200, 0, 3609, 0.082, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Plans: Copper Chain Vest'),
(35200, 0, 3190, 0.070, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Beatstick'),
(35200, 0, 766, 0.070, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Flanged Mace'),
(35200, 0, 8181, 0.060, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Hunting Rifle'),
(35200, 0, 2589, 0.054, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Linen Cloth'),
(35200, 0, 3189, 0.054, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Wood Chopper'),
(35200, 0, 4563, 0.051, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Billy Club'),
(35200, 0, 8182, 0.051, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Pellet Rifle'),
(35200, 0, 4562, 0.051, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Severing Axe'),
(35200, 0, 1413, 0.051, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Feeble Sword'),
(35200, 0, 8179, 0.048, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Cadet''s Bow'),
(35200, 0, 768, 0.042, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Lumberjack Axe'),
(35200, 0, 1433, 0.042, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Patchwork Armor'),
(35200, 0, 1416, 0.042, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Rusty Hatchet'),
(35200, 0, 1411, 0.039, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Withered Staff'),
(35200, 0, 1419, 0.039, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Worn Leather Boots'),
(35200, 0, 1414, 0.036, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Cracked Sledge'),
(35200, 0, 3373, 0.036, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Patchwork Bracers'),
(35200, 0, 2138, 0.036, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Sharpened Letter Opener'),
(35200, 0, 767, 0.033, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Long Bo Staff'),
(35200, 0, 2645, 0.030, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Loose Chain Gloves'),
(35200, 0, 1429, 0.030, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Patchwork Cloak'),
(35200, 0, 1427, 0.030, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Patchwork Shoes'),
(35200, 0, 1420, 0.030, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Worn Leather Bracers'),
(35200, 0, 8178, 0.027, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Training Sword'),
(35200, 0, 1417, 0.027, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Beaten Battle Axe'),
(35200, 0, 1415, 0.027, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Carpenter''s Mallet'),
(35200, 0, 2773, 0.027, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Cracked Shortbow'),
(35200, 0, 1412, 0.027, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Crude Bastard Sword'),
(35200, 0, 2774, 0.027, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Rust-Covered Blunderbuss'),
(35200, 0, 1422, 0.027, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Worn Leather Gloves'),
(35200, 0, 8180, 0.024, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Hunting Bow'),
(35200, 0, 2642, 0.024, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Loose Chain Boots'),
(35200, 0, 2648, 0.024, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Loose Chain Vest'),
(35200, 0, 1423, 0.024, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Worn Leather Pants'),
(35200, 0, 2646, 0.021, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Loose Chain Pants'),
(35200, 0, 1430, 0.021, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Patchwork Gloves'),
(35200, 0, 1431, 0.021, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Patchwork Pants'),
(35200, 0, 2213, 0.021, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Worn Large Shield'),
(35200, 0, 1418, 0.021, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Worn Leather Belt'),
(35200, 0, 1425, 0.021, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Worn Leather Vest'),
(35200, 0, 727, 0.018, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Notched Shortsword'),
(35200, 0, 2643, 0.018, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Loose Chain Bracers'),
(35200, 0, 14088, 0.015, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Beaded Cloak'),
(35200, 0, 4560, 0.015, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Fine Scimitar'),
(35200, 0, 4674, 0.015, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Tribal Cloak'),
(35200, 0, 1378, 0.015, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Frayed Pants'),
(35200, 0, 2635, 0.015, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Loose Chain Belt'),
(35200, 0, 15472, 0.012, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Charger''s Belt'),
(35200, 0, 2212, 0.012, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Cracked Buckler'),
(35200, 0, 1509, 0.012, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Warped Leather Vest'),
(35200, 0, 3642, 0.009, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Ancestral Bracers'),
(35200, 0, 4671, 0.009, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Ancestral Cloak'),
(35200, 0, 14093, 0.009, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Beaded Cord'),
(35200, 0, 15005, 0.009, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Primal Bands'),
(35200, 0, 15007, 0.009, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Primal Cape'),
(35200, 0, 4565, 0.009, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Simple Dagger'),
(35200, 0, 3302, 0.009, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Brackwater Boots'),
(35200, 0, 4561, 0.009, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Scalping Tomahawk'),
(35200, 0, 55983, 0.009, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Inert Elemental Scintilla'),
(35200, 0, 2214, 0.009, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Wooden Buckler'),
(35200, 0, 4672, 0.006, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Ancestral Belt'),
(35200, 0, 3280, 0.006, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Battle Chain Bracers'),
(35200, 0, 14089, 0.006, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Beaded Gloves'),
(35200, 0, 3312, 0.006, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Ceremonial Leather Bracers'),
(35200, 0, 15474, 0.006, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Charger''s Bindings'),
(35200, 0, 15299, 0.006, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Grizzly Cape'),
(35200, 0, 15015, 0.006, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Lupine Cloak'),
(35200, 0, 3307, 0.006, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Barbaric Cloth Boots'),
(35200, 0, 3282, 0.006, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Battle Chain Pants'),
(35200, 0, 2140, 0.006, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Carving Knife'),
(35200, 0, 14025, 0.006, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Mystic''s Belt'),
(35200, 0, 2598, 0.006, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Pattern: Red Linen Robe'),
(35200, 0, 3610, 0.006, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Plans: Gemmed Copper Gauntlets'),
(35200, 0, 15009, 0.006, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Primal Leggings'),
(35200, 0, 15486, 0.006, 0, 1, 0, 1, 1, 'Pirate Party Crasher - War Torn Shield'),
(35200, 0, 1377, 0.006, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Frayed Gloves'),
(35200, 0, 1514, 0.006, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Rusty Warhammer'),
(35200, 0, 1732, 0.006, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Worn Mail Bracers'),
(35200, 0, 1735, 0.006, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Worn Mail Pants'),
(35200, 0, 3289, 0.003, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Ancestral Boots'),
(35200, 0, 3290, 0.003, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Ancestral Gloves'),
(35200, 0, 3650, 0.003, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Battle Shield'),
(35200, 0, 14087, 0.003, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Beaded Cuffs'),
(35200, 0, 4692, 0.003, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Ceremonial Cloak'),
(35200, 0, 15003, 0.003, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Primal Belt'),
(35200, 0, 15006, 0.003, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Primal Buckler'),
(35200, 0, 15480, 0.003, 0, 1, 0, 1, 1, 'Pirate Party Crasher - War Torn Girdle'),
(35200, 0, 14366, 0.003, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Mystic''s Bracelets'),
(35200, 0, 14123, 0.003, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Ritual Cape'),
(35200, 0, 2778, 0.003, 0, 1, 0, 1, 1, 'Pirate Party Crasher - Cheap Blunderbuss');

-- Burning party (after The Uninvited Guest): the 20 Kezan Partygoers 35236 strolled about (random movement, 10 yd).
-- Retail has them run about in panic within about 8 yd, a new dash every 0.5 s (median), like the guests in the pirate attack.
UPDATE `creature_template` SET `AIName`='', `ScriptName`='npc_kezan_panicked_partygoer' WHERE `entry`=35236;
DELETE FROM `smart_scripts` WHERE `entryorguid`=35236 AND `source_type`=0;
UPDATE `creature` SET `MovementType`=0, `wander_distance`=0 WHERE `id`=35236;

-- Fire rain: the Fiery Boulder bunnies (43359) hang 150-250 yd off the party, over the volcano (positions as on the retail
-- sniff). That is beyond the 100 yd in which creatures are updated around a player, so their timers never ran and no
-- boulder fell. Retail: 251 boulders in 6 minutes. Keep them active so they cast while a player is in the zone.
DELETE FROM `smart_scripts` WHERE `entryorguid`=43359 AND `source_type`=0 AND `id`=1;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`, `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_param_string`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(43359, 0, 1, 0, '', 63, 0, 100, 0, 0, 0, 0, 0, 0, '', 48, 1, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'ELM General Purpose Bunny Infinite Hide Body - On Just Created - Set Active');

-- Robbing Hoods: the Hired Looters (35234) never threw their Throw Super-Splody Cocktail (67020) at the buildings. The spell
-- aims at a nearby stored point (TARGET_DEST_NEARBY_DB, 30 yd) and there were none, so every cast failed. These are the
-- 104 points the cocktails landed on in the retail sniff (183 casts).
DELETE FROM `spell_target_position` WHERE `ID`=67020;
INSERT INTO `spell_target_position` (`ID`, `EffectIndex`, `OrderIndex`, `MapID`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `VerifiedBuild`) VALUES
(67020, 0, 0, 648, -8408.61, 1679.9, 51.9, 0, 0),
(67020, 0, 1, 648, -8405.53, 1689.49, 50.02, 0, 0),
(67020, 0, 2, 648, -8398.51, 1689.82, 49.91, 0, 0),
(67020, 0, 3, 648, -8395.5, 1693.12, 52.25, 0, 0),
(67020, 0, 4, 648, -8363.01, 1631.1, 51.63, 0, 0),
(67020, 0, 5, 648, -8362.97, 1635.51, 53.8, 0, 0),
(67020, 0, 6, 648, -8362.35, 1624.61, 52.29, 0, 0),
(67020, 0, 7, 648, -8360.67, 1484.5, 48.06, 0, 0),
(67020, 0, 8, 648, -8353.46, 1631.46, 49.55, 0, 0),
(67020, 0, 9, 648, -8339.55, 1726.36, 57.8, 0, 0),
(67020, 0, 10, 648, -8338.44, 1538.76, 49.45, 0, 0),
(67020, 0, 11, 648, -8335.03, 1734.09, 51.63, 0, 0),
(67020, 0, 12, 648, -8326.18, 1666.93, 50.87, 0, 0),
(67020, 0, 13, 648, -8325.06, 1532.38, 47.43, 0, 0),
(67020, 0, 14, 648, -8324.63, 1666.55, 64.37, 0, 0),
(67020, 0, 15, 648, -8311.46, 1550.94, 48.9, 0, 0),
(67020, 0, 16, 648, -8302.74, 1670.05, 50.78, 0, 0),
(67020, 0, 17, 648, -8302.18, 1550.44, 54.86, 0, 0),
(67020, 0, 18, 648, -8296.58, 1504.23, 45.27, 0, 0),
(67020, 0, 19, 648, -8294.79, 1663.34, 51.71, 0, 0),
(67020, 0, 20, 648, -8293.92, 1674.89, 51.82, 0, 0),
(67020, 0, 21, 648, -8285.57, 1657.09, 54.74, 0, 0),
(67020, 0, 22, 648, -8284.55, 1426.06, 39.18, 0, 0),
(67020, 0, 23, 648, -8284.37, 1694.77, 49.68, 0, 0),
(67020, 0, 24, 648, -8282.87, 1668.16, 54.74, 0, 0),
(67020, 0, 25, 648, -8280.45, 1661.31, 62.11, 0, 0),
(67020, 0, 26, 648, -8277.62, 1698.65, 48.08, 0, 0),
(67020, 0, 27, 648, -8277.32, 1660.09, 50.83, 0, 0),
(67020, 0, 28, 648, -8272.84, 1758.31, 52.21, 0, 0),
(67020, 0, 29, 648, -8270.35, 1754.72, 44.39, 0, 0),
(67020, 0, 30, 648, -8269.39, 1556.0, 44.29, 0, 0),
(67020, 0, 31, 648, -8268.86, 1749.87, 45.72, 0, 0),
(67020, 0, 32, 648, -8268.66, 1752.15, 50.77, 0, 0),
(67020, 0, 33, 648, -8268.46, 1726.92, 51.93, 0, 0),
(67020, 0, 34, 648, -8267.75, 1731.53, 61.74, 0, 0),
(67020, 0, 35, 648, -8267.47, 1730.59, 45.78, 0, 0),
(67020, 0, 36, 648, -8261.04, 1553.18, 41.37, 0, 0),
(67020, 0, 37, 648, -8243.53, 1426.79, 45.13, 0, 0),
(67020, 0, 38, 648, -8237.02, 1592.43, 34.29, 0, 0),
(67020, 0, 39, 648, -8234.61, 1582.67, 40.54, 0, 0),
(67020, 0, 40, 648, -8233.68, 1620.25, 34.73, 0, 0),
(67020, 0, 41, 648, -8231.88, 1615.03, 36.32, 0, 0),
(67020, 0, 42, 648, -8230.43, 1714.96, 45.63, 0, 0),
(67020, 0, 43, 648, -8229.61, 1627.28, 33.85, 0, 0),
(67020, 0, 44, 648, -8229.22, 1709.73, 44.84, 0, 0),
(67020, 0, 45, 648, -8227.03, 1705.52, 45.68, 0, 0),
(67020, 0, 46, 648, -8218.82, 1490.04, 40.75, 0, 0),
(67020, 0, 47, 648, -8215.04, 1523.77, 41.15, 0, 0),
(67020, 0, 48, 648, -8213.71, 1472.46, 42.57, 0, 0),
(67020, 0, 49, 648, -8213.02, 1478.13, 40.61, 0, 0),
(67020, 0, 50, 648, -8212.71, 1513.12, 40.4, 0, 0),
(67020, 0, 51, 648, -8201.22, 1582.97, 31.49, 0, 0),
(67020, 0, 52, 648, -8199.98, 1624.63, 36.38, 0, 0),
(67020, 0, 53, 648, -8198.23, 1623.34, 29.94, 0, 0),
(67020, 0, 54, 648, -8195.49, 1548.07, 37.69, 0, 0),
(67020, 0, 55, 648, -8195.47, 1587.88, 29.22, 0, 0),
(67020, 0, 56, 648, -8194.13, 1619.89, 38.41, 0, 0),
(67020, 0, 57, 648, -8193.61, 1583.62, 39.49, 0, 0),
(67020, 0, 58, 648, -8193.06, 1547.11, 31.5, 0, 0),
(67020, 0, 59, 648, -8189.43, 1583.5, 29.79, 0, 0),
(67020, 0, 60, 648, -8187.24, 1544.28, 37.47, 0, 0),
(67020, 0, 61, 648, -8184.05, 1782.38, 31.33, 0, 0),
(67020, 0, 62, 648, -8182.15, 1658.74, 24.93, 0, 0),
(67020, 0, 63, 648, -8181.39, 1320.93, 34.4, 0, 0),
(67020, 0, 64, 648, -8179.18, 1602.24, 28.08, 0, 0),
(67020, 0, 65, 648, -8178.83, 1782.38, 40.29, 0, 0),
(67020, 0, 66, 648, -8178.37, 1777.98, 30.03, 0, 0),
(67020, 0, 67, 648, -8176.58, 1661.78, 24.59, 0, 0),
(67020, 0, 68, 648, -8174.99, 1263.76, 26.13, 0, 0),
(67020, 0, 69, 648, -8174.82, 1265.91, 32.69, 0, 0),
(67020, 0, 70, 648, -8174.27, 1662.37, 30.87, 0, 0),
(67020, 0, 71, 648, -8173.59, 1259.93, 26.47, 0, 0),
(67020, 0, 72, 648, -8173.48, 1324.73, 28.09, 0, 0),
(67020, 0, 73, 648, -8172.63, 1783.25, 31.43, 0, 0),
(67020, 0, 74, 648, -8171.65, 1663.5, 25.74, 0, 0),
(67020, 0, 75, 648, -8147.23, 1656.06, 16.43, 0, 0),
(67020, 0, 76, 648, -8146.25, 1585.73, 22.82, 0, 0),
(67020, 0, 77, 648, -8144.79, 1620.94, 17.35, 0, 0),
(67020, 0, 78, 648, -8142.9, 1660.91, 16.67, 0, 0),
(67020, 0, 79, 648, -8142.88, 1660.32, 22.38, 0, 0),
(67020, 0, 80, 648, -8142.18, 1585.88, 32.84, 0, 0),
(67020, 0, 81, 648, -8140.47, 1620.02, 21.04, 0, 0),
(67020, 0, 82, 648, -8137.11, 1659.34, 24.32, 0, 0),
(67020, 0, 83, 648, -8135.07, 1624.53, 15.22, 0, 0),
(67020, 0, 84, 648, -8124.33, 1748.53, 28.94, 0, 0),
(67020, 0, 85, 648, -8124.26, 1630.36, 15.83, 0, 0),
(67020, 0, 86, 648, -8123.96, 1653.76, 14.04, 0, 0),
(67020, 0, 87, 648, -8123.84, 1590.82, 13.13, 0, 0),
(67020, 0, 88, 648, -8123.8, 1557.4, 12.53, 0, 0),
(67020, 0, 89, 648, -8123.76, 1586.72, 23.61, 0, 0),
(67020, 0, 90, 648, -8123.26, 1749.61, 36.46, 0, 0),
(67020, 0, 91, 648, -8121.88, 1750.01, 22.78, 0, 0),
(67020, 0, 92, 648, -8120.25, 1628.49, 13.94, 0, 0),
(67020, 0, 93, 648, -8119.7, 1629.1, 19.83, 0, 0),
(67020, 0, 94, 648, -8119.11, 1552.49, 10.79, 0, 0),
(67020, 0, 95, 648, -8118.34, 1586.29, 14.69, 0, 0),
(67020, 0, 96, 648, -8118.13, 1658.18, 12.76, 0, 0),
(67020, 0, 97, 648, -8118.08, 1653.73, 23.23, 0, 0),
(67020, 0, 98, 648, -8116.87, 1751.12, 23.61, 0, 0),
(67020, 0, 99, 648, -8113.16, 1556.67, 12.03, 0, 0),
(67020, 0, 100, 648, -8111.91, 1653.8, 14.25, 0, 0),
(67020, 0, 101, 648, -8047.57, 1509.16, 10.73, 0, 0),
(67020, 0, 102, 648, -8037.04, 1589.76, 5.8, 0, 0),
(67020, 0, 103, 648, -8032.79, 1584.94, 3.56, 0, 0);

-- The New You (14109): the homies leave as it is handed in, as on the retail sniff, and do not come back in the Hot Rod
UPDATE `quest_template_addon` SET `ScriptName`='quest_kezan_the_new_you' WHERE `ID`=14109;

-- Fire rain, the real cause: Fiery Boulder (70097) aims at a stored point (TARGET_DEST_NEARBY_DB, any distance) and there were
-- none, so every boulder failed ("unknown target coordinates"). These are the 154 points the boulders hit in the retail
-- sniff (579 casts).
DELETE FROM `spell_target_position` WHERE `ID`=70097;
INSERT INTO `spell_target_position` (`ID`, `EffectIndex`, `OrderIndex`, `MapID`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `VerifiedBuild`) VALUES
(70097, 0, 0, 648, -8469.12, 1616.0, 43.64, 0, 0),
(70097, 0, 1, 648, -8464.29, 1236.09, 51.58, 0, 0),
(70097, 0, 2, 648, -8458.84, 1166.14, 40.71, 0, 0),
(70097, 0, 3, 648, -8448.65, 1609.33, 42.89, 0, 0),
(70097, 0, 4, 648, -8424.92, 1348.05, 114.96, 0, 0),
(70097, 0, 5, 648, -8422.68, 1722.82, 119.27, 0, 0),
(70097, 0, 6, 648, -8416.31, 1566.05, 69.26, 0, 0),
(70097, 0, 7, 648, -8416.24, 1328.79, 102.2, 0, 0),
(70097, 0, 8, 648, -8414.51, 1270.46, 77.83, 0, 0),
(70097, 0, 9, 648, -8413.97, 1168.51, 58.19, 0, 0),
(70097, 0, 10, 648, -8412.04, 1606.3, 71.02, 0, 0),
(70097, 0, 11, 648, -8408.94, 1534.93, 50.33, 0, 0),
(70097, 0, 12, 648, -8398.5, 1681.21, 49.55, 0, 0),
(70097, 0, 13, 648, -8396.85, 1608.34, 80.49, 0, 0),
(70097, 0, 14, 648, -8390.27, 1561.52, 62.9, 0, 0),
(70097, 0, 15, 648, -8386.27, 1735.18, 120.82, 0, 0),
(70097, 0, 16, 648, -8379.47, 1702.43, 67.37, 0, 0),
(70097, 0, 17, 648, -8374.73, 1632.68, 49.31, 0, 0),
(70097, 0, 18, 648, -8371.97, 1350.27, 101.88, 0, 0),
(70097, 0, 19, 648, -8368.36, 1515.1, 58.46, 0, 0),
(70097, 0, 20, 648, -8367.71, 1531.82, 72.75, 0, 0),
(70097, 0, 21, 648, -8362.72, 1628.54, 70.78, 0, 0),
(70097, 0, 22, 648, -8361.46, 1539.74, 58.34, 0, 0),
(70097, 0, 23, 648, -8360.45, 1776.22, 73.22, 0, 0),
(70097, 0, 24, 648, -8354.03, 1550.41, 75.92, 0, 0),
(70097, 0, 25, 648, -8351.85, 1452.32, 48.1, 0, 0),
(70097, 0, 26, 648, -8349.9, 1545.4, 46.44, 0, 0),
(70097, 0, 27, 648, -8349.39, 1226.07, 54.73, 0, 0),
(70097, 0, 28, 648, -8347.63, 1725.31, 69.14, 0, 0),
(70097, 0, 29, 648, -8344.35, 1675.8, 57.56, 0, 0),
(70097, 0, 30, 648, -8342.52, 1503.96, 46.26, 0, 0),
(70097, 0, 31, 648, -8340.85, 1789.75, 67.2, 0, 0),
(70097, 0, 32, 648, -8337.81, 1542.67, 73.47, 0, 0),
(70097, 0, 33, 648, -8333.81, 1478.61, 46.69, 0, 0),
(70097, 0, 34, 648, -8323.89, 1618.43, 76.36, 0, 0),
(70097, 0, 35, 648, -8323.68, 1438.74, 61.87, 0, 0),
(70097, 0, 36, 648, -8323.62, 1727.48, 50.7, 0, 0),
(70097, 0, 37, 648, -8321.1, 1522.2, 46.86, 0, 0),
(70097, 0, 38, 648, -8319.28, 1710.96, 74.72, 0, 0),
(70097, 0, 39, 648, -8317.53, 1792.7, 41.95, 0, 0),
(70097, 0, 40, 648, -8315.77, 1463.81, 45.14, 0, 0),
(70097, 0, 41, 648, -8304.33, 1745.85, 50.8, 0, 0),
(70097, 0, 42, 648, -8302.8, 1552.73, 75.84, 0, 0),
(70097, 0, 43, 648, -8302.15, 1495.83, 44.94, 0, 0),
(70097, 0, 44, 648, -8301.42, 1663.51, 50.78, 0, 0),
(70097, 0, 45, 648, -8300.38, 1548.28, 48.14, 0, 0),
(70097, 0, 46, 648, -8298.29, 1681.18, 50.78, 0, 0),
(70097, 0, 47, 648, -8294.9, 1715.02, 49.85, 0, 0),
(70097, 0, 48, 648, -8288.69, 1783.5, 40.75, 0, 0),
(70097, 0, 49, 648, -8284.72, 1525.44, 44.08, 0, 0),
(70097, 0, 50, 648, -8283.05, 1432.97, 39.59, 0, 0),
(70097, 0, 51, 648, -8278.85, 1664.4, 67.35, 0, 0),
(70097, 0, 52, 648, -8277.95, 1419.99, 51.92, 0, 0),
(70097, 0, 53, 648, -8277.21, 1715.62, 65.2, 0, 0),
(70097, 0, 54, 648, -8275.52, 1483.46, 43.0, 0, 0),
(70097, 0, 55, 648, -8274.7, 1731.55, 80.8, 0, 0),
(70097, 0, 56, 648, -8273.85, 1696.07, 63.82, 0, 0),
(70097, 0, 57, 648, -8272.63, 1748.23, 72.25, 0, 0),
(70097, 0, 58, 648, -8261.18, 1551.54, 50.95, 0, 0),
(70097, 0, 59, 648, -8259.57, 1438.3, 39.96, 0, 0),
(70097, 0, 60, 648, -8258.09, 1498.71, 42.89, 0, 0),
(70097, 0, 61, 648, -8256.23, 1744.14, 45.28, 0, 0),
(70097, 0, 62, 648, -8248.48, 1792.37, 32.0, 0, 0),
(70097, 0, 63, 648, -8243.22, 1729.12, 47.65, 0, 0),
(70097, 0, 64, 648, -8242.59, 1425.21, 51.84, 0, 0),
(70097, 0, 65, 648, -8241.93, 1454.32, 40.59, 0, 0),
(70097, 0, 66, 648, -8240.13, 1770.81, 45.64, 0, 0),
(70097, 0, 67, 648, -8239.69, 1716.36, 44.73, 0, 0),
(70097, 0, 68, 648, -8236.18, 1676.14, 42.22, 0, 0),
(70097, 0, 69, 648, -8233.24, 1542.36, 49.97, 0, 0),
(70097, 0, 70, 648, -8230.06, 1508.14, 40.77, 0, 0),
(70097, 0, 71, 648, -8227.38, 1712.99, 55.31, 0, 0),
(70097, 0, 72, 648, -8226.65, 1597.58, 36.5, 0, 0),
(70097, 0, 73, 648, -8225.83, 1798.24, 56.05, 0, 0),
(70097, 0, 74, 648, -8220.42, 1486.77, 39.69, 0, 0),
(70097, 0, 75, 648, -8217.17, 1573.56, 45.54, 0, 0),
(70097, 0, 76, 648, -8216.77, 1692.19, 56.97, 0, 0),
(70097, 0, 77, 648, -8216.42, 1615.52, 32.98, 0, 0),
(70097, 0, 78, 648, -8214.56, 1644.39, 32.46, 0, 0),
(70097, 0, 79, 648, -8213.31, 1513.07, 39.91, 0, 0),
(70097, 0, 80, 648, -8212.35, 1480.35, 67.77, 0, 0),
(70097, 0, 81, 648, -8212.33, 1722.13, 54.2, 0, 0),
(70097, 0, 82, 648, -8210.99, 1261.27, 47.58, 0, 0),
(70097, 0, 83, 648, -8206.44, 1753.48, 43.17, 0, 0),
(70097, 0, 84, 648, -8205.95, 1435.23, 33.59, 0, 0),
(70097, 0, 85, 648, -8202.07, 1618.77, 42.38, 0, 0),
(70097, 0, 86, 648, -8198.0, 1604.09, 45.78, 0, 0),
(70097, 0, 87, 648, -8193.33, 1285.32, 28.04, 0, 0),
(70097, 0, 88, 648, -8191.75, 1587.79, 45.3, 0, 0),
(70097, 0, 89, 648, -8188.52, 1571.23, 26.57, 0, 0),
(70097, 0, 90, 648, -8187.89, 1789.83, 29.62, 0, 0),
(70097, 0, 91, 648, -8185.47, 1326.49, 60.95, 0, 0),
(70097, 0, 92, 648, -8180.29, 1766.11, 45.63, 0, 0),
(70097, 0, 93, 648, -8177.58, 1813.36, 40.51, 0, 0),
(70097, 0, 94, 648, -8172.91, 1627.32, 41.8, 0, 0),
(70097, 0, 95, 648, -8171.77, 1592.72, 23.82, 0, 0),
(70097, 0, 96, 648, -8171.29, 1406.39, 19.53, 0, 0),
(70097, 0, 97, 648, -8170.54, 1606.4, 40.36, 0, 0),
(70097, 0, 98, 648, -8168.19, 1103.72, 47.02, 0, 0),
(70097, 0, 99, 648, -8165.32, 1369.09, 20.03, 0, 0),
(70097, 0, 100, 648, -8158.32, 1155.17, 19.6, 0, 0),
(70097, 0, 101, 648, -8155.08, 1567.94, 18.63, 0, 0),
(70097, 0, 102, 648, -8147.57, 1634.01, 40.34, 0, 0),
(70097, 0, 103, 648, -8144.61, 1629.5, 15.03, 0, 0),
(70097, 0, 104, 648, -8144.45, 1661.97, 28.89, 0, 0),
(70097, 0, 105, 648, -8143.74, 1910.06, 81.02, 0, 0),
(70097, 0, 106, 648, -8143.34, 1613.55, 27.93, 0, 0),
(70097, 0, 107, 648, -8143.3, 1579.4, 16.08, 0, 0),
(70097, 0, 108, 648, -8142.77, 1662.55, 28.92, 0, 0),
(70097, 0, 109, 648, -8142.01, 1648.74, 15.98, 0, 0),
(70097, 0, 110, 648, -8139.55, 1714.08, 17.15, 0, 0),
(70097, 0, 111, 648, -8137.01, 1896.27, 86.31, 0, 0),
(70097, 0, 112, 648, -8134.41, 1296.81, 20.49, 0, 0),
(70097, 0, 113, 648, -8131.66, 1643.77, 14.06, 0, 0),
(70097, 0, 114, 648, -8131.32, 1787.63, 23.97, 0, 0),
(70097, 0, 115, 648, -8130.99, 1735.26, 19.59, 0, 0),
(70097, 0, 116, 648, -8129.72, 1753.71, 49.66, 0, 0),
(70097, 0, 117, 648, -8129.14, 1648.72, 28.93, 0, 0),
(70097, 0, 118, 648, -8124.38, 1796.94, 46.03, 0, 0),
(70097, 0, 119, 648, -8124.27, 1383.25, 23.52, 0, 0),
(70097, 0, 120, 648, -8122.77, 1627.75, 26.78, 0, 0),
(70097, 0, 121, 648, -8122.75, 1603.62, 30.17, 0, 0),
(70097, 0, 122, 648, -8121.12, 1653.26, 28.82, 0, 0),
(70097, 0, 123, 648, -8119.88, 1555.15, 27.61, 0, 0),
(70097, 0, 124, 648, -8118.09, 1863.44, 56.24, 0, 0),
(70097, 0, 125, 648, -8116.34, 1535.32, 26.57, 0, 0),
(70097, 0, 126, 648, -8109.04, 1481.35, 9.76, 0, 0),
(70097, 0, 127, 648, -8109.03, 1647.04, 35.0, 0, 0),
(70097, 0, 128, 648, -8105.89, 1349.24, 48.02, 0, 0),
(70097, 0, 129, 648, -8103.91, 1749.2, 27.2, 0, 0),
(70097, 0, 130, 648, -8102.11, 1641.38, 9.45, 0, 0),
(70097, 0, 131, 648, -8099.32, 1913.69, 55.13, 0, 0),
(70097, 0, 132, 648, -8098.36, 1714.17, 17.82, 0, 0),
(70097, 0, 133, 648, -8093.63, 1826.55, 37.87, 0, 0),
(70097, 0, 134, 648, -8079.27, 1661.38, 25.86, 0, 0),
(70097, 0, 135, 648, -8079.12, 1630.69, 8.57, 0, 0),
(70097, 0, 136, 648, -8077.82, 1574.08, 8.19, 0, 0),
(70097, 0, 137, 648, -8073.4, 1899.99, 54.41, 0, 0),
(70097, 0, 138, 648, -8070.32, 1494.36, 8.85, 0, 0),
(70097, 0, 139, 648, -8052.77, 1902.88, 52.51, 0, 0),
(70097, 0, 140, 648, -8052.17, 1853.35, 51.98, 0, 0),
(70097, 0, 141, 648, -8049.84, 1490.77, 25.72, 0, 0),
(70097, 0, 142, 648, -8049.52, 1951.08, 64.95, 0, 0),
(70097, 0, 143, 648, -8046.34, 1932.3, 52.56, 0, 0),
(70097, 0, 144, 648, -8041.27, 1866.9, 52.52, 0, 0),
(70097, 0, 145, 648, -8041.09, 1198.2, 2.8, 0, 0),
(70097, 0, 146, 648, -8040.06, 1325.53, 4.27, 0, 0),
(70097, 0, 147, 648, -8037.67, 1821.76, 40.72, 0, 0),
(70097, 0, 148, 648, -8035.84, 1587.07, 2.39, 0, 0),
(70097, 0, 149, 648, -8021.12, 1880.16, 52.51, 0, 0),
(70097, 0, 150, 648, -8009.24, 1861.74, 65.38, 0, 0),
(70097, 0, 151, 648, -8008.34, 1553.45, 1.62, 0, 0),
(70097, 0, 152, 648, -7995.78, 1713.51, 2.05, 0, 0),
(70097, 0, 153, 648, -7990.42, 1901.78, 52.52, 0, 0);

-- Hot Rod knockback (66301): retail knocks only Kezan Citizens (35063, 35075). In the sniff the car passed within 6 yd of a
-- Hired Looter on 14 of 4,628 knockback pulses, and no looter or pirate was ever hit. Hired Looters are not targets.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=66301 AND `ConditionTypeOrReference`=31 AND `ConditionValue2`=35234;

-- Hired Looters (35234) attacked players on sight. They only fight back on retail (the one looter fight in the sniff starts
-- with the player's attack): defensive react state.
DELETE FROM `smart_scripts` WHERE `entryorguid`=35234 AND `source_type`=0 AND `id`=3;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`, `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_param_string`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(35234, 0, 3, 0, '', 63, 0, 100, 0, 0, 0, 0, 0, 0, '', 8, 1, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Hired Looter - On Just Created - Set Reactstate Defensive');

-- Keensnout Potbellies (35613) wandered alone. In the retail sniff there are two, each walking a fixed route with a Villa Mook
-- (35609) running behind it. Our pairs are boar 253251 with mook 253250 and boar 253115 with mook 253112. Boar 44001320, added
-- from the sniff in 2026_12_23_01, is the same retail boar as 253115 seen later on its route: removed.
DELETE FROM `creature` WHERE `guid`=44001320;
DELETE FROM `creature_addon` WHERE `guid`=44001320;
DELETE FROM `waypoint_path` WHERE `PathId` IN (2532510, 2531150);
INSERT INTO `waypoint_path` (`PathId`, `MoveType`, `Flags`, `Velocity`, `Comment`) VALUES
(2532510, 0, 0, NULL, 'Keensnout Potbelly - back and forth past the villa (retail)'),
(2531150, 0, 0, NULL, 'Keensnout Potbelly - round the villa grounds (retail)');
DELETE FROM `waypoint_path_node` WHERE `PathId` IN (2532510, 2531150);
INSERT INTO `waypoint_path_node` (`PathId`, `NodeId`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `Delay`) VALUES
(2532510, 0, -8065.35, 1906.79, 54.16, NULL, 0),
(2532510, 1, -8091.97, 1891.81, 54.51, NULL, 0),
(2532510, 2, -8113.73, 1883.30, 54.84, NULL, 20000),
(2532510, 3, -8091.63, 1891.97, 54.68, NULL, 0),
(2531150, 0, -8037.39, 1931.13, 52.62, NULL, 1000),
(2531150, 1, -8052.66, 1918.71, 52.51, NULL, 1000),
(2531150, 2, -8066.22, 1900.66, 53.94, NULL, 1000),
(2531150, 3, -8084.92, 1882.57, 55.42, NULL, 1000),
(2531150, 4, -8096.44, 1876.36, 55.84, NULL, 1000),
(2531150, 5, -8106.70, 1881.87, 55.22, NULL, 1000),
(2531150, 6, -8110.55, 1891.71, 54.51, NULL, 1000),
(2531150, 7, -8109.42, 1905.68, 54.85, NULL, 1000),
(2531150, 8, -8099.96, 1916.15, 55.19, NULL, 1000),
(2531150, 9, -8091.16, 1917.17, 55.38, NULL, 1000),
(2531150, 10, -8080.37, 1906.44, 54.78, NULL, 1000),
(2531150, 11, -8063.77, 1893.23, 53.56, NULL, 1000),
(2531150, 12, -8047.46, 1880.26, 52.52, NULL, 1000),
(2531150, 13, -8022.56, 1878.29, 52.54, NULL, 1000),
(2531150, 14, -8010.81, 1878.38, 52.52, NULL, 1000),
(2531150, 15, -7996.54, 1887.70, 52.70, NULL, 1000),
(2531150, 16, -7994.21, 1910.93, 52.36, NULL, 1000),
(2531150, 17, -8011.37, 1929.53, 52.51, NULL, 1000);
UPDATE `creature` SET `MovementType`=2, `wander_distance`=0 WHERE `guid` IN (253251, 253115);
UPDATE `creature` SET `position_x`=-8011.37, `position_y`=1929.53, `position_z`=52.51 WHERE `guid`=253115;
UPDATE `creature` SET `position_x`=-8062.71, `position_y`=1912.99, `position_z`=53.86 WHERE `guid`=253250;
UPDATE `creature` SET `position_x`=-8008.44, `position_y`=1928.50, `position_z`=52.51 WHERE `guid`=253112;
UPDATE `creature` SET `MovementType`=0, `wander_distance`=0 WHERE `guid` IN (253250, 253112);
UPDATE `creature_addon` SET `PathId`=2532510 WHERE `guid`=253251;
UPDATE `creature_addon` SET `PathId`=2531150 WHERE `guid`=253115;
-- The mook keeps about 3 yd behind its boar, as in the sniff (groupAI 512 = follow the leader while it walks). The +3 (the two
-- fight together) is our choice; the sniff shows no fight.
DELETE FROM `creature_formations` WHERE `memberGUID` IN (253251, 253250, 253115, 253112);
INSERT INTO `creature_formations` (`leaderGUID`, `memberGUID`, `dist`, `angle`, `groupAI`, `point_1`, `point_2`) VALUES
(253251, 253251, 0, 0, 515, 0, 0),
(253251, 253250, 3, 180, 515, 0, 0),
(253115, 253115, 0, 0, 515, 0, 0),
(253115, 253112, 3, 180, 515, 0, 0);

-- 447 (14125): the Claims Adjuster (37602, the quest ender) and the five 447 Fireworks Bunnies (37682) carry
-- "447: Claims Adjuster Quest Invis 1" (70268, invisibility type 7). On retail the player starts seeing them the moment the
-- quest completes (02:32:18 in the sniff: the Claims Adjuster is created and the bunnies' auras arrive then). Nothing gave our
-- players type-7 detection, so the quest ender never showed. The retail detection spell is not in the sniff: "Generic Quest
-- Invisibility Detection 1" (49416, type 7) is our choice, limited to the KTC Headquarters area (4765), where nothing else of
-- that type stands in phase 384.
DELETE FROM `spell_area` WHERE `spell`=49416 AND `area`=4765;
INSERT INTO `spell_area` (`spell`, `area`, `quest_start`, `quest_start_status`, `quest_end`, `quest_end_status`, `aura_spell`, `racemask`, `gender`, `flags`) VALUES
(49416, 4765, 14125, 66, 0, 11, 0, 0, 2, 3);

-- 447: the 23 "447 Fire" objects (201745) and the Claim's Adjuster's Shredder (207751) are first created on retail when the quest
-- completes (02:32:18), not on entering phase 384. Ours stood there from the start: the HQ burned before the Gasbot. Visible only
-- once 14125 is complete or rewarded.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=32 AND `SourceGroup`=5 AND `SourceEntry` IN (201745, 207751);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(32, 5, 201745, 0, 0, 47, 0, 14125, 66, 0, '', 0, 0, 0, '', '447 Fire is visible once 447 is complete/rewarded'),
(32, 5, 207751, 0, 0, 47, 0, 14125, 66, 0, '', 0, 0, 0, '', 'Claim''s Adjuster''s Shredder is visible once 447 is complete/rewarded');

-- Life Savings: Summon the Hot Rod (70321) aims at a nearby creature no data names (SpellMgr makes it a DB destination).
-- Where retail creates the car (12.1.7.71586).
DELETE FROM `spell_target_position` WHERE `ID`=70321;
INSERT INTO `spell_target_position` (`ID`, `EffectIndex`, `OrderIndex`, `MapID`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `VerifiedBuild`) VALUES
(70321, 0, 0, 648, -8421.722, 1320.2501, 102.38546, 0.6183, 0);

-- Claims Adjuster (37602): the yell belongs to the explosion (the gasbot triggers it). Retail says nothing at the hand-in.
-- The hand-in keeps removing the zone phase aura.
UPDATE `smart_scripts` SET `link`=0, `action_type`=28, `action_param1`=68480, `target_type`=7, `comment`='Claims Adjuster - On Quest ''447'' Finished - Remove Aura ''Phase - Quest Zone-Specific 05'''
    WHERE `entryorguid`=37602 AND `source_type`=0 AND `id`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=37602 AND `source_type`=0 AND `id`=2;

-- Life Savings: the Hot Rod's ram (70330, cast every 100 ms by the player's aura 70329) hits only named creatures.
-- On a retail sniff (12.1.7.71586) it knocks aside both Kezan Citizens and the Villa Mooks on the dock road.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=70330;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(13, 1, 70330, 0, 1, 31, 0, 3, 35063, 0, 0, 0, 0, '', 'Life Savings: Hot Rod Knockback - target Kezan Citizen'),
(13, 1, 70330, 0, 2, 31, 0, 3, 35075, 0, 0, 0, 0, '', 'Life Savings: Hot Rod Knockback - target Kezan Citizen'),
(13, 1, 70330, 0, 3, 31, 0, 3, 49218, 0, 0, 0, 0, '', 'Life Savings: Hot Rod Knockback - target Villa Mook');
