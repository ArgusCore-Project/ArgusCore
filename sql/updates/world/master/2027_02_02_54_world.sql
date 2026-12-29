-- Quest 30520 "Tummy Trouble" is marked obsolete and cannot be obtained or
-- completed in 7.3.5. Its ItemDrop1 names Gooseberries (80129), which has
-- no ItemSparse row in the 7.3.5 client. The quest is disabled and Gina
-- Mudclaw (58706) no longer completes it; it had no quest giver.
DELETE FROM `disables` WHERE `sourceType` = 1 AND `entry` = 30520;
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(1, 30520, 0, '', '', 'Obsolete quest: Tummy Trouble');

DELETE FROM `creature_questender` WHERE `id` = 58706 AND `quest` = 30520;
