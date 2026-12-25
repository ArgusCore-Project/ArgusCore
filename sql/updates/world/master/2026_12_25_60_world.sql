-- What Kind of Name is Chip, Anyway? (25203, from Ace) and The Fastest Way to His Heart (25202, from Izzy), the two versions of the
-- Chip quest: offered once The Ultimate Footbomb Uniform (25201) is turned in. Retail offered 25203 right after 25200 and 25201
-- were turned in; requiring 25201 is our choice (a quest can name only one previous quest)
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`) VALUES (25202, 25201), (25203, 25201)
ON DUPLICATE KEY UPDATE `PrevQuestID`=25201;
