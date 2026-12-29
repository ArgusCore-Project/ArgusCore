-- Quest 34433 "Nullin' Void" cannot be obtained in 7.3.5: it has no quest giver, and
-- the item it names (113141) has no ItemSparse row in the 7.3.5 client. The
-- quest is disabled and Exarch Maladaar (79537) no longer completes it.
DELETE FROM `disables` WHERE `sourceType` = 1 AND `entry` = 34433;
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(1, 34433, 0, '', '', 'Obsolete quest: Nullin\' Void');

DELETE FROM `creature_questender` WHERE `id` = 79537 AND `quest` = 34433;
