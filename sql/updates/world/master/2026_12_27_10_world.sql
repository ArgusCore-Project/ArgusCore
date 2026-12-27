-- Passing Wisdom (29790): "Listen to Master Shang Xi" was never credited, he did not speak.
-- Retail sniff: on accepting the quest the player casts Summon Master Shang Xi (106623) and a personal Master Shang Xi
-- (56686, aura Master Shang Xi's Staff) appears on the spot of the quest giver. He speaks six voiced lines (sound kits
-- 27807-27812 = broadcast texts 55528-55533), walks to three points, has the player summon the Walking Stick (128850 ->
-- 109335, creature 57874), kneels, casts Master Shang Spirit Transform (128851), Planting Stave Credit (106625) on the
-- player and Trigger Walking Stick Blossom (109336, hits the Walking Stick) 82.5 s after appearing, and is gone 1.6 s later.
-- Reconstructed: the creature the Walking Stick appears next to (the quest giver; the sniffed spot 873.09 4462.26 241.33 is
-- 2.9 yards from him and no other creature stands there).
DELETE FROM `creature_template_addon` WHERE `entry`=56686;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(56686,0,0,0,0,0,0,1,0,0,0,0,0,0,'126160');

DELETE FROM `creature_text` WHERE `CreatureID`=56686;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(56686,0,0,'For 3,000 years, we have passed the knowledge of our people down. Elder to youth. Master to student.',12,0,100,1,0,27807,0,55528,0,'Master Shang Xi'),
(56686,1,0,'Every elder reaches the day where he must pass on and plant his stave with the staves of his ancestors. Today is the day when my staff joins these woods.',12,0,100,1,0,27808,0,55529,0,'Master Shang Xi'),
(56686,2,0,'$p, our people have lived the wholes of their lives on this great turtle, Shen-zin Su, but not in hundreds of years has anyone spoken to him.',12,0,100,1,0,27809,0,55530,0,'Master Shang Xi'),
(56686,3,0,'Now Shen-zin Su is ill, and we are all in danger. With the help of the elements, you will break the silence. You will speak to him.',12,0,100,1,0,27810,0,55531,0,'Master Shang Xi'),
(56686,4,0,'Aysa and Ji have retrieved the spirits and brought them here. You are to go with them, speak to the great Shen-zin Su, and do what must be done to save our people.',12,0,100,1,0,27811,0,55532,0,'Master Shang Xi'),
(56686,5,0,'You''ve come far, my young student. I see within you a great hero. I leave the fate of this land to you.',12,0,100,396,0,27812,0,55533,0,'Master Shang Xi');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (106623,109335,109336);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,106623,0,0,31,0,3,55672,0,0,0,0,'','Summon Master Shang Xi - appear at Master Shang Xi'),
(13,1,109335,0,0,31,0,3,55672,0,0,0,0,'','Summon Walking Stick - appear at Master Shang Xi'),
(13,1,109336,0,0,31,0,3,57874,0,0,0,0,'','Trigger Walking Stick Blossom - target Walking Stick');

UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry` IN (55672,56686);
DELETE FROM `smart_scripts` WHERE (`entryorguid` IN (55672,56686) AND `source_type`=0) OR (`entryorguid`=5668600 AND `source_type`=9);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(55672,0,0,0,19,0,100,0,29790,0,0,0,0,134,106623,2,0,7,0,0,0,0,0,0,0,'Master Shang Xi - On Quest ''Passing Wisdom'' Accepted - Invoker Cast ''Summon Master Shang Xi'''),
(56686,0,0,0,54,0,100,0,0,0,0,0,0,80,5668600,2,0,1,0,0,0,0,0,0,0,'Master Shang Xi - On Just Summoned - Run Script'),
(5668600,9,0,0,0,0,100,0,1200,1200,0,0,0,1,0,0,1,23,0,0,0,0,0,0,0,'Master Shang Xi - Script - Talk 0'),
(5668600,9,1,0,0,0,100,0,6500,6500,0,0,0,5,396,0,0,1,0,0,0,0,0,0,0,'Master Shang Xi - Script - Play Emote 396'),
(5668600,9,2,0,0,0,100,0,5650,5650,0,0,0,1,1,0,1,23,0,0,0,0,0,0,0,'Master Shang Xi - Script - Talk 1'),
(5668600,9,3,0,0,0,100,0,6070,6070,0,0,0,59,0,0,0,1,0,0,0,0,0,0,0,'Master Shang Xi - Script - Walk'),
(5668600,9,4,0,0,0,100,0,0,0,0,0,0,69,1,0,0,8,0,0,0,871.0573,4460.548,241.33667,0,'Master Shang Xi - Script - Move to Point 1'),
(5668600,9,5,0,0,0,100,0,2430,2430,0,0,0,66,0,0,0,8,0,0,0,0,0,0,0.699,'Master Shang Xi - Script - Set Orientation'),
(5668600,9,6,0,0,0,100,0,0,0,0,0,0,5,396,0,0,1,0,0,0,0,0,0,0,'Master Shang Xi - Script - Play Emote 396'),
(5668600,9,7,0,0,0,100,0,6460,6460,0,0,0,1,2,0,1,23,0,0,0,0,0,0,0,'Master Shang Xi - Script - Talk 2'),
(5668600,9,8,0,0,0,100,0,4030,4030,0,0,0,69,2,0,0,8,0,0,0,872.7934,4465.126,241.33447,0,'Master Shang Xi - Script - Move to Point 2'),
(5668600,9,9,0,0,0,100,0,9300,9300,0,0,0,66,0,0,0,8,0,0,0,0,0,0,4.8167,'Master Shang Xi - Script - Set Orientation'),
(5668600,9,10,0,0,0,100,0,0,0,0,0,0,11,56913,0,0,1,0,0,0,0,0,0,0,'Master Shang Xi - Script - Cast ''CSA Dummy Effect Self'''),
(5668600,9,11,0,0,0,100,0,0,0,0,0,0,1,3,0,1,23,0,0,0,0,0,0,0,'Master Shang Xi - Script - Talk 3'),
(5668600,9,12,0,0,0,100,0,3640,3640,0,0,0,11,128850,0,0,23,0,0,0,0,0,0,0,'Master Shang Xi - Script - Cast ''Forcecast Summon Walking Stick, Blossoming'' on Summoner'),
(5668600,9,13,0,0,0,100,0,3170,3170,0,0,0,5,25,0,0,1,0,0,0,0,0,0,0,'Master Shang Xi - Script - Play Emote 25'),
(5668600,9,14,0,0,0,100,0,2490,2490,0,0,0,5,25,0,0,1,0,0,0,0,0,0,0,'Master Shang Xi - Script - Play Emote 25'),
(5668600,9,15,0,0,0,100,0,5660,5660,0,0,0,69,3,0,0,8,0,0,0,874.205,4464.75,241.35117,0,'Master Shang Xi - Script - Move to Point 3'),
(5668600,9,16,0,0,0,100,0,1200,1200,0,0,0,66,0,0,0,8,0,0,0,0,0,0,4.2926,'Master Shang Xi - Script - Set Orientation'),
(5668600,9,17,0,0,0,100,0,0,0,0,0,0,1,4,0,1,23,0,0,0,0,0,0,0,'Master Shang Xi - Script - Talk 4'),
(5668600,9,18,0,0,0,100,0,7690,7690,0,0,0,5,1,0,0,1,0,0,0,0,0,0,0,'Master Shang Xi - Script - Play Emote 1'),
(5668600,9,19,0,0,0,100,0,7270,7270,0,0,0,1,5,0,1,23,0,0,0,0,0,0,0,'Master Shang Xi - Script - Talk 5'),
(5668600,9,20,0,0,0,100,0,6060,6060,0,0,0,90,8,0,0,1,0,0,0,0,0,0,0,'Master Shang Xi - Script - Kneel'),
(5668600,9,21,0,0,0,100,0,2030,2030,0,0,0,11,128851,0,0,1,0,0,0,0,0,0,0,'Master Shang Xi - Script - Cast ''Master Shang Spirit Transform'''),
(5668600,9,22,0,0,0,100,0,1610,1610,0,0,0,11,106625,0,0,23,0,0,0,0,0,0,0,'Master Shang Xi - Script - Cast ''Planting Stave Credit'' on Summoner'),
(5668600,9,23,0,0,0,100,0,0,0,0,0,0,11,109336,0,0,1,0,0,0,0,0,0,0,'Master Shang Xi - Script - Cast ''Trigger Walking Stick Blossom'''),
(5668600,9,24,0,0,0,100,0,1630,1630,0,0,0,41,0,0,0,1,0,0,0,0,0,0,0,'Master Shang Xi - Script - Despawn');
