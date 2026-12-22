-- Kezan Citizens (35063, 35075) that stand still on retail. Each spawn here matches a citizen in the retail sniffs
-- (within 3 yd of where it appeared) that never moved, but had random movement in the DB. With the script no longer
-- forcing every street 35063 to wander, the spawn's own movement type decides.
UPDATE `creature` SET `MovementType` = 0, `wander_distance` = 0 WHERE `id` IN (35063, 35075) AND `guid` IN (
    251594,  251749,  251802,  251803,  251815,  251823,  251978,  251982,  251985,  252149,  252199,  252914,
    252920,  252922,  252928,  252929,  252932,  252933,  252937,  252938,  252947,  252948,  252964,  252965,
    252968,  252970,  252971,  252972,  253004,  253009,  253011,  253026,  253049,  253110,  253167,  253171,
    253502,  253503,  253524,  253530,  253534,  253537,  253539,  253543,  253544,  253553,  253554,  253558,
    253560,  253565,  253568,  253586,  253591,  253602,  253646,  253654,  253670,  253732,  44000195,  44000197,
    44000198,  44000229,  44000235,  44000236);

-- Chapter 1 (phase 378) checked against the chapter-1 sniff alone, which shows the line of citizens at -8380..-8320,
-- 1725 standing still (47 of 48); the full-map sniff only has later chapters walking there.
UPDATE `creature` SET `MovementType` = 0, `wander_distance` = 0 WHERE `id` IN (35063, 35075) AND `guid` IN (
    251594, 251749, 251803, 251815, 251823, 251828, 251925, 251927, 251945, 251947, 251949, 251956, 251957, 251978,
    251985, 252034, 252149, 252199, 44000228, 44000229, 44000235);
UPDATE `creature` SET `MovementType` = 0, `wander_distance` = 0 WHERE `id` IN (35063, 35075) AND `map` = 648 AND
    `PhaseId` = 378 AND `position_x` BETWEEN -8380 AND -8320 AND `position_y` BETWEEN 1715 AND 1735;
