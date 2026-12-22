-- Map 648 (Kezan and the Lost Isles): what the NPCs do on their own, from a retail sniff of the whole map (12.1.7.71586).
-- Each row repeats a cast or emote the sniff shows the creature doing out of combat, with the interval it shows
-- (shortest and typical gap between two). Where retail shows it only in one chapter phase or place, a condition
-- keeps it there: the crying of Sassy, Megs, Maxx and Izzy is on the docks of chapter 7 (384, area 4768), the
-- socialites drink and chat at the party of chapter 6 (383), the mailbox bunnies look for mail birds on the Lost Isles
-- only (170, 179, 180), not in Kezan. Training dummy for Bamm: the Training Dummy (48304) next to him.

UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `ScriptName`='' AND `entry` IN (
34673, 34697, 35807, 38518, 35758, 35893, 35894, 36421, 36578, 36735, 37682, 38409,
38432, 38647, 39169, 43359, 48961, 49150);

DELETE FROM `smart_scripts` WHERE `entryorguid`=34673 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=34673 AND `SourceId`=0 AND `SourceGroup` IN (1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=34697 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=34697 AND `SourceId`=0 AND `SourceGroup` IN (1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=35807 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=35807 AND `SourceId`=0 AND `SourceGroup` IN (1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=38518 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=38518 AND `SourceId`=0 AND `SourceGroup` IN (1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=34668 AND `source_type`=0 AND `id` IN (19);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=34668 AND `SourceId`=0 AND `SourceGroup` IN (20);
DELETE FROM `smart_scripts` WHERE `entryorguid`=34874 AND `source_type`=0 AND `id` IN (7);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=34874 AND `SourceId`=0 AND `SourceGroup` IN (8);
DELETE FROM `smart_scripts` WHERE `entryorguid`=34695 AND `source_type`=0 AND `id` IN (3);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=34695 AND `SourceId`=0 AND `SourceGroup` IN (4);
DELETE FROM `smart_scripts` WHERE `entryorguid`=37708 AND `source_type`=0 AND `id` IN (1);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=37708 AND `SourceId`=0 AND `SourceGroup` IN (2);
DELETE FROM `smart_scripts` WHERE `entryorguid`=35053 AND `source_type`=0 AND `id` IN (5);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=35053 AND `SourceId`=0 AND `SourceGroup` IN (6);
DELETE FROM `smart_scripts` WHERE `entryorguid`=35054 AND `source_type`=0 AND `id` IN (4);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=35054 AND `SourceId`=0 AND `SourceGroup` IN (5);
DELETE FROM `smart_scripts` WHERE `entryorguid`=35234 AND `source_type`=0 AND `id` IN (1, 2);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=35234 AND `SourceId`=0 AND `SourceGroup` IN (2, 3);
DELETE FROM `smart_scripts` WHERE `entryorguid`=35294 AND `source_type`=0 AND `id` IN (1);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=35294 AND `SourceId`=0 AND `SourceGroup` IN (2);
DELETE FROM `smart_scripts` WHERE `entryorguid`=35758 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=35758 AND `SourceId`=0 AND `SourceGroup` IN (1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=35893 AND `source_type`=0 AND `id` IN (0, 1, 2);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=35893 AND `SourceId`=0 AND `SourceGroup` IN (1, 2, 3);
DELETE FROM `smart_scripts` WHERE `entryorguid`=35894 AND `source_type`=0 AND `id` IN (0, 1, 2);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=35894 AND `SourceId`=0 AND `SourceGroup` IN (1, 2, 3);
DELETE FROM `smart_scripts` WHERE `entryorguid`=36421 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=36421 AND `SourceId`=0 AND `SourceGroup` IN (1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=36578 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=36578 AND `SourceId`=0 AND `SourceGroup` IN (1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=36735 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=36735 AND `SourceId`=0 AND `SourceGroup` IN (1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=37682 AND `source_type`=0 AND `id` IN (0, 1, 2, 3, 4);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=37682 AND `SourceId`=0 AND `SourceGroup` IN (1, 2, 3, 4, 5);
DELETE FROM `smart_scripts` WHERE `entryorguid`=38409 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=38409 AND `SourceId`=0 AND `SourceGroup` IN (1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=38432 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=38432 AND `SourceId`=0 AND `SourceGroup` IN (1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=38647 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=38647 AND `SourceId`=0 AND `SourceGroup` IN (1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=39169 AND `source_type`=0 AND `id` IN (0, 1);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=39169 AND `SourceId`=0 AND `SourceGroup` IN (1, 2);
DELETE FROM `smart_scripts` WHERE `entryorguid`=43359 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=43359 AND `SourceId`=0 AND `SourceGroup` IN (1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=24021 AND `source_type`=0 AND `id` IN (1);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=24021 AND `SourceId`=0 AND `SourceGroup` IN (2);
DELETE FROM `smart_scripts` WHERE `entryorguid`=48949 AND `source_type`=0 AND `id` IN (1, 2);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=48949 AND `SourceId`=0 AND `SourceGroup` IN (2, 3);
DELETE FROM `smart_scripts` WHERE `entryorguid`=48961 AND `source_type`=0 AND `id` IN (0, 1);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=48961 AND `SourceId`=0 AND `SourceGroup` IN (1, 2);
DELETE FROM `smart_scripts` WHERE `entryorguid`=51411 AND `source_type`=0 AND `id` IN (1);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=51411 AND `SourceId`=0 AND `SourceGroup` IN (2);
DELETE FROM `smart_scripts` WHERE `entryorguid`=49150 AND `source_type`=0 AND `id` IN (0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=49150 AND `SourceId`=0 AND `SourceGroup` IN (1);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`,
    `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action_type`, `action_param1`, `action_param2`, `action_param3`,
    `action_param4`, `action_param5`, `action_param6`, `action_param7`, `target_type`, `target_param1`, `target_param2`, `target_param3`,
    `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(34673, 0, 0, 0, 1, 0, 100, 0, 2000, 7000, 6000, 8000, 11, 69509, 0, 0, 0, 0, 0, 0, 19, 48304, 30, 0, 0, 0, 0, 0,
    'Bamm Megabomb - Out of Combat - Cast Shoot Gun on Training Dummy'),
(34697, 0, 0, 0, 1, 0, 100, 0, 5000, 20000, 16000, 30000, 5, 33, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Warrior-Matic NX-01 - Out of Combat - Play Emote Wound'),
(35807, 0, 0, 0, 1, 0, 100, 0, 5000, 20000, 17000, 30000, 5, 33, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Warrior-Matic NX-01 - Out of Combat - Play Emote Wound'),
(38518, 0, 0, 0, 1, 0, 100, 0, 5000, 20000, 20000, 30000, 5, 33, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Warrior-Matic NX-01 - Out of Combat - Play Emote Wound'),
(34668, 0, 19, 0, 1, 0, 100, 0, 2000, 8000, 7000, 12000, 5, 18, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Sassy Hardwrench - Out of Combat - Play Emote Cry (chapter 7, docks)'),
(34874, 0, 7, 0, 1, 0, 100, 0, 2000, 8000, 7000, 12000, 5, 18, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Megs Dreadshredder - Out of Combat - Play Emote Cry (chapter 7, docks)'),
(34695, 0, 3, 0, 1, 0, 100, 0, 2000, 8000, 7000, 12000, 5, 18, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Maxx Avalanche - Out of Combat - Play Emote Cry (chapter 7, docks)'),
(37708, 0, 1, 0, 1, 0, 100, 0, 2000, 8000, 7000, 12000, 5, 18, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Izzy - Out of Combat - Play Emote Cry (chapter 7, docks)'),
(35053, 0, 5, 0, 1, 0, 100, 0, 5000, 15000, 6000, 30000, 10, 11, 273, 6, 274, 25, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Candy Cane - Out of Combat - Play Random Emote (chapters 3 to 7)'),
(35054, 0, 4, 0, 1, 0, 100, 0, 5000, 15000, 6000, 30000, 10, 11, 25, 274, 273, 6, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Chip Endale - Out of Combat - Play Random Emote (chapters 3 to 7)'),
(35234, 0, 1, 0, 1, 0, 100, 0, 3000, 10000, 7000, 15000, 11, 67020, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Hired Looter - Out of Combat - Cast Throw Super-Splody Cocktail'),
(35234, 0, 2, 0, 1, 0, 100, 0, 5000, 20000, 10000, 40000, 10, 21, 94, 15, 11, 14, 4, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Hired Looter - Out of Combat - Play Random Emote'),
(35294, 0, 1, 0, 1, 0, 100, 0, 1000, 3000, 1100, 1500, 5, 71, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Rebellious Troll - Out of Combat - Play Emote Cheer (chapter 6)'),
(35758, 0, 0, 0, 1, 0, 100, 0, 3000, 10000, 10000, 15000, 11, 65977, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Bamm Megabomb - Out of Combat - Cast Bamm Megabomb: Shooting - Cosmetic'),
(35893, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 2000, 3000, 11, 15620, 0, 0, 0, 0, 0, 0, 19, 35896, 40, 0, 0, 0, 0, 0,
    'Kilag Gorefang - Out of Combat - Cast Shoot on Poison Spitter'),
(35893, 0, 1, 0, 4, 0, 100, 0, 0, 0, 0, 0, 21, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Kilag Gorefang - On Aggro - Disallow Combat Movement'),
(35893, 0, 2, 0, 0, 0, 100, 0, 0, 1000, 2000, 3000, 11, 15620, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Kilag Gorefang - In Combat - Cast Shoot on Victim'),
(35894, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 2000, 3000, 11, 15620, 0, 0, 0, 0, 0, 0, 19, 35896, 40, 0, 0, 0, 0, 0,
    'Orc Scout - Out of Combat - Cast Shoot on Poison Spitter'),
(35894, 0, 1, 0, 4, 0, 100, 0, 0, 0, 0, 0, 21, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Orc Scout - On Aggro - Disallow Combat Movement'),
(35894, 0, 2, 0, 0, 0, 100, 0, 0, 1000, 2000, 3000, 11, 15620, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Orc Scout - In Combat - Cast Shoot on Victim'),
(36421, 0, 0, 0, 1, 0, 100, 0, 2000, 8000, 4000, 8000, 5, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Orc Survivor - Out of Combat - Play Emote Talk'),
(36578, 0, 0, 0, 1, 0, 100, 0, 3000, 10000, 6000, 30000, 5, 35, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Bastia - Out of Combat - Play Emote Attack Unarmed'),
(36735, 0, 0, 0, 1, 0, 100, 0, 10000, 60000, 60000, 90000, 5, 377, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Teraptor Matriarch - Out of Combat - Play Emote Mount Special'),
(37682, 0, 0, 0, 1, 0, 100, 0, 2000, 8000, 4000, 15000, 11, 78105, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    '447 Fireworks Bunny - Out of Combat - Cast Green Firework'),
(37682, 0, 1, 0, 1, 0, 100, 0, 2000, 8000, 3000, 8000, 11, 78102, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    '447 Fireworks Bunny - Out of Combat - Cast Red Streaks Firework'),
(37682, 0, 2, 0, 1, 0, 100, 0, 4000, 10000, 6000, 12000, 11, 78103, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    '447 Fireworks Bunny - Out of Combat - Cast Yellow Rose Firework'),
(37682, 0, 3, 0, 1, 0, 100, 0, 4000, 12000, 8000, 14000, 11, 78104, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    '447 Fireworks Bunny - Out of Combat - Cast Blue Firework'),
(37682, 0, 4, 0, 1, 0, 100, 0, 6000, 15000, 10000, 20000, 11, 78106, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    '447 Fireworks Bunny - Out of Combat - Cast Purple Firework'),
(38409, 0, 0, 0, 1, 0, 100, 0, 3000, 15000, 6000, 30000, 10, 274, 1, 6, 5, 273, 25, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Goblin Survivor - Out of Combat - Play Random Emote'),
(38432, 0, 0, 0, 1, 0, 100, 0, 3000, 10000, 5000, 15000, 5, 92, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Megs Dreadshredder - Out of Combat - Play Emote Eat'),
(38647, 0, 0, 0, 1, 0, 100, 0, 3000, 15000, 12000, 40000, 10, 5, 274, 273, 25, 6, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Izzy - Out of Combat - Play Random Emote'),
(39169, 0, 0, 0, 1, 0, 100, 0, 10000, 100000, 107000, 110000, 11, 73561, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Lost Isles Mail Bird - Out of Combat - Cast Lost Isles Mail Bird: Aura Timer'),
(39169, 0, 1, 0, 1, 0, 100, 0, 10000, 100000, 107000, 110000, 11, 73554, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Lost Isles Mail Bird - Out of Combat - Cast Lost Isles Mail Bird: Mail Bag'),
(43359, 0, 0, 0, 1, 0, 100, 0, 2000, 40000, 20000, 46000, 11, 70097, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'ELM General Purpose Bunny Infinite Hide Body - Out of Combat - Cast Fiery Boulder (Kezan chapters 3 to 5)'),
(24021, 0, 1, 0, 1, 0, 100, 0, 1000, 3000, 1100, 1300, 11, 73557, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'ELM General Purpose Bunny (scale x0.01) - Out of Combat - Cast Mailbox Bunny: Find Lost Isles Mail Bird (Lost Isles)'),
(48949, 0, 1, 0, 1, 0, 100, 0, 3000, 15000, 5000, 30000, 11, 91292, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Kezan Socialite - Out of Combat - Cast Drink Alcohol (chapter 6)'),
(48949, 0, 2, 0, 1, 0, 100, 0, 3000, 15000, 7000, 25000, 10, 6, 25, 274, 273, 11, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Kezan Socialite - Out of Combat - Play Random Emote (chapter 6)'),
(48961, 0, 0, 0, 1, 0, 100, 0, 3000, 15000, 13000, 55000, 11, 91292, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Kezan Socialite - Out of Combat - Cast Drink Alcohol (chapter 6)'),
(48961, 0, 1, 0, 1, 0, 100, 0, 3000, 15000, 7000, 30000, 10, 5, 274, 25, 1, 6, 273, 11, 1, 0, 0, 0, 0, 0, 0, 0,
    'Kezan Socialite - Out of Combat - Play Random Emote (chapter 6)'),
(51411, 0, 1, 0, 1, 0, 100, 0, 3000, 10000, 5000, 15000, 10, 11, 274, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Neill Penny - Out of Combat - Play Random Emote (chapter 6)'),
(49150, 0, 0, 0, 1, 0, 100, 0, 10000, 60000, 60000, 130000, 10, 377, 35, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    'Subject Nine - Out of Combat - Play Random Emote');

INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`,
    `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(22, 20, 34668, 0, 0, 26, 1, 384, 0, 0, 0, 0, 0, '', 'Sassy Hardwrench: Play Emote Cry (chapter 7, docks) only in phase 384'),
(22, 20, 34668, 0, 0, 23, 1, 4768, 0, 0, 0, 0, 0, '', 'Sassy Hardwrench: Play Emote Cry (chapter 7, docks) only in area 4768'),
(22, 8, 34874, 0, 0, 26, 1, 384, 0, 0, 0, 0, 0, '', 'Megs Dreadshredder: Play Emote Cry (chapter 7, docks) only in phase 384'),
(22, 8, 34874, 0, 0, 23, 1, 4768, 0, 0, 0, 0, 0, '', 'Megs Dreadshredder: Play Emote Cry (chapter 7, docks) only in area 4768'),
(22, 4, 34695, 0, 0, 26, 1, 384, 0, 0, 0, 0, 0, '', 'Maxx Avalanche: Play Emote Cry (chapter 7, docks) only in phase 384'),
(22, 4, 34695, 0, 0, 23, 1, 4768, 0, 0, 0, 0, 0, '', 'Maxx Avalanche: Play Emote Cry (chapter 7, docks) only in area 4768'),
(22, 2, 37708, 0, 0, 26, 1, 384, 0, 0, 0, 0, 0, '', 'Izzy: Play Emote Cry (chapter 7, docks) only in phase 384'),
(22, 2, 37708, 0, 0, 23, 1, 4768, 0, 0, 0, 0, 0, '', 'Izzy: Play Emote Cry (chapter 7, docks) only in area 4768'),
(22, 6, 35053, 0, 0, 26, 1, 378, 0, 0, 1, 0, 0, '', 'Candy Cane: Play Random Emote (chapters 3 to 7) only not in phase 378'),
(22, 5, 35054, 0, 0, 26, 1, 378, 0, 0, 1, 0, 0, '', 'Chip Endale: Play Random Emote (chapters 3 to 7) only not in phase 378'),
(22, 2, 35294, 0, 0, 26, 1, 383, 0, 0, 0, 0, 0, '', 'Rebellious Troll: Play Emote Cheer (chapter 6) only in phase 383'),
(22, 1, 43359, 0, 0, 26, 1, 382, 0, 0, 0, 0, 0, '',
    'ELM General Purpose Bunny Infinite Hide Body: Cast Fiery Boulder (Kezan chapters 3 to 5) only in phase 382'),
(22, 1, 43359, 0, 1, 26, 1, 383, 0, 0, 0, 0, 0, '',
    'ELM General Purpose Bunny Infinite Hide Body: Cast Fiery Boulder (Kezan chapters 3 to 5) only in phase 383'),
(22, 1, 43359, 0, 2, 26, 1, 384, 0, 0, 0, 0, 0, '',
    'ELM General Purpose Bunny Infinite Hide Body: Cast Fiery Boulder (Kezan chapters 3 to 5) only in phase 384'),
(22, 2, 24021, 0, 0, 26, 1, 170, 0, 0, 0, 0, 0, '',
    'ELM General Purpose Bunny (scale x0.01): Cast Mailbox Bunny: Find Lost Isles Mail Bird (Lost Isles) only in phase 170'),
(22, 2, 24021, 0, 1, 26, 1, 179, 0, 0, 0, 0, 0, '',
    'ELM General Purpose Bunny (scale x0.01): Cast Mailbox Bunny: Find Lost Isles Mail Bird (Lost Isles) only in phase 179'),
(22, 2, 24021, 0, 2, 26, 1, 180, 0, 0, 0, 0, 0, '',
    'ELM General Purpose Bunny (scale x0.01): Cast Mailbox Bunny: Find Lost Isles Mail Bird (Lost Isles) only in phase 180'),
(22, 2, 48949, 0, 0, 26, 1, 383, 0, 0, 0, 0, 0, '', 'Kezan Socialite: Cast Drink Alcohol (chapter 6) only in phase 383'),
(22, 3, 48949, 0, 0, 26, 1, 383, 0, 0, 0, 0, 0, '', 'Kezan Socialite: Play Random Emote (chapter 6) only in phase 383'),
(22, 1, 48961, 0, 0, 26, 1, 383, 0, 0, 0, 0, 0, '', 'Kezan Socialite: Cast Drink Alcohol (chapter 6) only in phase 383'),
(22, 2, 48961, 0, 0, 26, 1, 383, 0, 0, 0, 0, 0, '', 'Kezan Socialite: Play Random Emote (chapter 6) only in phase 383'),
(22, 2, 51411, 0, 0, 26, 1, 383, 0, 0, 0, 0, 0, '', 'Neill Penny: Play Random Emote (chapter 6) only in phase 383');
