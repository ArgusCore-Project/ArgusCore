-- Send a Message (24929) and Free the Captives (24925): offered once Oomlot Village (24924) is turned in, and both are done before
-- Oomlot Dealt With (24937). They were in a positive exclusive group, which let a player take only one of them (retail sniff:
-- both taken together right after 24924, 24937 offered after both)
UPDATE `quest_template_addon` SET `PrevQuestID`=24924, `ExclusiveGroup`=-24925 WHERE `ID` IN (24925, 24929);
