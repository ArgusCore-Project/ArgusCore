-- Lost Isles: goblin survivors and miners work.
-- Animation and stand state of each spawn from a retail sniff (12.1.7.71586), taken
-- only where the spawn stands on the sniffed spot and kept that state while in view.
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 233 WHERE `guid` IN (390079); -- Smart Mining Monkey
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 69 WHERE `guid` IN (390640); -- Frightened Miner
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 233 WHERE `guid` IN (390645); -- Frightened Miner
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 431 WHERE `guid` IN (393673, 394843); -- Foreman Dampwick
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 133 WHERE `guid` IN (393547, 394984); -- Geargrinder Gizmo
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 69 WHERE `guid` IN (394043, 394982); -- Hobart Grapplehammer
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 233 WHERE `guid` IN (394435); -- Assistant Greely
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 233 WHERE `guid` IN (394401, 394410, 394420, 394422, 394459, 394462, 394498); -- Goblin Survivor
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 69 WHERE `guid` IN (394415, 394425, 394463, 394465, 394473, 394496, 394518, 395040, 395053, 395067, 395070, 395072, 395084); -- Goblin Survivor
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 69 WHERE `guid` IN (394492); -- Ace
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 69 WHERE `guid` IN (394452); -- Izzy
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 233 WHERE `guid` IN (394411, 394430, 394443, 394475, 394483, 394497, 394512); -- Kezan Citizen
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 69 WHERE `guid` IN (394439, 395045, 395046, 395057, 395071); -- Kezan Citizen
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 69 WHERE `guid` IN (394469); -- Gobber
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 10 WHERE `guid` IN (395052); -- Gobber
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 234 WHERE `guid` IN (392485, 392494); -- Orc Survivor
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 69 WHERE `guid` IN (392487, 392492); -- Orc Survivor
