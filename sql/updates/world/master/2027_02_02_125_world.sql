-- Kezan: creatures that roam on retail stood still on the server.
-- Only spawns seen moving in a retail sniff (12.1.7.71586); the distance follows how far they went.
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (251690, 252056, 252099, 252861, 252986, 253000, 253037, 253163, 253183, 253303, 253305, 253316, 253472, 253486, 253623, 253634, 253636, 253639, 253640); -- Black Rat
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (251812, 252072, 252862, 253020, 253042, 253522, 253593, 253624, 253647, 44000487); -- Black Rat
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (253279, 253587); -- Roach
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (251621, 251622, 251695, 251941, 251972, 252985, 253239, 253497, 253613, 253641); -- Roach
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (251645); -- Roach
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (251806, 44000422, 44000436); -- Strand Crab
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (252854, 252856, 252866); -- Tunneling Worm
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (44000191); -- Tunneling Worm
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (253338); -- Rabbot
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (252910); -- Rabbot
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (251743, 251756, 251769, 251787, 252497, 253480, 253666, 44001321); -- Rabbot
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (253692); -- Robo-Chick
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (251618, 251850, 251892, 251950, 252889, 253208, 253254, 253258, 253671); -- Robo-Chick
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (251745, 251874, 251878, 251929, 251991, 252888, 252909, 252930, 253093, 253114, 253289, 253552, 253579); -- Rabid Nut Varmint 5000
