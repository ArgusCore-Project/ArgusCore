-- Quest 34428 "To Even the Odds" cannot be obtained in 7.3.5: it has no quest giver, and
-- the item it names (110742) has no ItemSparse row in the 7.3.5 client. The
-- quest is disabled and Qiana Moonshadow (79316) no longer completes it.
DELETE FROM `disables` WHERE `sourceType` = 1 AND `entry` = 34428;
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(1, 34428, 0, '', '', 'Obsolete quest: To Even the Odds');

DELETE FROM `creature_questender` WHERE `id` = 79316 AND `quest` = 34428;
