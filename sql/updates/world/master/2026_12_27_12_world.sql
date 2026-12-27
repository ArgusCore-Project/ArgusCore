-- Bidden to Greatness (29792): neither gate objective was ever credited.
-- Retail sniff: entering area trigger 7710 at the Mandori Village Gate makes the player cast Summon Aysa (115332),
-- Summon Ji (115335) and Summon Jojo (115337); the three (59986, 59988, 59989) appear on the spots of their standing
-- copies. Aysa credits the first gate one second later (115442), all three run to the Pei-Wu Forest Gate, Aysa and Ji
-- fail to open it, Jojo breaks it 50 s after appearing (115443), and they run on into the forest, speak once more and
-- leave. Eight voiced lines; texts and sounds are the broadcast texts named in the sniffed sound packets.
-- Not part of this fix: the personal gate objects (Summon Mandori Door 115426, Summon Mandori Gate NPCs 115343).
DELETE FROM `areatrigger_scripts` WHERE `entry`=7710;
INSERT INTO `areatrigger_scripts` (`entry`,`ScriptName`) VALUES
(7710,'SmartTrigger');

DELETE FROM `creature_template_addon` WHERE `entry` IN (59986,59988,59989);
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(59986,0,0,0,0,0,0,1,0,0,0,0,0,0,'115352'),
(59988,0,0,0,0,0,0,1,0,0,0,0,0,0,'115353'),
(59989,0,0,0,0,0,0,1,0,0,0,0,0,0,'115354 115672');

DELETE FROM `creature_text` WHERE `CreatureID` IN (59986,59988);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(59986,0,0,'$n''s here. Let''s go.',12,0,100,432,0,27420,0,59481,0,'Aysa Cloudsinger'),
(59986,1,0,'Wha...',12,0,100,432,0,27421,0,59495,0,'Aysa Cloudsinger'),
(59986,2,0,'The gate is jammed.',12,0,100,274,0,27422,0,59511,0,'Aysa Cloudsinger'),
(59986,3,0,'The Alliance? If the crashed ship is theirs, we need to contact them. Jojo, would you come with me?',12,0,100,6,0,27419,0,59583,0,'Aysa Cloudsinger'),
(59988,0,0,'Let me try.',12,0,100,5,0,27339,0,59513,0,'Ji Firepaw'),
(59988,1,0,'Did they prop this door up against a boulder?  It won''t budge!',12,0,100,5,0,27340,0,59515,0,'Ji Firepaw'),
(59988,2,0,'Well done, Jojo!',12,0,100,0,0,27341,0,59521,0,'Ji Firepaw'),
(59988,3,0,'We need to dislodge that ship, Korga.  If we help your crewmates, can you help us?',12,0,100,1,0,27333,0,59584,0,'Ji Firepaw');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (115332,115335,115337);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=7710 AND `SourceId`=2;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,115332,0,0,31,0,3,59962,0,0,0,0,'','Summon Aysa - appear at Aysa Cloudsinger'),
(13,1,115335,0,0,31,0,3,59960,0,0,0,0,'','Summon Ji - appear at Ji Firepaw'),
(13,1,115337,0,0,31,0,3,59963,0,0,0,0,'','Summon Jojo - appear at Jojo Ironbrow'),
(22,1,7710,2,0,47,0,29792,8,0,0,0,0,'','Areatrigger 7710 triggers only while Quest 29792 is in progress'),
(22,1,7710,2,0,48,0,263982,0,0,0,0,0,'','Areatrigger 7710 triggers only while the first gate is not yet credited');

UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry` IN (59986,59988,59989);
DELETE FROM `smart_scripts` WHERE (`entryorguid` IN (59986,59988,59989) AND `source_type`=0) OR (`entryorguid` IN (5998600,5998800,5998900) AND `source_type`=9) OR (`entryorguid`=7710 AND `source_type`=2);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7710,2,0,1,46,0,100,0,0,0,0,0,0,85,115332,2,0,7,0,0,0,0,0,0,0,'Areatrigger (Mandori Village Gate) - On Trigger - Invoker Cast ''Summon Aysa'''),
(7710,2,1,2,61,0,100,0,0,0,0,0,0,85,115335,2,0,7,0,0,0,0,0,0,0,'Areatrigger (Mandori Village Gate) - Linked - Invoker Cast ''Summon Ji'''),
(7710,2,2,0,61,0,100,0,0,0,0,0,0,85,115337,2,0,7,0,0,0,0,0,0,0,'Areatrigger (Mandori Village Gate) - Linked - Invoker Cast ''Summon Jojo'''),
(59986,0,0,0,54,0,100,0,0,0,0,0,0,80,5998600,2,0,1,0,0,0,0,0,0,0,'Aysa Cloudsinger - On Just Summoned - Run Script'),
(59988,0,0,0,54,0,100,0,0,0,0,0,0,80,5998800,2,0,1,0,0,0,0,0,0,0,'Ji Firepaw - On Just Summoned - Run Script'),
(59989,0,0,0,54,0,100,0,0,0,0,0,0,80,5998900,2,0,1,0,0,0,0,0,0,0,'Jojo Ironbrow - On Just Summoned - Run Script'),
(5998600,9,0,0,0,0,100,0,1009,1009,0,0,0,11,115442,0,0,23,0,0,0,0,0,0,0,'Aysa Cloudsinger - Script - Cast ''Mandori Gate Entrance Credit'' on Summoner'),
(5998600,9,1,0,0,0,100,0,0,0,0,0,0,1,0,0,1,23,0,0,0,0,0,0,0,'Aysa Cloudsinger - Script - Talk 0'),
(5998600,9,2,0,0,0,100,0,1090,1090,0,0,0,11,84034,0,0,23,0,0,0,0,0,0,0,'Aysa Cloudsinger - Script - Cast ''Update Zone Auras and Phase Shift (Demon Creator)'' on Summoner'),
(5998600,9,3,0,0,0,100,0,2427,2427,0,0,0,11,56913,0,0,1,0,0,0,0,0,0,0,'Aysa Cloudsinger - Script - Cast ''CSA Dummy Effect Self'''),
(5998600,9,4,0,0,0,100,0,0,0,0,0,0,69,1,0,0,8,0,0,0,571.2014,3584.5955,94.84368,0,'Aysa Cloudsinger - Script - Run to the Pei-Wu Forest Gate'),
(5998600,9,5,0,0,0,100,0,22272,22272,0,0,0,66,0,0,0,8,0,0,0,0,0,0,3.3124,'Aysa Cloudsinger - Script - Set Orientation'),
(5998600,9,6,0,0,0,100,0,1556,1556,0,0,0,69,2,0,0,8,0,0,0,568.724,3584.41,94.75392,0,'Aysa Cloudsinger - Script - Step to the gate'),
(5998600,9,7,0,0,0,100,0,1268,1268,0,0,0,5,432,0,0,1,0,0,0,0,0,0,0,'Aysa Cloudsinger - Script - Play Emote 432'),
(5998600,9,8,0,0,0,100,0,2020,2020,0,0,0,1,1,0,0,1,0,0,0,0,0,0,0,'Aysa Cloudsinger - Script - Talk 1'),
(5998600,9,9,0,0,0,100,0,2426,2426,0,0,0,1,2,0,0,1,0,0,0,0,0,0,0,'Aysa Cloudsinger - Script - Talk 2'),
(5998600,9,10,0,0,0,100,0,14967,14967,0,0,0,69,3,0,0,8,0,0,0,571.8,3586.57,94.73116,0,'Aysa Cloudsinger - Script - Step aside'),
(5998600,9,11,0,0,0,100,0,5288,5288,0,0,0,69,4,0,0,8,0,0,0,422.30035,3633.7083,92.85156,0,'Aysa Cloudsinger - Script - Run into the Pei-Wu Forest'),
(5998600,9,12,0,0,0,100,0,21021,21021,0,0,0,66,0,0,0,8,0,0,0,0,0,0,1.7079,'Aysa Cloudsinger - Script - Set Orientation'),
(5998600,9,13,0,0,0,100,0,28326,28326,0,0,0,1,3,0,0,1,0,0,0,0,0,0,0,'Aysa Cloudsinger - Script - Talk 3'),
(5998600,9,14,0,0,0,100,0,34333,34333,0,0,0,41,0,0,0,1,0,0,0,0,0,0,0,'Aysa Cloudsinger - Script - Despawn'),
(5998800,9,0,0,0,0,100,0,4526,4526,0,0,0,69,1,0,0,8,0,0,0,573.84,3577.94,95.04117,0,'Ji Firepaw - Script - Run to the Pei-Wu Forest Gate'),
(5998800,9,1,0,0,0,100,0,21872,21872,0,0,0,66,0,0,0,8,0,0,0,0,0,0,2.5569,'Ji Firepaw - Script - Set Orientation'),
(5998800,9,2,0,0,0,100,0,9282,9282,0,0,0,1,0,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - Script - Talk 0'),
(5998800,9,3,0,0,0,100,0,0,0,0,0,0,69,2,0,0,8,0,0,0,569.153,3582.24,94.87909,0,'Ji Firepaw - Script - Step to the gate'),
(5998800,9,4,0,0,0,100,0,2848,2848,0,0,0,66,0,0,0,8,0,0,0,0,0,0,3.0543,'Ji Firepaw - Script - Set Orientation'),
(5998800,9,5,0,0,0,100,0,2016,2016,0,0,0,1,1,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - Script - Talk 1'),
(5998800,9,6,0,0,0,100,0,0,0,0,0,0,5,23,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - Script - Play Emote 23'),
(5998800,9,7,0,0,0,100,0,8491,8491,0,0,0,69,3,0,0,8,0,0,0,571.661,3578.93,94.94131,0,'Ji Firepaw - Script - Step aside'),
(5998800,9,8,0,0,0,100,0,5288,5288,0,0,0,1,2,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - Script - Talk 2'),
(5998800,9,9,0,0,0,100,0,0,0,0,0,0,69,4,0,0,8,0,0,0,424.85764,3635.5625,92.67888,0,'Ji Firepaw - Script - Run into the Pei-Wu Forest'),
(5998800,9,10,0,0,0,100,0,23039,23039,0,0,0,66,0,0,0,8,0,0,0,0,0,0,2.4973,'Ji Firepaw - Script - Set Orientation'),
(5998800,9,11,0,0,0,100,0,35992,35992,0,0,0,1,3,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - Script - Talk 3'),
(5998800,9,12,0,0,0,100,0,13980,13980,0,0,0,41,0,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - Script - Despawn'),
(5998900,9,0,0,0,0,100,0,4526,4526,0,0,0,69,1,0,0,8,0,0,0,579.0733,3581.7783,95.02998,0,'Jojo Ironbrow - Script - Run to the Pei-Wu Forest Gate'),
(5998900,9,1,0,0,0,100,0,22047,22047,0,0,0,66,0,0,0,8,0,0,0,0,0,0,3.0113,'Jojo Ironbrow - Script - Set Orientation'),
(5998900,9,2,0,0,0,100,0,22060,22060,0,0,0,5,15,0,0,1,0,0,0,0,0,0,0,'Jojo Ironbrow - Script - Play Emote 15'),
(5998900,9,3,0,0,0,100,0,0,0,0,0,0,4,32037,0,0,1,0,0,0,0,0,0,0,'Jojo Ironbrow - Script - Play Sound 32037'),
(5998900,9,4,0,0,0,100,0,1615,1615,0,0,0,69,2,0,0,8,0,0,0,569.9028,3582.0635,94.915085,0,'Jojo Ironbrow - Script - Charge the gate'),
(5998900,9,5,0,0,0,100,0,0,0,0,0,0,11,115443,0,0,23,0,0,0,0,0,0,0,'Jojo Ironbrow - Script - Cast ''Pei-Wu Gate Entrance Credit'' on Summoner'),
(5998900,9,6,0,0,0,100,0,0,0,0,0,0,11,84034,0,0,23,0,0,0,0,0,0,0,'Jojo Ironbrow - Script - Cast ''Update Zone Auras and Phase Shift (Demon Creator)'' on Summoner'),
(5998900,9,7,0,0,0,100,0,4075,4075,0,0,0,11,56913,0,0,1,0,0,0,0,0,0,0,'Jojo Ironbrow - Script - Cast ''CSA Dummy Effect Self'''),
(5998900,9,8,0,0,0,100,0,0,0,0,0,0,69,3,0,0,8,0,0,0,418.0625,3630.8862,92.94003,0,'Jojo Ironbrow - Script - Run into the Pei-Wu Forest'),
(5998900,9,9,0,0,0,100,0,21021,21021,0,0,0,66,0,0,0,8,0,0,0,0,0,0,1.0913,'Jojo Ironbrow - Script - Set Orientation'),
(5998900,9,10,0,0,0,100,0,64293,64293,0,0,0,41,0,0,0,1,0,0,0,0,0,0,0,'Jojo Ironbrow - Script - Despawn');
