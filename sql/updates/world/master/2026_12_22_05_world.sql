-- Demon hunter start (Vault of the Wardens, Stormwind): the retail conversations and scenes, from a retail sniff
-- (12.1.7.71586) of an Alliance demon hunter from Mardum to Dalaran. All conversation, line and scene ids exist in the
-- 7.3.5 client data.
-- - Sixteen conversations replace the talk the scripts gave by hand (creature_text). Most are started by the 7.3.5
--   spells retail uses (spell_gen_create_private_conversation), at the moment retail starts them; their speakers are
--   the creatures standing there (conversation_vault_of_the_wardens, conversation_stormwind_keep_demon_hunter).
--   Talking heads and the player as a speaker are in conversation_actors.
-- - Where retail starts a conversation by walking somewhere, a server-side area trigger at the player's sniffed place
--   does (our ids 1468105..1468109, spawns 1468004..1468008).
-- - Our conversation 14680001 is retail's 1183 (Mephistos 3) and goes.
-- - Scene 1456 (Throne Attack DH) was missing.
-- - Marius Felbane (100298), who speaks during Grand Theft Felbat, and Velen, Tyrande and Mekkatorque, who speak when
--   Demons Among Them is turned in, were not spawned: placed where the sniff has them.

DELETE FROM `conversation_template` WHERE `Id` = 14680001;
DELETE FROM `conversation_actors` WHERE `ConversationId` = 14680001;

DELETE FROM `conversation_line_template` WHERE `Id` IN (9378, 2801, 1399, 1398, 1397, 1396, 1404, 1402, 1349, 1348, 1376, 1375, 8103, 6497, 6494, 6493, 2803, 6856, 6855, 6854, 7927, 2047, 2046, 2804, 7219, 7218, 7217, 8610, 8609, 9376, 9377, 2845);
INSERT INTO `conversation_line_template` (`Id`, `StartTime`, `UiCameraID`, `ActorIdx`, `Flags`, `VerifiedBuild`) VALUES
(9378, 0, 0, 0, 0, 71586),
(2801, 0, 143, 0, 0, 71586),
(1399, 19953, 0, 1, 0, 71586),
(1398, 14063, 0, 2, 0, 71586),
(1397, 3641, 0, 1, 0, 71586),
(1396, 0, 0, 0, 0, 71586),
(1404, 4515, 0, 0, 0, 71586),
(1402, 0, 0, 0, 0, 71586),
(1349, 4924, 0, 1, 0, 71586),
(1348, 0, 0, 0, 0, 71586),
(1376, 7184, 0, 1, 0, 71586),
(1375, 0, 0, 0, 0, 71586),
(8103, 17550, 0, 3, 0, 71586),
(6497, 13300, 0, 2, 0, 71586),
(6494, 6600, 0, 1, 0, 71586),
(6493, 0, 0, 0, 0, 71586),
(2803, 0, 143, 0, 0, 71586),
(6856, 12150, 0, 3, 0, 71586),
(6855, 8350, 0, 2, 0, 71586),
(6854, 5800, 0, 1, 0, 71586),
(7927, 0, 0, 0, 0, 71586),
(2047, 8329, 0, 0, 0, 71586),
(2046, 0, 0, 0, 0, 71586),
(2804, 0, 143, 0, 0, 71586),
(7219, 14037, 0, 0, 0, 71586),
(7218, 8160, 0, 1, 0, 71586),
(7217, 0, 0, 0, 0, 71586),
(8610, 6094, 82, 0, 0, 71586),
(8609, 0, 82, 0, 0, 71586),
(9376, 0, 0, 0, 0, 71586),
(9377, 0, 0, 0, 0, 71586),
(2845, 0, 0, 0, 0, 71586);

