-- Quest 33074 "The Memory of Fire" cannot be obtained in 7.3.5: it has no quest giver, and
-- the item it names (107274) has no ItemSparse row in the 7.3.5 client. The
-- quest is disabled and Loreseeker Heidii (74121) no longer completes it.
DELETE FROM `disables` WHERE `sourceType` = 1 AND `entry` = 33074;
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(1, 33074, 0, '', '', 'Obsolete quest: The Memory of Fire');

DELETE FROM `creature_questender` WHERE `id` = 74121 AND `quest` = 33074;
