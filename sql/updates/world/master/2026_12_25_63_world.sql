-- The Biggest Egg Ever (24744): retail has a single Mechachicken (38224), wandering around (1249, 2413) and respawning there
-- (retail sniff). Remove the second spawn
DELETE FROM `creature_addon` WHERE `guid`=392661;
DELETE FROM `creature` WHERE `guid`=392661 AND `id`=38224;
