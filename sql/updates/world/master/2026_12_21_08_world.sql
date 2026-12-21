-- Kezan gameobjects checked against a retail sniff (12.1.7.71586, the whole session in phase 378)
-- Five spawns the sniff shows in phase 378 sat in phase 169, which no player in Kezan can see (Kezan players are in
-- phases 378 to 384 only): Kaja'Cola (3), Kaja'mite Deposit and the First Bank of Kezan sign.
UPDATE `gameobject` SET `PhaseId` = 378 WHERE `PhaseId` = 169 AND `PhaseGroup` = 0 AND `guid` IN (222425, 222426, 222427, 222429, 222430);

-- Replacement Parts (201603, The Replacements): three spots the sniff shows that had no spawn
DELETE FROM `gameobject` WHERE `guid` IN (44000040, 44000041, 44000042);
INSERT INTO `gameobject` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`,
`position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`,
`VerifiedBuild`) VALUES
(44000040, 201603, 648, 4737, 0, '0', 0, 378, 0, -1, -8293.91, 1426.09, 39.6427, 1.0646, 0, 0, 0.50753784, 0.8616294, 120, 255, 1, 0),
(44000041, 201603, 648, 4737, 0, '0', 0, 378, 0, -1, -8218.278, 1487.7205, 39.692, 3.7525, 0, 0, -0.9537163, 0.3007079, 120, 255, 1, 0),
(44000042, 201603, 648, 4737, 0, '0', 0, 378, 0, -1, -8171.12, 1584.38, 24.8749, 5.0615, 0, 0, -0.573576, 0.81915236, 120, 255, 1, 0);
