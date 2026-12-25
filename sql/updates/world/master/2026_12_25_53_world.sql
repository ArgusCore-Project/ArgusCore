-- Escape Velocity (25214): offered only once The Slave Pits (25213) is turned in (retail sniff)
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`) VALUES (25214, 25213)
ON DUPLICATE KEY UPDATE `PrevQuestID`=25213;
