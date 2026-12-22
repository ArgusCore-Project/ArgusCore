-- Map 648 (Kezan and the Lost Isles): spawn movement checked against a retail sniff of the whole map (12.1.7.71586)
-- Townsfolk, quest givers and guards that stand still on retail but wandered here (Bamm Megabomb, Fizz Lighter,
-- Assistant Greely, the partygoers, socialites, KTC waiters, Hired Looters, Villa Mooks, Rebellious Trolls, the
-- stealthed SI:7 Assassins, ...), and critters and beasts that wander on retail but stood still here (rats, roaches,
-- crabs, Rabbots, Robo-Chicks, Wild Cluckers, raptors, Pterrordax). Only spawns the sniff shows doing one of the two;
-- a spawn the sniff saw walking off its spot keeps wandering.
UPDATE `creature` SET `MovementType`=0, `wander_distance`=0 WHERE `map`=648 AND `MovementType`=1 AND `guid` IN (
251716, 251726, 252252, 252278, 252288, 252297, 252302, 252329, 252338, 252339, 252380, 252383, 252389, 252394, 252395, 252396,
252410, 252415, 252422, 252433, 252440, 252448, 252461, 252462, 252463, 252466, 252472, 252479, 252500, 252609, 252665, 252695,
252712, 252739, 252740, 252775, 252837, 252845, 252846, 252850, 252852, 252859, 252860, 252867, 252923, 252945, 252950, 253104,
253109, 253113, 253125, 253237, 253240, 253241, 253242, 253243, 253246, 253247, 253248, 253249, 253252, 253255, 253256, 253259,
253260, 253261, 253262, 253267, 253288, 390833, 390834);
UPDATE `creature` SET `MovementType`=1, `wander_distance`=10 WHERE `map`=648 AND `MovementType`=0 AND `guid` IN (
251944, 252049, 252063, 252075, 252083, 252088, 252092, 252358, 252832, 253103, 253200, 253265, 253770, 390028, 390030, 390049,
390052, 390121, 390130, 390206, 390209, 390210, 390631, 390913, 390917, 390968, 391028, 391032, 391034, 391044, 391045, 391046,
392299, 392327, 392331, 392671, 392672);
