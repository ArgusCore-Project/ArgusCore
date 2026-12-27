-- Risking It All (30767): nothing happened after accepting the quest.
-- Retail sniff: Aysa Cloudsinger (56416) casts Forcecast Summon Aysa, Cinematic Intro (117499) on the player; a personal
-- Aysa (60729) appears on her spot, runs onto the ship and 13 s later has the player summon Ji Firepaw (117600 -> 117597,
-- creature 60741, sniffed at 230.31 4006.68 87.28). They argue in eight voiced lines; 61 s after appearing Ji casts
-- Forcecast Cinematic Blackout (117610) on the player: Blackout into Ship Cinematic (106037) summons the Ship Cinematic
-- Controller (57803), movie 117 starts 2 s later, and when it ends the player casts Cinematic End Credit/Teleport
-- (117615: credit 60727, teleport to 250.757 3932.67 66.408).
-- Reconstructed: Ji appears at Aysa (no creature stands on the sniffed spot to aim Summon Ji at) and walks to his sniffed
-- place at once; the despawn of the controller.
DELETE FROM `spell_target_position` WHERE `ID`=117615;
INSERT INTO `spell_target_position` (`ID`,`EffectIndex`,`OrderIndex`,`MapID`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`VerifiedBuild`) VALUES
(117615,1,0,860,250.757,3932.67,66.408,0.9166365,71586);

DELETE FROM `creature_template_addon` WHERE `entry` IN (60729,60741);
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(60729,0,0,0,0,0,0,1,0,0,0,0,0,0,'117496'),
(60741,0,0,0,0,0,0,1,0,0,0,0,0,0,'117598');

DELETE FROM `creature_text` WHERE `CreatureID` IN (60729,60741);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(60729,0,0,'Ji may kill Shen-zin Su if we let him go through with this! Come with me, $p, quickly!',12,0,100,5,0,27412,0,55140,0,'Aysa Cloudsinger'),
(60729,1,0,'Ji, stop! This is reckless and stupid.',12,0,100,5,0,27413,0,60188,0,'Aysa Cloudsinger'),
(60729,2,0,'If you stop this, then maybe we can come up with one.',12,0,100,274,0,27414,0,60190,0,'Aysa Cloudsinger'),
(60729,3,0,'Doing THIS risks everything!',12,0,100,5,0,27415,0,60192,0,'Aysa Cloudsinger'),
(60729,4,0,'Ji... if this is what you must do, I will not stop you, but we could lose everything. I hope you''re right.',12,0,100,1,0,27416,0,60194,0,'Aysa Cloudsinger'),
(60741,0,0,'Aysa, this is our only option. We blow the ship free, then we heal his wound. We have no other solution.',12,0,100,1,0,27329,0,60189,0,'Ji Firepaw'),
(60741,1,0,'So we just wait until we think of something? Shen-zin Su is dying! Doing nothing risks everything!',12,0,100,6,0,27330,0,60191,0,'Ji Firepaw'),
(60741,2,0,'I''d rather die knowing that at least we tried.',12,0,100,1,0,27331,0,60193,0,'Ji Firepaw');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (117497,117597);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,117497,0,0,31,0,3,56416,0,0,0,0,'','Summon Aysa - appear at Aysa Cloudsinger'),
(13,1,117597,0,0,31,0,3,60729,0,0,0,0,'','Summon Ji - appear at Aysa Cloudsinger');

UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry` IN (60729,60741,57803);
DELETE FROM `smart_scripts` WHERE (`entryorguid` IN (60729,60741,57803) AND `source_type`=0) OR (`entryorguid` IN (6072900,6074100,5780300) AND `source_type`=9);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(60729,0,0,0,54,0,100,0,0,0,0,0,0,80,6072900,2,0,1,0,0,0,0,0,0,0,'Aysa Cloudsinger - On Just Summoned - Run Script'),
(60741,0,0,0,54,0,100,0,0,0,0,0,0,80,6074100,2,0,1,0,0,0,0,0,0,0,'Ji Firepaw - On Just Summoned - Run Script'),
(57803,0,0,0,54,0,100,0,0,0,0,0,0,80,5780300,2,0,1,0,0,0,0,0,0,0,'Ship Cinematic Controller - On Just Summoned - Run Script'),
(6072900,9,0,0,0,0,100,0,1248,1248,0,0,0,1,0,0,1,23,0,0,0,0,0,0,0,'Aysa Cloudsinger - Script - Talk 0'),
(6072900,9,1,0,0,0,100,0,3227,3227,0,0,0,69,1,0,0,8,0,0,0,240.0191,3997.514,76.78603,0,'Aysa Cloudsinger - Script - Run to the ship'),
(6072900,9,2,0,0,0,100,0,8654,8654,0,0,0,11,117600,0,0,23,0,0,0,0,0,0,0,'Aysa Cloudsinger - Script - Cast ''Forcecast Summon Ji, Cinematic Intro'' on Summoner'),
(6072900,9,3,0,0,0,100,0,0,0,0,0,0,69,2,0,0,8,0,0,0,235.04167,4007.5374,87.66889,0,'Aysa Cloudsinger - Script - Run up to Ji'),
(6072900,9,4,0,0,0,100,0,8141,8141,0,0,0,1,1,0,0,1,0,0,0,0,0,0,0,'Aysa Cloudsinger - Script - Talk 1'),
(6072900,9,5,0,0,0,100,0,13946,13946,0,0,0,1,2,0,0,1,0,0,0,0,0,0,0,'Aysa Cloudsinger - Script - Talk 2'),
(6072900,9,6,0,0,0,100,0,13748,13748,0,0,0,1,3,0,0,1,0,0,0,0,0,0,0,'Aysa Cloudsinger - Script - Talk 3'),
(6072900,9,7,0,0,0,100,0,10521,10521,0,0,0,1,4,0,0,1,0,0,0,0,0,0,0,'Aysa Cloudsinger - Script - Talk 4'),
(6072900,9,8,0,0,0,100,0,5662,5662,0,0,0,5,274,0,0,1,0,0,0,0,0,0,0,'Aysa Cloudsinger - Script - Play Emote 274'),
(6072900,9,9,0,0,0,100,0,5661,5661,0,0,0,69,3,0,0,8,0,0,0,232.00174,3974.8645,87.766014,0,'Aysa Cloudsinger - Script - Run along the deck'),
(6072900,9,10,0,0,0,100,0,4447,4447,0,0,0,69,4,0,1,8,0,0,0,239.453,3942.2,62.5987,0,'Aysa Cloudsinger - Script - Leave the ship'),
(6072900,9,11,0,0,0,100,0,2803,2803,0,0,0,41,0,0,0,1,0,0,0,0,0,0,0,'Aysa Cloudsinger - Script - Despawn'),
(6074100,9,0,0,0,0,100,0,0,0,0,0,0,69,1,0,0,8,0,0,0,230.314,4006.68,87.36363,0,'Ji Firepaw - Script - Move to his place'),
(6074100,9,1,0,0,0,100,0,8141,8141,0,0,0,66,0,0,0,8,0,0,0,0,0,0,0.157,'Ji Firepaw - Script - Set Orientation'),
(6074100,9,2,0,0,0,100,0,4652,4652,0,0,0,1,0,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - Script - Talk 0'),
(6074100,9,3,0,0,0,100,0,13339,13339,0,0,0,1,1,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - Script - Talk 1'),
(6074100,9,4,0,0,0,100,0,13732,13732,0,0,0,1,2,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - Script - Talk 2'),
(6074100,9,5,0,0,0,100,0,13297,13297,0,0,0,69,2,0,0,8,0,0,0,228.819,4006.37,87.142876,0,'Ji Firepaw - Script - Step back'),
(6074100,9,6,0,0,0,100,0,2496,2496,0,0,0,5,432,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - Script - Play Emote 432'),
(6074100,9,7,0,0,0,100,0,1617,1617,0,0,0,69,3,0,0,8,0,0,0,230.40451,3975.6138,87.7406,0,'Ji Firepaw - Script - Run along the deck'),
(6074100,9,8,0,0,0,100,0,4038,4038,0,0,0,11,117610,0,0,23,0,0,0,0,0,0,0,'Ji Firepaw - Script - Cast ''Forcecast Cinematic Blackout'' on Summoner'),
(6074100,9,9,0,0,0,100,0,0,0,0,0,0,69,4,0,1,8,0,0,0,231.49,3946.6,61.091,0,'Ji Firepaw - Script - Leave the ship'),
(6074100,9,10,0,0,0,100,0,2834,2834,0,0,0,41,0,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - Script - Despawn'),
(5780300,9,0,0,0,0,100,0,2037,2037,0,0,0,68,117,0,0,23,0,0,0,0,0,0,0,'Ship Cinematic Controller - Script - Play Movie 117 for Summoner'),
(5780300,9,1,0,0,0,100,0,5000,5000,0,0,0,41,0,0,0,1,0,0,0,0,0,0,0,'Ship Cinematic Controller - Script - Despawn');