DELETE FROM `conversation_template` WHERE `Id` IN (3827, 3256, 3053, 1197, 538, 536, 1184, 833, 1183, 4086, 4085, 4084, 3443, 527, 1181, 506);
INSERT INTO `conversation_template` (`Id`, `FirstLineId`, `LastLineEndTime`, `Flags`, `ScriptName`, `VerifiedBuild`) VALUES
(3827, 8609, 16440, 0, '', 71586),
(3256, 7927, 16500, 0, 'conversation_stormwind_keep_demon_hunter', 71586),
(3053, 6493, 21350, 0, 'conversation_stormwind_keep_demon_hunter', 71586),
(1197, 2845, 2100, 0, '', 71586),
(538, 1402, 7960, 0, 'conversation_vault_of_the_wardens', 71586),
(536, 1396, 25553, 0, 'conversation_vault_of_the_wardens', 71586),
(1184, 2804, 11989, 0, '', 71586),
(833, 2046, 13376, 0, 'conversation_vault_of_the_wardens', 71586),
(1183, 2803, 14344, 0, '', 71586),
(4086, 9378, 5690, 0, 'conversation_vault_of_the_wardens', 71586),
(4085, 9377, 4151, 0, 'conversation_vault_of_the_wardens', 71586),
(4084, 9376, 5383, 0, 'conversation_vault_of_the_wardens', 71586),
(3443, 7217, 21637, 0, 'conversation_vault_of_the_wardens', 71586),
(527, 1375, 11759, 0, 'conversation_vault_of_the_wardens', 71586),
(1181, 2801, 21744, 0, '', 71586),
(506, 1348, 15162, 0, 'conversation_vault_of_the_wardens', 71586);

-- The actors no creature standing there plays: Mephistos and Khadgar as talking heads, and the player
DELETE FROM `conversation_actors` WHERE `ConversationId` IN (1181, 1183, 1184, 3827, 1197, 3053, 3256);
INSERT INTO `conversation_actors` (`ConversationId`, `ConversationActorId`, `ConversationActorGuid`, `Idx`, `CreatureId`, `CreatureDisplayInfoId`, `NoActorObject`, `ActivePlayerObject`, `VerifiedBuild`) VALUES
(1181, 49309, 0, 0, 96783, 66806, 1, 0, 71586),
(1183, 49309, 0, 0, 96783, 66806, 1, 0, 71586),
(1184, 49309, 0, 0, 96783, 66806, 1, 0, 71586),
(3827, 55564, 0, 0, 113986, 65834, 1, 0, 71586),
(1197, 51327, 0, 0, 0, 0, 0, 1, 71586),
(3053, 50697, 0, 2, 0, 0, 0, 1, 71586),
(3256, 55182, 0, 0, 0, 0, 0, 1, 71586);

-- The spells that start them: the player's own
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'spell_gen_create_private_conversation';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(192605, 'spell_gen_create_private_conversation'),
(192663, 'spell_gen_create_private_conversation'),
(192756, 'spell_gen_create_private_conversation'),
(198359, 'spell_gen_create_private_conversation'),
(202116, 'spell_gen_create_private_conversation'),
(202118, 'spell_gen_create_private_conversation'),
(202119, 'spell_gen_create_private_conversation'),
(202620, 'spell_gen_create_private_conversation'),
(223563, 'spell_gen_create_private_conversation'),
(223706, 'spell_gen_create_private_conversation');
DELETE FROM `spell_script_names` WHERE `spell_id` = 226933 AND `ScriptName` = 'spell_between_us_and_freedom_khadgar_delay';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(226933, 'spell_between_us_and_freedom_khadgar_delay');

-- All The Way Up: Bastillax speaks once it is done. A New Direction's argument is now conversation 536, at the pool.
-- Demons Among Them and A Weapon of the Alliance: the court and Khadgar speak.
DELETE FROM `quest_template_addon` WHERE `ID` IN (39686, 44463, 44473) AND `ScriptName` = '';
UPDATE `quest_template_addon` SET `ScriptName` = '' WHERE `ID` = 40373 AND `ScriptName` = 'quest_a_new_direction';
INSERT IGNORE INTO `quest_template_addon` (`ID`) VALUES (39686), (44463), (44473);
UPDATE `quest_template_addon` SET `ScriptName` = 'quest_all_the_way_up' WHERE `ID` = 39686;
UPDATE `quest_template_addon` SET `ScriptName` = 'quest_demons_among_them' WHERE `ID` = 44463;
UPDATE `quest_template_addon` SET `ScriptName` = 'quest_a_weapon_of_the_alliance' WHERE `ID` = 44473;

-- Jace Darkweaver's word by the felbat is conversation 4086
UPDATE `smart_scripts` SET `action_type` = 143, `action_param1` = 4086,
    `comment` = 'Jace Darkweaver - On player in sight (Grand Theft Felbat) - Conversation 4086'
