-- The Biggest Egg Ever (24744): retail has no The Biggest Egg Ever (201977) lying around; the egg only appears where the
-- Mechachicken (38224) dies, for the player who killed it (retail sniff). Remove the 13 static eggs and their spawn pool
DELETE FROM `pool_members` WHERE `type`=1 AND `poolSpawnId`=44000128;
DELETE FROM `pool_template` WHERE `entry`=44000128;
DELETE FROM `gameobject_addon` WHERE `guid` IN (SELECT `guid` FROM `gameobject` WHERE `id`=201977);
DELETE FROM `gameobject` WHERE `id`=201977;
