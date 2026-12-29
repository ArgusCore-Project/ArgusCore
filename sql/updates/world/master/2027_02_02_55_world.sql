-- Quest 30965 "Herding Cats" is marked obsolete and cannot be obtained or
-- completed in 7.3.5. Its provided item and ItemDrop1 name item 82464,
-- which has no ItemSparse row in the 7.3.5 client. The quest is disabled
-- and Groundskeeper Ponch (61660) no longer completes it; it had no quest
-- giver.
DELETE FROM `disables` WHERE `sourceType` = 1 AND `entry` = 30965;
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(1, 30965, 0, '', '', 'Obsolete quest: Herding Cats');

DELETE FROM `creature_questender` WHERE `id` = 61660 AND `quest` = 30965;
