-- Quest 32125 "Don't Try So Hard" cannot be obtained in 7.3.5: it has no quest giver, and
-- the item it names (92016) has no ItemSparse row in the 7.3.5 client. The
-- quest is disabled and Image of Trade Prince Gallywix (67659) no longer completes it.
DELETE FROM `disables` WHERE `sourceType` = 1 AND `entry` = 32125;
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(1, 32125, 0, '', '', 'Obsolete quest: Don\'t Try So Hard');

DELETE FROM `creature_questender` WHERE `id` = 67659 AND `quest` = 32125;
