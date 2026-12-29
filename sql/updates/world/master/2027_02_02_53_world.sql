-- Quest 27147 "Kirtonos the Herald" was marked obsolete after Cataclysm and
-- cannot be obtained or completed in 7.3.5. Its ItemDrop4 names Blood of
-- Innocents (13523), which has no ItemSparse row in the 7.3.5 client.
-- The quest is disabled and Eva Sarkhoff (45107) no longer offers it.
DELETE FROM `disables` WHERE `sourceType` = 1 AND `entry` = 27147;
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(1, 27147, 0, '', '', 'Obsolete quest: Kirtonos the Herald');

DELETE FROM `creature_queststarter` WHERE `id` = 45107 AND `quest` = 27147;
DELETE FROM `creature_questender` WHERE `id` = 45107 AND `quest` = 27147;
