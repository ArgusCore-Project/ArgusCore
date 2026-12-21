-- Kezan, Rolling with my Homies (14071): the homies are picked up through their client area triggers.
-- A retail sniff of the quest credits Izzy, Gobber and Ace the moment the client enters area trigger 5499, 5498 and 5497
-- (each radius 15, phase 378 in AreaTrigger.db2 7.3.5.26972), about 14 yards from each homie. The old pick up was a
-- 10-yard line-of-sight check on the homie itself, which needed the car driven closer than on retail.
DELETE FROM `areatrigger_scripts` WHERE `entry` IN (5497, 5498, 5499);
INSERT INTO `areatrigger_scripts` (`entry`, `ScriptName`) VALUES
(5497, 'at_kezan_homie_pick_up'),
(5498, 'at_kezan_homie_pick_up'),
(5499, 'at_kezan_homie_pick_up');

-- 34890 Izzy, 34892 Ace, 34954 Gobber: the removed line-of-sight script
UPDATE `creature_template` SET `ScriptName` = '' WHERE `entry` IN (34890, 34892, 34954) AND `ScriptName` = 'npc_kezan_homie';
