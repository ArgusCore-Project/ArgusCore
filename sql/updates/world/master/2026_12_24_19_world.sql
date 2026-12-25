-- The orc survivors' camp in the Vicious Vale, as retail has it: five Orc Survivors in each stage, each at its own task
-- (emote or kneeling), and SI:7 Infiltrators sparring with them, one in phase 170 and two in phase 171.
DELETE FROM `creature` WHERE `guid` IN (389620,389621,389624,389633,389636,389768,389628,389632,390221,390336,390338,390333,390334,390337,390340,390342,44000330);
DELETE FROM `creature_addon` WHERE `guid` IN (389620,389621,389624,389633,389636,389768,389628,389632,390221,390336,390338,390333,390334,390337,390340,390342,44000330);
DELETE FROM `creature` WHERE `guid` BETWEEN 44001694 AND 44001705;
DELETE FROM `creature_addon` WHERE `guid` BETWEEN 44001694 AND 44001705;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`VerifiedBuild`) VALUES
(44001694,35882,648,4720,0,'0',0,170,0,-1,0,0,528.1180,2701.6667,105.8956,3.6652,120,0,0,100,0,0),
(44001695,35882,648,4720,0,'0',0,170,0,-1,0,0,532.8750,2697.7466,105.8956,2.4426,120,0,0,100,0,0),
(44001696,35882,648,4720,0,'0',0,170,0,-1,0,0,546.9062,2702.2205,105.8956,4.6949,120,0,0,100,0,0),
(44001697,35882,648,4720,0,'0',0,170,0,-1,0,0,582.5938,2722.5625,104.7009,1.8326,120,0,0,100,0,0),
(44001698,35882,648,4720,0,'0',0,170,0,-1,0,0,549.9393,2687.5911,105.9901,5.4105,120,0,0,100,0,0),
(44001699,35891,648,4720,0,'0',0,170,0,-1,0,0,552.7380,2685.2495,106.3491,2.4449,120,0,0,100,0,0),
(44001700,39655,648,4720,4779,'0',0,171,0,-1,0,0,549.9393,2687.5911,105.9901,5.4105,120,0,0,100,0,0),
(44001701,39655,648,4720,4779,'0',0,171,0,-1,0,0,548.6589,2687.8696,105.8956,4.8339,120,0,0,100,0,0),
(44001702,39655,648,4720,4779,'0',0,171,0,-1,0,0,546.5106,2686.8228,105.9025,5.4978,120,0,0,100,0,0),
(44001703,35891,648,4720,4779,'0',0,171,0,-1,0,0,549.8952,2686.7505,105.8956,0.3028,120,0,0,100,0,0),
(44001704,35891,648,4720,4779,'0',0,171,0,-1,0,0,549.1031,2684.2300,105.9158,2.4685,120,0,0,100,0,0),
(44001705,39655,648,4720,4779,'0',0,171,0,-1,0,0,582.5938,2722.5625,104.7842,1.8326,120,0,0,100,0,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(44001694,0,0,0,0,0,0,1,0,69,0,0,0,0,'68327'),
(44001695,0,0,0,0,0,0,1,0,234,0,0,0,0,'68327'),
(44001696,0,0,0,8,0,0,1,0,0,0,0,0,0,'68327'),
(44001697,0,0,0,0,0,0,1,0,333,0,0,0,0,'68327'),
(44001698,0,0,0,0,0,0,1,0,69,0,0,0,0,'68327'),
(44001699,0,0,0,0,0,0,1,0,0,0,0,0,0,'68327'),
(44001700,0,0,0,0,0,0,1,0,69,0,0,0,0,'68327'),
(44001701,0,0,0,0,0,0,1,0,0,0,0,0,0,'68327'),
(44001702,0,0,0,0,0,0,1,0,69,0,0,0,0,'68327'),
(44001703,0,0,0,0,0,0,1,0,0,0,0,0,0,'68327'),
(44001704,0,0,0,0,0,0,1,0,0,0,0,0,0,'68327'),
(44001705,0,0,0,0,0,0,1,0,333,0,0,0,0,'68327');

-- The SI:7 Infiltrator picks a fight with the nearest Orc Survivor and opens up with Eviscerate; every Orc Survivor around,
-- the kneeling one too, joins in and they kill it, and it respawns, as on retail. The orcs take no NPC damage below half
-- health (our choice of threshold), so they never die to it.
DELETE FROM `creature_template_sparring` WHERE `Entry` IN (35882,39655,35891);
INSERT INTO `creature_template_sparring` (`Entry`,`NoNPCDamageBelowHealthPct`) VALUES (35882,50),(39655,50);
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (35882,39655) AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (35882,39655) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(35882,0,0,0,4,0,100,0,0,0,0,0,39,30,0,0,0,1,0,0,0,'Orc Survivor - On Aggro - Call for help'),
(39655,0,0,0,4,0,100,0,0,0,0,0,39,30,0,0,0,1,0,0,0,'Orc Survivor - On Aggro - Call for help');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=35891 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=35891 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(35891,0,0,0,1,0,100,0,1000,1000,5000,5000,49,0,0,0,0,19,35882,6,0,'SI:7 Infiltrator - Out of Combat - Attack the closest Orc Survivor'),
(35891,0,1,0,1,0,100,0,1000,1000,5000,5000,49,0,0,0,0,19,39655,6,0,'SI:7 Infiltrator - Out of Combat - Attack the closest Orc Survivor'),
(35891,0,2,0,0,0,100,0,1000,2000,8000,16000,11,15691,0,0,0,2,0,0,0,'SI:7 Infiltrator - In Combat - Cast Eviscerate');

-- Aggra and Chawg stay out of the SI:7 Infiltrator's fight next to them, as on retail: they ignore combat (CREATURE_STATIC_FLAG_
-- IGNORE_COMBAT, our choice of how), so the quest giver and the vendor stay usable.
UPDATE `creature_template_difficulty` SET `StaticFlags1`=`StaticFlags1`|0x02000000 WHERE `Entry` IN (35875,36432) AND `DifficultyID`=0;
