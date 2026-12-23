-- Robbing Hoods (14121): "Use your Hot Rod to run over Hired Looters and get their Stolen Loot."
-- The Hot Rod's knockback (66301) hits Hired Looters (35234) again (removed in 2026_12_23_03, where retail showed no hit;
-- that player killed the looters with spells). spell_kezan_hot_rod_knockback then has a hit looter hand over its Stolen
-- Loot (67041) to the driver while the quest is taken, and die.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=66301 AND `ConditionTypeOrReference`=31 AND `ConditionValue2`=35234;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(13, 1, 66301, 0, 3, 31, 0, 3, 35234, 0, 0, 0, 0, '', 'Hot Rod - Knockback - target Hired Looter');

DELETE FROM `spell_script_names` WHERE `spell_id`=66301 AND `ScriptName`='spell_kezan_hot_rod_knockback';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(66301, 'spell_kezan_hot_rod_knockback');

-- The New You for female goblins (14110) had no quest script, so the homies (Ace, Gobber, Izzy) never left the Hot Rod.
-- It uses the same script as the male quest (14109).
UPDATE `quest_template_addon` SET `ScriptName`='quest_kezan_the_new_you' WHERE `ID`=14110;
