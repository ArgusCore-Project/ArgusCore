-- It's a Town-In-A-Box (14245): the Lost Isles show the Town-In-A-Box terrain (map 661) from the moment the quest is complete
-- until Old Friends (25023) is rewarded, when the volcano eruption terrain takes over (retail sniff)
DELETE FROM `terrain_swap_defaults` WHERE `MapId`=648 AND `TerrainSwapMap`=661;
INSERT INTO `terrain_swap_defaults` (`MapId`, `TerrainSwapMap`, `Comment`) VALUES
(648, 661, 'Lost Isles - Town in a Box');

-- World map art: LostIslesPhase2 -> TheLostIsles_terrain2, the same Phase1/terrain1, Phase2/terrain2 pairing the client uses for Gilneas
DELETE FROM `terrain_worldmap` WHERE `TerrainSwapMap`=661;
INSERT INTO `terrain_worldmap` (`TerrainSwapMap`, `WorldMapArea`, `Comment`) VALUES
(661, 682, 'TheLostIsles_terrain2');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=25 AND `SourceEntry`=661;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`,
    `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(25, 0, 661, 0, 0, 47, 0, 14245, 66, 0, 0, 0, 0, '', 'Lost Isles terrain 661 (Town in a Box): It''s a Town-In-A-Box (14245) complete or rewarded'),
(25, 0, 661, 0, 0, 47, 0, 25023, 64, 0, 1, 0, 0, '', 'Lost Isles terrain 661 (Town in a Box): Old Friends (25023) not rewarded');
