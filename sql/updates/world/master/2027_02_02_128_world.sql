-- Orgrimmar: creatures that roam on retail stood still on the server.
-- Only spawns seen moving in a retail sniff (12.1.7.71586); the distance follows how far they went.
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (310882, 310884); -- White Chicken
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (287118, 310889); -- White Chicken
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (310856, 375542, 375543); -- Dung Beetle
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (286586, 287070, 287156, 310908, 375532); -- Dung Beetle
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (258762, 286618, 286816, 287230, 310858, 310877, 310906); -- Dung Beetle
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (286626, 286828, 287097, 287211, 310843); -- Spiny Lizard
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (286620, 286689, 287205, 287210, 287242, 310828); -- Spiny Lizard
