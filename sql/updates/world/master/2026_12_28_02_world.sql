-- Escaped Horde Crewman (65742), spawns 451778 and 451875: they wandered at random instead of hauling bamboo.
-- Retail sniff 16:38-17:02: each of the two runs between a bamboo stand and the pile at the camp. At the bamboo he bends
-- down (emote state 428) for 3050 / 2580 ms, casts Orc Carrying Bamboo (129315) on himself and leaves; at the pile he
-- bends down for 2440 / 2320 ms, the aura drops and he goes back. One lap takes about 41 s (451778) and 33 s (451875).
-- Speeds as sniffed: 451778 carries at 7.11 yd/s and returns at 5.56; 451875 carries at 5.41 and returns at 7.05.
-- 451778 stands at its bamboo, 451875 at the pile, so the first starts by picking up and the second by walking out.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=65742 AND `ScriptName`='';
UPDATE `creature` SET `MovementType`=0, `wander_distance`=0 WHERE `guid` IN (451778,451875);

DELETE FROM `waypoint_path` WHERE `PathId` IN (4517781,4517782,4518751,4518752);
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(4517781,1,0,7.11,'Escaped Horde Crewman 451778 - carrying bamboo to the pile'),
(4517782,1,0,5.56,'Escaped Horde Crewman 451778 - back to the bamboo'),
(4518751,1,0,5.41,'Escaped Horde Crewman 451875 - carrying bamboo to the pile'),
(4518752,1,0,7.05,'Escaped Horde Crewman 451875 - back to the bamboo');

DELETE FROM `waypoint_path_node` WHERE `PathId` IN (4517781,4517782,4518751,4518752);
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(4517781,0,453.5104,3708.5295,81.42525,NULL,0),
(4517781,1,436.4896,3696.2102,81.64844,NULL,0),
(4517781,2,426.4809,3693.337,81.41554,NULL,0),
(4517781,3,410.33334,3684.8655,81.41648,NULL,0),
(4517781,4,404.07986,3677.7683,81.41649,NULL,0),
(4517781,5,400.50696,3666.3315,81.281555,NULL,0),
(4517781,6,399.21875,3655.4072,82.56349,NULL,0),
(4517781,7,400.70486,3644.9895,86.49997,NULL,0),
(4517781,8,401.33008,3637.0127,89.75879,NULL,0),
(4517781,9,400.68945,3627.6719,92.2496,NULL,0),
(4517782,0,400.68945,3627.6719,92.2496,NULL,0),
(4517782,1,401.46353,3642.3604,87.69453,NULL,0),
(4517782,2,400.3264,3660.001,81.61312,NULL,0),
(4517782,3,401.54514,3670.4844,81.43372,NULL,0),
(4517782,4,407.7882,3682.6182,81.41648,NULL,0),
(4517782,5,418.02603,3691.1926,81.6512,NULL,0),
(4517782,6,428.85938,3696.7986,81.41648,NULL,0),
(4517782,7,437.47397,3699.5894,81.76259,NULL,0),
(4517782,8,449.45834,3705.0955,80.84765,NULL,0),
(4517782,9,453.5104,3708.5295,81.42525,NULL,0),
(4518751,0,328.6337,3588.5347,83.49701,NULL,0),
(4518751,1,352.6771,3600.841,78.666794,NULL,0),
(4518751,2,364.2309,3606.8196,79.00575,NULL,0),
(4518751,3,371.97397,3610.4888,80.011215,NULL,0),
(4518751,4,382.03473,3612.8672,85.38864,NULL,0),
(4518751,5,390.63196,3612.9973,89.82864,NULL,0),
(4518751,6,400.25174,3620.3325,92.594025,NULL,0),
(4518751,7,399.50348,3622.131,92.520676,NULL,0),
(4518752,0,399.50348,3622.131,92.520676,NULL,0),
(4518752,1,381.03995,3614.554,84.78997,NULL,0),
(4518752,2,371.68228,3612.8933,79.78354,NULL,0),
(4518752,3,360.63022,3609.679,79.172905,NULL,0),
(4518752,4,351.97916,3605.0686,78.82162,NULL,0),
(4518752,5,343.46008,3599.4731,78.272156,NULL,0),
(4518752,6,335.65103,3593.3533,78.84851,NULL,0),
(4518752,7,328.6337,3588.5347,83.49701,NULL,0);

