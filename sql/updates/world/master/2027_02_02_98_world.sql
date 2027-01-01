-- Soulare of Andorhal (112958): no equipment was defined, so the spawn stood empty-handed.
-- Items from a retail sniff (12.1.7.71586); every item is in the 7.3.5 item data.
DELETE FROM `creature_equip_template` WHERE `CreatureID` IN (112958);
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `AppearanceModID1`, `ItemVisual1`, `ItemID2`, `AppearanceModID2`, `ItemVisual2`, `ItemID3`, `AppearanceModID3`, `ItemVisual3`, `VerifiedBuild`) VALUES
(112958, 1, 2520, 0, 0, 49933, 0, 0, 0, 0, 0, 0);

UPDATE `creature` SET `equipment_id` = 1 WHERE `id` IN (112958) AND `equipment_id` = 0;
