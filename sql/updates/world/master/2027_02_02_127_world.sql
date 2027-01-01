-- Northern Barrens: creatures that roam on retail stood still on the server.
-- Only spawns seen moving in a retail sniff (12.1.7.71586); the distance follows how far they went.
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (303956); -- Savannah Patriarch
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (301772); -- Sunscale Lashtail
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (301762, 301766, 301774, 301776, 301781); -- Sunscale Lashtail
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (301761, 301778, 301848, 301854, 301856); -- Sunscale Lashtail
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (301863, 302793); -- Kolkar Stormer
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (302699); -- Kolkar Stormer
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (303038); -- Witchwing Harpy
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (302922, 303047, 303056); -- Witchwing Harpy
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (303040); -- Witchwing Harpy
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (303053, 303055, 303062); -- Witchwing Roguefeather
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (303046, 303066, 303070); -- Witchwing Roguefeather
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (302984, 303016); -- Witchwing Slayer
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (302983, 302989, 302990, 302992, 302993, 302995, 303001, 303006, 303015, 303017, 303031, 303044); -- Witchwing Slayer
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (303014, 303020, 303021, 303032, 303034); -- Witchwing Slayer
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (303022, 303026); -- Witchwing Windcaller
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (302982, 302988, 302994, 302996, 303004, 303007, 303018, 303025); -- Witchwing Windcaller
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (303030); -- Witchwing Windcaller
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (303469); -- Venture Co. Enforcer
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (303460, 303464, 303468); -- Venture Co. Enforcer
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (303548, 303549); -- Venture Co. Drudger
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (303547, 303570, 303572, 303573); -- Venture Co. Drudger
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (303612); -- Venture Co. Peon
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (303611); -- Venture Co. Peon
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (303471); -- Venture Co. Overseer
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (303463, 303473); -- Venture Co. Overseer
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (301843); -- Kolkar Bloodcharger
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (301954); -- Kolkar Bloodcharger
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (302591, 302595); -- Oasis Snapjaw
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (301827, 301952, 301957, 301961, 301963, 302578, 302580, 302581, 302586, 302592, 302594, 302596, 302601, 302602, 302603, 302604, 302609, 302611); -- Oasis Snapjaw
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (301830, 301840, 301944, 301947, 301948, 301949, 301951, 301953, 301956, 302579, 302593, 302600, 302606, 302607, 302608, 302610); -- Oasis Snapjaw
