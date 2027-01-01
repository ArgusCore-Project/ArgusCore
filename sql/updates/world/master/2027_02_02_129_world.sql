-- Southern Barrens: creatures that roam on retail stood still on the server.
-- Only spawns seen moving in a retail sniff (12.1.7.71586); the distance follows how far they went.
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (299326, 299338); -- Stormsnout
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (299107, 299118, 299149, 299157, 299184, 299200, 299230, 299263, 299269, 299330, 299343, 299344, 299368, 299372, 299378); -- Stormsnout
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (298530, 298544); -- Dig Rat
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (296947, 299237, 299334, 299486); -- Towering Plainstrider
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (299270, 299324, 299341, 299347, 299369, 299376, 299384, 299483); -- Towering Plainstrider
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (299262, 299398); -- Hecklefang Scavenger
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (299336); -- Elder Zhevra
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (299110); -- Elder Zhevra
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (299511, 299515); -- Outgrowth
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (299501); -- Lashvine
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (299503, 299508, 299509); -- Lashvine
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (298943, 298962, 299084); -- Thunderhead
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (298856, 298866, 298922, 298953, 298966, 298972, 299083, 299085, 299106); -- Thunderhead
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (298584, 298587, 298608); -- Disturbed Earth Elemental
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (298585, 298586, 298588, 298589, 298590, 298591, 298592, 298597, 298598, 298599, 298600, 298602, 298603, 298609, 298611, 298622, 298623, 298626); -- Disturbed Earth Elemental
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (298791, 298961); -- Landquaker Kodo
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (298870); -- Landquaker Kodo
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (298454, 298582, 298782, 298785, 298787, 298788, 298789, 298796, 298799, 298801, 298811, 298867, 298869, 298955, 298965); -- Landquaker Kodo
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (298963); -- Landquaker Bull
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (298455, 298463, 298466, 298959); -- Landquaker Bull
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (298453, 298460); -- Thunderhawk Cloudscraper
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (298447, 298456, 298457, 298458, 298459, 298605, 298613, 298617, 298618, 298624, 298767, 298790, 298792, 298797, 298855, 298858, 298875); -- Thunderhawk Cloudscraper
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (298446); -- Savannah Boar
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (298655, 298670); -- Savannah Boar
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (298615, 298621, 298679); -- Savannah Boar
