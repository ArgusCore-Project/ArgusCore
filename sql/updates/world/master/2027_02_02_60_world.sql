-- Quest 33071 "The Call of War" cannot be obtained in 7.3.5: it has no quest giver, and
-- the item it names (107803) has no ItemSparse row in the 7.3.5 client. The
-- quest is disabled and Sylene (73106) no longer completes it.
DELETE FROM `disables` WHERE `sourceType` = 1 AND `entry` = 33071;
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(1, 33071, 0, '', '', 'Obsolete quest: The Call of War');

DELETE FROM `creature_questender` WHERE `id` = 73106 AND `quest` = 33071;
