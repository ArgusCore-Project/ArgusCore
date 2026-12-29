-- Quest 34738 "Nullin' Void" cannot be obtained in 7.3.5: it has no quest giver, and
-- the item it names (113141) has no ItemSparse row in the 7.3.5 client. The
-- quest is disabled and Lady Liadrin (79675) no longer completes it.
DELETE FROM `disables` WHERE `sourceType` = 1 AND `entry` = 34738;
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(1, 34738, 0, '', '', 'Obsolete quest: Nullin\' Void');

DELETE FROM `creature_questender` WHERE `id` = 79675 AND `quest` = 34738;