WHERE `entryorguid` = 97070 AND `source_type` = 0 AND `id` = 0 AND `action_type` = 1;

-- Server-side area triggers where retail starts a conversation by walking (our ids)
DELETE FROM `areatrigger_template` WHERE `Id` BETWEEN 1468105 AND 1468109 AND `IsCustom` = 1;
INSERT INTO `areatrigger_template` (`Id`, `IsCustom`, `Flags`, `ActionSetId`, `ActionSetFlags`, `VerifiedBuild`) VALUES
(1468105, 1, 1, 0, 0, 0),
(1468106, 1, 1, 0, 0, 0),
(1468107, 1, 1, 0, 0, 0),
(1468108, 1, 1, 0, 0, 0),
(1468109, 1, 1, 0, 0, 0);
DELETE FROM `areatrigger_create_properties` WHERE `Id` BETWEEN 1468105 AND 1468109 AND `IsCustom` = 1;
INSERT INTO `areatrigger_create_properties` (`Id`, `IsCustom`, `AreaTriggerId`, `IsAreatriggerCustom`, `Flags`, `MoveCurveId`, `ScaleCurveId`, `MorphCurveId`, `FacingCurveId`, `AnimId`, `AnimKitId`, `DecalPropertiesId`, `SpellForVisuals`, `TimeToTargetScale`, `Speed`, `Shape`, `ShapeData0`, `ShapeData1`, `ShapeData2`, `ShapeData3`, `ShapeData4`, `ShapeData5`, `ScriptName`, `VerifiedBuild`) VALUES
(1468105, 1, 1468105, 1, 0, 0, 0, 0, 0, -1, 0, 0, NULL, 0, 1, 0, 10, 10, 0, 0, 0, 0, 'at_vault_of_the_wardens_mephistos_1', 0),
(1468106, 1, 1468106, 1, 0, 0, 0, 0, 0, -1, 0, 0, NULL, 0, 1, 0, 10, 10, 0, 0, 0, 0, 'at_vault_of_the_wardens_illidans_chamber', 0),
(1468107, 1, 1468107, 1, 0, 0, 0, 0, 0, -1, 0, 0, NULL, 0, 1, 0, 10, 10, 0, 0, 0, 0, 'at_vault_of_the_wardens_pool_of_judgment_argument', 0),
(1468108, 1, 1468108, 1, 0, 0, 0, 0, 0, -1, 0, 0, NULL, 0, 1, 0, 10, 10, 0, 0, 0, 0, 'at_grand_theft_felbat_illidari_word', 0),
(1468109, 1, 1468109, 1, 0, 0, 0, 0, 0, -1, 0, 0, NULL, 0, 1, 0, 8, 8, 0, 0, 0, 0, 'at_grand_theft_felbat_illidari_word', 0);
DELETE FROM `areatrigger` WHERE `SpawnId` BETWEEN 1468004 AND 1468008;
INSERT INTO `areatrigger` (`SpawnId`, `AreaTriggerCreatePropertiesId`, `IsCustom`, `MapId`, `SpawnDifficulties`, `PosX`, `PosY`, `PosZ`, `Orientation`, `PhaseUseFlags`, `PhaseId`, `PhaseGroup`, `ScriptName`, `Comment`, `VerifiedBuild`) VALUES
(1468004, 1468105, 1, 1468, '0', 4326.10, -409.30, -279.60, 0, 0, 0, 0, '', 'Vault of the Wardens - on the way to Illidan''s chamber (conversation 1181, Mephistos 1)', 0),
(1468005, 1468106, 1, 1468, '0', 4252.10, -300.00, -278.90, 0, 0, 0, 0, '', 'Vault of the Wardens - Illidan''s chamber (conversation 527)', 0),
(1468006, 1468107, 1, 1468, '0', 4285.80, -451.90, 259.50, 0, 0, 0, 0, '', 'Vault of the Wardens - Pool of Judgment, by Kor''vas (conversation 536, Argument)', 0),
(1468007, 1468108, 1, 1468, '0', 4332.80, -276.40, -281.90, 0, 0, 0, 0, '', 'Vault of the Wardens - by Lyana Darksorrow (Quest: "Grand Theft Felbat", conversation 4084)', 0),
(1468008, 1468109, 1, 1468, '0', 4375.90, -227.70, -261.90, 0, 0, 0, 0, '', 'Vault of the Wardens - by Marius Felbane (Quest: "Grand Theft Felbat", conversation 4085)', 0);

