-- Quest 11466 "Jack Likes His Drink": ItemDrop2 named item 34117, which is
-- not in the 7.3.5 client (no Item or ItemSparse row). The quest only needs
-- Jack Adams' Debt (34116), which is its one item objective.
UPDATE `quest_template` SET `ItemDrop2` = 0, `ItemDropQuantity2` = 0 WHERE `ID` = 11466 AND `ItemDrop2` = 34117;
