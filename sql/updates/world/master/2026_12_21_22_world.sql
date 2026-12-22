-- The New You (14109 male, 14110 female): Gappy Silvertooth, Szabo and Missa Spekkies hand out the quest items when
-- their gossip option is picked (66780 Shiny Bling, 66781 Hip New Outfit, 66782 Cool Shades). The SmartAI events
-- listened for gossip menu 3, which none of them uses, so nothing happened. Their menus are 10620, 10622 and 10624.
-- The option is only offered while one of the two quests is taken and the item is not yet in the bags.
UPDATE `smart_scripts` SET `event_param1` = 10620 WHERE `entryorguid` = 35126 AND `source_type` = 0 AND `id` = 0 AND `event_type` = 62;
UPDATE `smart_scripts` SET `event_param1` = 10622 WHERE `entryorguid` = 35128 AND `source_type` = 0 AND `id` = 0 AND `event_type` = 62;
UPDATE `smart_scripts` SET `event_param1` = 10624 WHERE `entryorguid` = 35130 AND `source_type` = 0 AND `id` = 0 AND `event_type` = 62;

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` IN (10620, 10622, 10624) AND `SourceEntry` = 0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`,
    `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `Comment`) VALUES
(15, 10620, 0, 0, 0, 9, 0, 14109, 0, 0, 0, 'Gappy Silvertooth - show option if The New You (14109) is taken'),
(15, 10620, 0, 0, 0, 2, 0, 47045, 1, 0, 1, 'Gappy Silvertooth - show option if the player has no Shiny Bling'),
(15, 10620, 0, 0, 1, 9, 0, 14110, 0, 0, 0, 'Gappy Silvertooth - show option if The New You (14110) is taken'),
(15, 10620, 0, 0, 1, 2, 0, 47045, 1, 0, 1, 'Gappy Silvertooth - show option if the player has no Shiny Bling'),
(15, 10622, 0, 0, 0, 9, 0, 14109, 0, 0, 0, 'Szabo - show option if The New You (14109) is taken'),
(15, 10622, 0, 0, 0, 2, 0, 47046, 1, 0, 1, 'Szabo - show option if the player has no Hip New Outfit'),
(15, 10622, 0, 0, 1, 9, 0, 14110, 0, 0, 0, 'Szabo - show option if The New You (14110) is taken'),
(15, 10622, 0, 0, 1, 2, 0, 47046, 1, 0, 1, 'Szabo - show option if the player has no Hip New Outfit'),
(15, 10624, 0, 0, 0, 9, 0, 14109, 0, 0, 0, 'Missa Spekkies - show option if The New You (14109) is taken'),
(15, 10624, 0, 0, 0, 2, 0, 47047, 1, 0, 1, 'Missa Spekkies - show option if the player has no Cool Shades'),
(15, 10624, 0, 0, 1, 9, 0, 14110, 0, 0, 0, 'Missa Spekkies - show option if The New You (14110) is taken'),
(15, 10624, 0, 0, 1, 2, 0, 47047, 1, 0, 1, 'Missa Spekkies - show option if the player has no Cool Shades');
