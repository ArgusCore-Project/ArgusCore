-- Speedbarge Crewmember (40776), Speedbarge Crewmember (40777), Speedbarge Crewmember (40778), Speedbarge Crewmember (40779): no equipment was defined, so the spawns stood empty-handed.
-- Items from a retail sniff (12.1.7.71586); every item is in the 7.3.5 item data.
-- Several sets were seen; each spawn takes one of them at random.
DELETE FROM `creature_equip_template` WHERE `CreatureID` IN (40776, 40777, 40778, 40779);
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `AppearanceModID1`, `ItemVisual1`, `ItemID2`, `AppearanceModID2`, `ItemVisual2`, `ItemID3`, `AppearanceModID3`, `ItemVisual3`, `VerifiedBuild`) VALUES
(40776, 1, 5289, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(40776, 2, 1911, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(40777, 1, 1910, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(40777, 2, 5289, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(40777, 3, 1911, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(40778, 1, 1910, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(40779, 1, 1911, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(40779, 2, 1910, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(40779, 3, 2703, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(40779, 4, 5289, 0, 0, 0, 0, 0, 0, 0, 0, 0);

UPDATE `creature` SET `equipment_id` = -1 WHERE `id` IN (40776, 40777, 40778, 40779) AND `equipment_id` = 0;
