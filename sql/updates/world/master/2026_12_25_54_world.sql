-- She Loves Me, She Loves Me NOT! (25243) and What Kind of Name is Candy, Anyway? (25244), the two variants of one quest from 38387:
-- offered only once The Slave Pits (25213) is turned in (retail sniff)
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`) VALUES (25243, 25213), (25244, 25213)
ON DUPLICATE KEY UPDATE `PrevQuestID`=25213;
