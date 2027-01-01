-- Eastern Kingdoms: creatures that roam on retail stood still on the server.
-- Only spawns seen moving in a retail sniff (12.1.7.71586); the distance follows how far they went.
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (280946); -- Bandit
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (280932); -- Bandit
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (317544, 317547); -- Venom Web Spider
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (317499, 317520, 317521, 317523, 317526, 317545, 317546, 317583, 317804, 317805, 317809); -- Venom Web Spider
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (317204, 317368); -- Black Ravager
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (337386); -- Young Stranglethorn Tiger
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (337883); -- Lashtail Raptor
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (336798); -- Stone Maw Basilisk
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (338300, 338301, 338302, 338326, 338329, 338380, 338417); -- Cold Eye Basilisk
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (337190); -- River Crocolisk
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (337108); -- River Crocolisk
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (335889, 335892); -- Naga Explorer
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (317794); -- Black Rat
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (317275, 317752, 317780, 317801); -- Black Rat
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (338059); -- Elder Snapjaw Crocolisk
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (336162); -- Strand Crab
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (337110); -- Strand Crab
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (337267); -- Strand Crab
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (317231); -- Corpseweed
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (317205); -- Blackbelly Forager
UPDATE `creature` SET `wander_distance` = 10, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (317263); -- Blackbelly Forager
UPDATE `creature` SET `wander_distance` = 3, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (336286); -- Long-tailed Mole
UPDATE `creature` SET `wander_distance` = 5, `MovementType` = 1 WHERE `MovementType` = 0 AND `guid` IN (336416); -- Long-tailed Mole
