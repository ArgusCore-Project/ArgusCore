-- Who's Top of the Food Chain Now? (24816): offered only once The Biggest Egg Ever (24744) is turned in (retail sniff: Hobart
-- Gearhammer 38120 offers nothing new until then)
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`) VALUES (24816, 24744)
ON DUPLICATE KEY UPDATE `PrevQuestID`=24744;
