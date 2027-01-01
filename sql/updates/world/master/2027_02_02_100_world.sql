-- Grimtotem Invader (41431): no equipment was defined, so the spawns stood empty-handed.
-- Items from a retail sniff (12.1.7.71586); every item is in the 7.3.5 item data.
-- Several sets were seen; each spawn takes one of them at random.
DELETE FROM `creature_equip_template` WHERE `CreatureID` IN (41431);
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `AppearanceModID1`, `ItemVisual1`, `ItemID2`, `AppearanceModID2`, `ItemVisual2`, `ItemID3`, `AppearanceModID3`, `ItemVisual3`, `VerifiedBuild`) VALUES
(41431, 1, 14877, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(41431, 2, 18062, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(41431, 3, 10898, 0, 0, 12456, 0, 0, 0, 0, 0, 0),
(41431, 4, 17383, 0, 0, 0, 0, 0, 0, 0, 0, 0);

UPDATE `creature` SET `equipment_id` = -1 WHERE `id` IN (41431) AND `equipment_id` = 0;
