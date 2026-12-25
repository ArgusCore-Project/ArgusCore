-- The Hammer (36682): retail has one at a time in the Dire Strait (retail sniff). The one at (904.7, 2524.9) shows up only with
-- phase 180, so it leaves phase group 476 (179 and 180), where it doubled the phase 179 one, and the copy of it in phase 180 goes
UPDATE `creature` SET `PhaseId`=180, `PhaseGroup`=0 WHERE `guid`=392323 AND `id`=36682;
DELETE FROM `creature_addon` WHERE `guid`=44001506;
DELETE FROM `creature` WHERE `guid`=44001506 AND `id`=36682;
