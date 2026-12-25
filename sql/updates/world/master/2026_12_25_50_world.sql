-- Hobart Needs You (27139): offered only once It's a Town-In-A-Box (14245) is turned in (retail sniff: no quest at 36471 before that)
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`) VALUES (27139, 14245)
ON DUPLICATE KEY UPDATE `PrevQuestID`=14245;
