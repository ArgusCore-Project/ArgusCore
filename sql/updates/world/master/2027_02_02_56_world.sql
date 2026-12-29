-- Quest 31017 "The Humble Grummle" cannot be obtained in 7.3.5: it has no quest giver, and
-- the item it names (82809) has no ItemSparse row in the 7.3.5 client. The
-- quest is disabled and Lorewalker Cho (61962) no longer completes it.
DELETE FROM `disables` WHERE `sourceType` = 1 AND `entry` = 31017;
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(1, 31017, 0, '', '', 'Obsolete quest: The Humble Grummle');

DELETE FROM `creature_questender` WHERE `id` = 61962 AND `quest` = 31017;