-- Scene 1456 (7.0 Stormwind: zto - Throne Attack DH), from Demon Attack Client Scene (226847)
DELETE FROM `scene_template` WHERE `SceneId` = 1456;
INSERT INTO `scene_template` (`SceneId`, `Flags`, `ScriptPackageID`, `ScriptName`) VALUES
(1456, 16, 1735, '');

-- Marius Felbane, Velen, Tyrande and Mekkatorque
DELETE FROM `creature` WHERE `guid` IN (44001311, 15191007, 15191008, 15191009);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(44001311,100298,1468,7814,7871,'0',0,'0',0,-1,0,0,4378.306,-231.857,-261.352,1.4887,7200,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71586),
(15191007,100981,0,1519,6292,'0',0,'0',0,-1,0,0,-8360.504,234.095,157.073,2.7902,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71586),
(15191008,100980,0,1519,6292,'0',0,'0',0,-1,0,0,-8369.161,233.302,156.206,2.6466,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71586),
(15191009,100978,0,1519,6292,'0',0,'0',0,-1,0,0,-8371.603,238.227,155.395,2.8676,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71586);
DELETE FROM `creature_addon` WHERE `guid` IN (44001311, 15191007, 15191008, 15191009);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(44001311,0,0,0,0,0,0,1,0,0,0,0,0,0,'222589 42459'),
(15191007,0,0,0,0,0,0,1,0,425,0,0,0,0,''),
(15191008,0,0,0,0,0,0,1,0,376,0,0,0,0,''),
(15191009,0,0,0,0,0,0,1,0,333,0,0,0,0,'');

-- Who sees the court: Velen, Tyrande and Mekkatorque from Demons Among Them done until A Weapon of the Alliance is
-- turned in; Malfurion and Tyrande also from Second Sight turned in until Demons Among Them is (besides The Fallen Lion)
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 32 AND `SourceGroup` = 3 AND `SourceEntry` IN (100978, 100980, 100981);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 32 AND `SourceGroup` = 3 AND `SourceEntry` IN (100457, 100458) AND `ElseGroup` = 1;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(32, 3, 100978, 0, 0, 47, 0, 44463, 66, 0, '', 0, 0, 0, '', 'Gelbin Mekkatorque (court): from Demons Among Them done'),
(32, 3, 100978, 0, 0, 47, 0, 44473, 64, 0, '', 1, 0, 0, '', 'Gelbin Mekkatorque (court): until A Weapon of the Alliance is turned in'),
(32, 3, 100980, 0, 0, 47, 0, 44463, 66, 0, '', 0, 0, 0, '', 'Tyrande Whisperwind (court): from Demons Among Them done'),
(32, 3, 100980, 0, 0, 47, 0, 44473, 64, 0, '', 1, 0, 0, '', 'Tyrande Whisperwind (court): until A Weapon of the Alliance is turned in'),
(32, 3, 100981, 0, 0, 47, 0, 44463, 66, 0, '', 0, 0, 0, '', 'Prophet Velen (court): from Demons Among Them done'),
(32, 3, 100981, 0, 0, 47, 0, 44473, 64, 0, '', 1, 0, 0, '', 'Prophet Velen (court): until A Weapon of the Alliance is turned in'),
(32, 3, 100457, 0, 1, 47, 0, 44471, 64, 0, '', 0, 0, 0, '', 'Malfurion (court): from Second Sight''s turn-in'),
(32, 3, 100457, 0, 1, 47, 0, 44463, 64, 0, '', 1, 0, 0, '', 'Malfurion (court): until Demons Among Them is turned in'),
(32, 3, 100458, 0, 1, 47, 0, 44471, 64, 0, '', 0, 0, 0, '', 'Tyrande (court): from Second Sight''s turn-in'),
(32, 3, 100458, 0, 1, 47, 0, 44463, 64, 0, '', 1, 0, 0, '', 'Tyrande (court): until Demons Among Them is turned in');
