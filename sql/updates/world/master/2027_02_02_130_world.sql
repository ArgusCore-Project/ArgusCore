-- Thousand Needles: creatures that roam on retail stood still on the server.
-- Only spawns seen moving in a retail sniff (12.1.7.71586); the distance follows how far they went.
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (331564, 331621); -- Black Rat
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (329880); -- Cloud Serpent
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (330143); -- Ironeye the Invincible
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (329632); -- Scorpid
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (329694, 329726, 330657, 330659, 330840, 330841); -- Stranded Sparkleshell
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (329618, 329654, 329656, 329695, 330658); -- Stranded Sparkleshell
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (330168, 330221, 331658); -- Scorpid Cliffcrawler
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (330165, 330166, 330206, 331257, 331345, 331458, 331492, 331495, 331560, 331618, 331656); -- Scorpid Cliffcrawler
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (330167, 330222, 330225, 331058, 331256, 331347, 331559, 331614, 331622, 331637, 331657); -- Scorpid Cliffcrawler
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (331067, 331172); -- Needlespine Cobra
