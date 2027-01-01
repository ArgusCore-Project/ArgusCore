-- Terndak (44287): no equipment was defined, so the spawn stood empty-handed.
-- Items from a retail sniff (12.1.7.71586); every item is in the 7.3.5 item data.
DELETE FROM `creature_equip_template` WHERE `CreatureID` IN (44287);
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `AppearanceModID1`, `ItemVisual1`, `ItemID2`, `AppearanceModID2`, `ItemVisual2`, `ItemID3`, `AppearanceModID3`, `ItemVisual3`, `VerifiedBuild`) VALUES
(44287, 1, 2703, 0, 0, 0, 0, 0, 0, 0, 0, 0);

UPDATE `creature` SET `equipment_id` = 1 WHERE `id` IN (44287) AND `equipment_id` = 0;
