-- Quest 31099 "Klaxx Attack" cannot be obtained in 7.3.5: it has no quest giver, and
-- the item it names (83776) has no ItemSparse row in the 7.3.5 client. The
-- quest is disabled and Lorewalker Cho (61962) no longer completes it.
DELETE FROM `disables` WHERE `sourceType` = 1 AND `entry` = 31099;
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(1, 31099, 0, '', '', 'Obsolete quest: Klaxx Attack');

DELETE FROM `creature_questender` WHERE `id` = 61962 AND `quest` = 31099;
