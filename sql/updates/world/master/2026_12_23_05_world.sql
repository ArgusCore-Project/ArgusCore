-- 447 (14125), KTC Headquarters, as on a retail sniff (12.1.7.71586)
-- The fires the player sets: Summon Overloaded Generator (70198), Summon Stove Leak (70241), Summon Smoldering Bed (70249)
-- and Smoldering Bed Precast Master (70251, the missile that puts the bed's Master aura on) aim at a nearby creature no data
-- names, so they failed and no fire showed. SpellMgr makes them DB destinations: where retail sends each one.
-- Their nearby-object conditions (2026_12_23_02) go: a DB destination takes none, and 70251 never had one.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (70198, 70241, 70249);
DELETE FROM `spell_target_position` WHERE `ID` IN (70198, 70241, 70249, 70251);
INSERT INTO `spell_target_position` (`ID`, `EffectIndex`, `OrderIndex`, `MapID`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `VerifiedBuild`) VALUES
(70198, 0, 0, 648, -8420.861, 1372.6111, 105.6721, 0, 0),
(70241, 0, 0, 648, -8402.417, 1371.3733, 104.98915, 0, 0),
(70249, 0, 0, 648, -8402.31, 1363.6007, 116.94765, 0, 0),
(70251, 0, 0, 648, -8402.31, 1363.6007, 116.94765, 0, 0);

-- The Gasbot Control Panel (201736) uses PlayerCondition 8942, which the 7.3.5 client data does not have, so the panel
-- counted as usable (and sparkled) for everyone. It is usable while 447 is in progress.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=34 AND `SourceEntry`=8942;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(34, 0, 8942, 0, 0, 47, 0, 14125, 8, 0, 0, 0, 0, '', 'Satisfy PlayerCondition 8942 (Gasbot Control Panel) while 447 is in progress');
