-- Miner Troubles (14021), Capturing the Unknown (14031) and Orcs Can Write? (14233): retail offers all three once 14248 is
-- turned in, and The Enemy of My Enemy (14234) needs all three. 14031 and 14233 were in an exclusive group, so taking one
-- hid the other (the Dead Orc Scout had no quest).
UPDATE `quest_template_addon` SET `PrevQuestID`=14248, `NextQuestID`=14234, `ExclusiveGroup`=-14021 WHERE `ID` IN (14021,14031,14233);
