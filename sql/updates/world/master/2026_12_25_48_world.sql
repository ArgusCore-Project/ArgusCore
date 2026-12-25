-- Lost Isles volcano eruption: the eruption terrain (map 659) shows from the moment Volcanoth! (24958) is complete (retail sniff)
DELETE FROM `terrain_swap_defaults` WHERE `MapId`=648 AND `TerrainSwapMap`=659;
INSERT INTO `terrain_swap_defaults` (`MapId`, `TerrainSwapMap`, `Comment`) VALUES
(648, 659, 'Lost Isles - Volcano Eruption');

-- World map art: LostIslesPhase1 -> TheLostIsles_terrain1, the same Phase1/terrain1 pairing the client uses for Gilneas
DELETE FROM `terrain_worldmap` WHERE `TerrainSwapMap`=659;
INSERT INTO `terrain_worldmap` (`TerrainSwapMap`, `WorldMapArea`, `Comment`) VALUES
(659, 681, 'TheLostIsles_terrain1');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=25 AND `SourceEntry`=659;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`,
    `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(25, 0, 659, 0, 0, 47, 0, 24958, 66, 0, 0, 0, 0, '', 'Lost Isles terrain 659 (Volcano Eruption): Volcanoth! (24958) complete or rewarded');
