-- Morale Boost (25122) and Throw It On the Ground! (25123): offered once Kaja'Cola Gives You IDEAS! (25110) is turned in, and both
-- are done before Light at the End of the Tunnel (25125). They were in a positive exclusive group, which let a player take only
-- one of them (retail sniff: both taken together right after 25110, 25125 offered after both)
UPDATE `quest_template_addon` SET `PrevQuestID`=25110, `ExclusiveGroup`=-25122 WHERE `ID` IN (25122, 25123);
