-- Mine Disposal, the Goblin Way (25058): offered only once Old Friends (25023) is turned in, together with Repel the Paratroopers
-- (25024) and The Heads of the SI:7 (25093) (retail sniff)
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`) VALUES (25058, 25023)
ON DUPLICATE KEY UPDATE `PrevQuestID`=25023;