DELETE FROM `smart_scripts` WHERE (`entryorguid` IN (-451778,-451875) AND `source_type`=0) OR (`entryorguid` IN (45177800,45177801,45187500,45187501) AND `source_type`=9);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(-451778,0,0,0,11,0,100,0,0,0,0,0,0,80,45177800,2,0,1,0,0,0,'Escaped Horde Crewman - On Respawn - Run Script'),
(-451778,0,1,0,58,0,100,0,0,4517781,0,0,0,80,45177801,2,0,1,0,0,0,'Escaped Horde Crewman - On Carry Path Ended - Run Script'),
(-451778,0,2,0,58,0,100,0,0,4517782,0,0,0,80,45177800,2,0,1,0,0,0,'Escaped Horde Crewman - On Return Path Ended - Run Script'),
(45177800,9,0,0,0,0,100,0,0,0,0,0,0,17,428,0,0,1,0,0,0,'Escaped Horde Crewman - Script - Set Emote State 428'),
(45177800,9,1,0,0,0,100,0,3050,3050,0,0,0,11,129315,0,0,1,0,0,0,'Escaped Horde Crewman - Script - Cast ''Orc Carrying Bamboo'''),
(45177800,9,2,0,0,0,100,0,0,0,0,0,0,17,0,0,0,1,0,0,0,'Escaped Horde Crewman - Script - Set Emote State 0'),
(45177800,9,3,0,0,0,100,0,0,0,0,0,0,53,1,4517781,0,1,0,0,0,'Escaped Horde Crewman - Script - Start Carry Path'),
(45177801,9,0,0,0,0,100,0,0,0,0,0,0,17,428,0,0,1,0,0,0,'Escaped Horde Crewman - Script - Set Emote State 428'),
(45177801,9,1,0,0,0,100,0,2440,2440,0,0,0,28,129315,0,0,1,0,0,0,'Escaped Horde Crewman - Script - Remove Aura ''Orc Carrying Bamboo'''),
(45177801,9,2,0,0,0,100,0,0,0,0,0,0,17,0,0,0,1,0,0,0,'Escaped Horde Crewman - Script - Set Emote State 0'),
(45177801,9,3,0,0,0,100,0,0,0,0,0,0,53,1,4517782,0,1,0,0,0,'Escaped Horde Crewman - Script - Start Return Path'),
(-451875,0,0,0,11,0,100,0,0,0,0,0,0,80,45187501,2,0,1,0,0,0,'Escaped Horde Crewman - On Respawn - Run Script'),
(-451875,0,1,0,58,0,100,0,0,4518751,0,0,0,80,45187501,2,0,1,0,0,0,'Escaped Horde Crewman - On Carry Path Ended - Run Script'),
(-451875,0,2,0,58,0,100,0,0,4518752,0,0,0,80,45187500,2,0,1,0,0,0,'Escaped Horde Crewman - On Return Path Ended - Run Script'),
(45187500,9,0,0,0,0,100,0,0,0,0,0,0,17,428,0,0,1,0,0,0,'Escaped Horde Crewman - Script - Set Emote State 428'),
(45187500,9,1,0,0,0,100,0,2580,2580,0,0,0,11,129315,0,0,1,0,0,0,'Escaped Horde Crewman - Script - Cast ''Orc Carrying Bamboo'''),
(45187500,9,2,0,0,0,100,0,0,0,0,0,0,17,0,0,0,1,0,0,0,'Escaped Horde Crewman - Script - Set Emote State 0'),
(45187500,9,3,0,0,0,100,0,0,0,0,0,0,53,1,4518751,0,1,0,0,0,'Escaped Horde Crewman - Script - Start Carry Path'),
(45187501,9,0,0,0,0,100,0,0,0,0,0,0,17,428,0,0,1,0,0,0,'Escaped Horde Crewman - Script - Set Emote State 428'),
(45187501,9,1,0,0,0,100,0,2320,2320,0,0,0,28,129315,0,0,1,0,0,0,'Escaped Horde Crewman - Script - Remove Aura ''Orc Carrying Bamboo'''),
(45187501,9,2,0,0,0,100,0,0,0,0,0,0,17,0,0,0,1,0,0,0,'Escaped Horde Crewman - Script - Set Emote State 0'),
(45187501,9,3,0,0,0,100,0,0,0,0,0,0,53,1,4518752,0,1,0,0,0,'Escaped Horde Crewman - Script - Start Return Path');
