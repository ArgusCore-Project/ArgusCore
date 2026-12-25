-- It's Our Problem Now (14473) and Monkey Business (14019): offered once Goblin Escape Pods is turned in. There are two versions of
-- that quest (14001, 14474) and only one is done; requiring 14001 alone locked both quests for a player who did 14474 (retail
-- sniff: both offered right after 14474)
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID` IN (14473, 14019);

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=19 AND `SourceEntry` IN (14473, 14019) AND `ConditionTypeOrReference`=8;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`,
    `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(19, 0, 14473, 0, 0, 8, 0, 14001, 0, 0, 0, 0, 0, '', 'It''s Our Problem Now: Goblin Escape Pods (14001) rewarded'),
(19, 0, 14473, 0, 1, 8, 0, 14474, 0, 0, 0, 0, 0, '', 'It''s Our Problem Now: or Goblin Escape Pods (14474) rewarded'),
(19, 0, 14019, 0, 0, 8, 0, 14001, 0, 0, 0, 0, 0, '', 'Monkey Business: Goblin Escape Pods (14001) rewarded'),
(19, 0, 14019, 0, 1, 8, 0, 14474, 0, 0, 0, 0, 0, '', 'Monkey Business: or Goblin Escape Pods (14474) rewarded');
