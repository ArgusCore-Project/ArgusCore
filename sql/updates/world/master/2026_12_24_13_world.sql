-- Bomb-Throwing Monkey (34699): the work emote retail shows on these spawns.
UPDATE `creature_addon` SET `emote`=69 WHERE `guid` IN (390305, 390017, 389440);
UPDATE `creature_addon` SET `emote`=0 WHERE `guid`=390019;
INSERT IGNORE INTO `creature_addon` (`guid`,`emote`) VALUES (390305,69),(390017,69),(389440,69);

-- Nitro-Potassium Bananas (67917) are for the Bomb-Throwing Monkeys only.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=17 AND `SourceEntry`=67917;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(17,0,67917,0,0,31,1,3,34699,0,0,0,0,'','Nitro-Potassium Bananas - target must be a Bomb-Throwing Monkey');

-- Bomb-Throwing Monkey (34699): the spawns in phase 170 put on the 28 spots retail has them. The ones up in the trees stand still
-- there (retail keeps them in place in the branches); the ones on the ground wander a little. Several old spots were inside
-- trees or under the ground and are gone.
DELETE FROM `creature` WHERE `guid` IN (389459,389478,389479,389489,390013,390029,390205,390209,44000187);
DELETE FROM `creature_addon` WHERE `guid` IN (389459,389478,389479,389489,390013,390029,390205,390209,44000187);
UPDATE `creature` SET `position_x`=587.6875,`position_y`=3050.1367,`position_z`=8.1260,`MovementType`=1,`wander_distance`=5 WHERE `guid`=389427;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (389427,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=667.9375,`position_y`=3095.2239,`position_z`=5.1952,`MovementType`=1,`wander_distance`=5 WHERE `guid`=389429;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (389429,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=613.4492,`position_y`=3046.6006,`position_z`=10.8830,`MovementType`=1,`wander_distance`=5 WHERE `guid`=389430;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (389430,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=681.6327,`position_y`=3099.7385,`position_z`=30.7628,`MovementType`=0,`wander_distance`=0 WHERE `guid`=389431;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (389431,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=552.2014,`position_y`=3047.9062,`position_z`=7.6474,`MovementType`=1,`wander_distance`=5 WHERE `guid`=389432;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (389432,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=648.5382,`position_y`=3048.1138,`position_z`=10.6877,`MovementType`=1,`wander_distance`=5 WHERE `guid`=389440;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (389440,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=539.8229,`position_y`=3021.1580,`position_z`=17.3091,`MovementType`=1,`wander_distance`=5 WHERE `guid`=389445;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (389445,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=684.4880,`position_y`=3054.8300,`position_z`=34.5175,`MovementType`=0,`wander_distance`=0 WHERE `guid`=389451;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (389451,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=700.6562,`position_y`=3073.6320,`position_z`=10.1044,`MovementType`=1,`wander_distance`=5 WHERE `guid`=389453;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (389453,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=717.0098,`position_y`=3122.8506,`position_z`=7.0620,`MovementType`=1,`wander_distance`=5 WHERE `guid`=389454;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (389454,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=737.0186,`position_y`=3143.0168,`position_z`=8.6076,`MovementType`=1,`wander_distance`=5 WHERE `guid`=389455;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (389455,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=742.9880,`position_y`=3138.9600,`position_z`=15.1643,`MovementType`=0,`wander_distance`=0 WHERE `guid`=389458;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (389458,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=738.8993,`position_y`=3083.3958,`position_z`=12.6750,`MovementType`=1,`wander_distance`=5 WHERE `guid`=389484;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (389484,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=713.9219,`position_y`=3032.2822,`position_z`=13.9713,`MovementType`=1,`wander_distance`=5 WHERE `guid`=389487;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (389487,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=470.8455,`position_y`=2929.0686,`position_z`=15.5491,`MovementType`=1,`wander_distance`=5 WHERE `guid`=389516;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (389516,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=715.1035,`position_y`=2978.0366,`position_z`=17.0384,`MovementType`=1,`wander_distance`=5 WHERE `guid`=389896;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (389896,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=736.2917,`position_y`=3184.5503,`position_z`=9.1566,`MovementType`=1,`wander_distance`=5 WHERE `guid`=390015;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (390015,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=783.3820,`position_y`=3149.0598,`position_z`=11.6480,`MovementType`=1,`wander_distance`=5 WHERE `guid`=390017;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (390017,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=756.3837,`position_y`=3115.4932,`position_z`=12.4449,`MovementType`=1,`wander_distance`=5 WHERE `guid`=390019;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (390019,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=786.7691,`position_y`=3085.6885,`position_z`=13.8475,`MovementType`=1,`wander_distance`=5 WHERE `guid`=390020;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (390020,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=798.5340,`position_y`=3108.8535,`position_z`=14.6557,`MovementType`=1,`wander_distance`=5 WHERE `guid`=390023;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (390023,69) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=748.5799,`position_y`=3051.3594,`position_z`=14.0168,`MovementType`=1,`wander_distance`=5 WHERE `guid`=390028;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (390028,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=720.4030,`position_y`=3025.4000,`position_z`=31.8674,`MovementType`=0,`wander_distance`=0 WHERE `guid`=390031;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (390031,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=681.4420,`position_y`=3018.3538,`position_z`=14.8615,`MovementType`=1,`wander_distance`=5 WHERE `guid`=390305;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (390305,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=434.9415,`position_y`=2899.2656,`position_z`=41.2558,`MovementType`=0,`wander_distance`=0 WHERE `guid`=44000188;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (44000188,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=763.1560,`position_y`=3067.8100,`position_z`=34.5228,`MovementType`=0,`wander_distance`=0 WHERE `guid`=44001433;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (44001433,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=753.7083,`position_y`=3015.6824,`position_z`=13.8420,`MovementType`=1,`wander_distance`=5 WHERE `guid`=44001434;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (44001434,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
UPDATE `creature` SET `position_x`=760.7410,`position_y`=3171.3000,`position_z`=22.3762,`MovementType`=0,`wander_distance`=0 WHERE `guid`=44001435;
INSERT INTO `creature_addon` (`guid`,`emote`) VALUES (44001435,0) ON DUPLICATE KEY UPDATE `emote`=VALUES(`emote`);
