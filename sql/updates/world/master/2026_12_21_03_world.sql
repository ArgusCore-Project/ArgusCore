-- Kezan: Megs Dreadshredder (34874) showed a quest mark to every character without offering anything.
-- "The Keys to the Hot Rod" exists twice. 28607 is the spare set of keys (goblins only, offer text from build 45338,
-- offered only while the keys are lost and Rolling with my Homies was taken, see 2027_02_02_26). 28606 is an older copy
-- (build 15595 data, every race, no text, no conditions, the same reward) that Megs only takes in: as a turn-in quest
-- with nothing to stop it, it lit her quest mark for anyone, and choosing it was not possible from her menu.
-- Disabled here, not deleted, so it can be restored if 7.3.5 turns out to use it.
DELETE FROM `disables` WHERE `sourceType` = 1 AND `entry` = 28606;
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(1, 28606, 0, '', '', 'Quest: The Keys to the Hot Rod (older copy of 28607), lit a quest mark on Megs Dreadshredder for every character');
