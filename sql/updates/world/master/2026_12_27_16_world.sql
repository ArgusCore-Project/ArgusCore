-- New Allies (29800): the Delivery Cart could not be used and the objective was never credited.
-- Retail sniff 17:01:37-17:03:43: the standing cart (57741) is a spell click target; the player casts 108933
-- (Summon Ox Cart, Skyfire Crash > Temple), which summons a personal cart (57740, vehicle 1944) on the standing cart, seats the
-- player in it and triggers 108932 (Summon Ox, Skyfire Crash > Temple, yak 57742 on the standing yak 57743).
-- The cart casts Ox Cart Invisibility (108887) on the player at once, cart and yak tie the ropes (108627 / 108691)
-- 1614 ms later and both leave 6077 ms after appearing, at 8.993 yd/s over 91316 ms. On arrival the cart
-- casts Eject All Passengers (50630) and Cancel Ox Cart Invisibility (108888), drives on for 14173 ms and despawns.
-- The Delivery Cart Tender (57712) casts 88811 on a player entering area trigger 7265 and waves (emote 3).
-- Reconstructed: the talk-to credit on the click (no credit packet was captured), the explicit aura removal next to
-- 108888 (kept so the player cannot stay invisible if that cast fails), ropes and Wugou resolved by closest creature.
-- Not part of this fix: the tender's line (unvoiced, not in the sniff) and the invisibility auras of the standing cart.
UPDATE `creature_template` SET `npcflag`=`npcflag`|16777216, `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=57741;
UPDATE `creature_template` SET `VehicleId`=1944, `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=57740;
UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=57742;

DELETE FROM `npc_spellclick_spells` WHERE `npc_entry`=57741;
INSERT INTO `npc_spellclick_spells` (`npc_entry`,`spell_id`,`cast_flags`,`user_type`) VALUES
(57741,108933,1,0);

DELETE FROM `creature_template_addon` WHERE `entry`=57740;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(57740,0,0,0,0,0,0,1,0,0,0,0,0,0,'108692');

DELETE FROM `creature_template_addon` WHERE `entry`=57741;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(57741,0,0,0,0,0,1,1,0,0,0,0,0,0,'108692');

DELETE FROM `areatrigger_scripts` WHERE `entry`=7265;
INSERT INTO `areatrigger_scripts` (`entry`,`ScriptName`) VALUES
(7265,'SmartTrigger');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (108933,108932);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=108627 AND `ConditionValue2`=57742;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=18 AND `SourceGroup`=57741;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=7265 AND `SourceId`=2;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,108933,0,0,31,0,3,57741,0,0,0,0,'','Summon Ox Cart, Skyfire Crash > Temple - appear at the standing Delivery Cart'),
(13,1,108932,0,0,31,0,3,57743,0,0,0,0,'','Summon Ox, Skyfire Crash > Temple - appear at the standing Nourished Yak'),
(13,1,108627,0,2,31,0,3,57742,0,0,0,0,'','Ox Cart Rope Left - target Nourished Yak'),
(18,57741,108933,0,0,47,0,29800,10,0,0,0,0,'','Delivery Cart spell click requires Quest 29800 taken'),
(22,1,7265,2,0,1,0,88811,0,0,1,0,0,'','Areatrigger 7265 triggers only without aura 88811');

DELETE FROM `waypoint_path` WHERE `PathId` IN (5774001,5774002,5774201,5774202);
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(5774001,1,2,8.993,'Delivery Cart 57740 - ride'),
(5774002,1,2,8.989,'Delivery Cart 57740 - leaving after the ride'),
(5774201,1,2,8.999,'Nourished Yak 57742 - ride'),
(5774202,1,2,8.988,'Nourished Yak 57742 - leaving after the ride');

DELETE FROM `waypoint_path_node` WHERE `PathId` IN (5774001,5774002,5774201,5774202);
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(5774001,0,264.37152,3867.6033,73.73091,NULL,0),
(5774001,1,277.94965,3881.7563,75.91853,NULL,0),
(5774001,2,300.69965,3886.2563,78.16853,NULL,0),
(5774001,3,330.94965,3887.0063,80.16853,NULL,0),
(5774001,4,359.69965,3886.5063,79.66853,NULL,0),
(5774001,5,385.19965,3883.5063,79.66853,NULL,0),
(5774001,6,413.19965,3888.0063,79.66853,NULL,0),
(5774001,7,437.94965,3884.5063,79.66853,NULL,0),
(5774001,8,451.44965,3871.2563,79.91853,NULL,0),
(5774001,9,459.44965,3859.2563,80.16853,NULL,0),
(5774001,10,466.44965,3839.0063,80.66853,NULL,0),
(5774001,11,466.94965,3821.5063,86.16853,NULL,0),
(5774001,12,467.44965,3800.7563,81.16853,NULL,0),
(5774001,13,466.19965,3780.7563,82.16853,NULL,0),
(5774001,14,461.19965,3752.7563,83.16853,NULL,0),
(5774001,15,449.44965,3728.7563,82.66853,NULL,0),
(5774001,16,431.44965,3707.2563,81.66853,NULL,0),
(5774001,17,430.19965,3690.5063,81.66853,NULL,0),
(5774001,18,439.94965,3671.0063,79.41853,NULL,0),
(5774001,19,460.19965,3642.7563,79.41853,NULL,0),
(5774001,20,468.69965,3616.5063,79.91853,NULL,0),
(5774001,21,477.44965,3585.2563,83.91853,NULL,0),
(5774001,22,499.69965,3582.2563,87.16853,NULL,0),
(5774001,23,522.44965,3587.5063,91.16853,NULL,0),
(5774001,24,561.44965,3584.0063,94.66853,NULL,0),
(5774001,25,589.44965,3585.5063,98.16853,NULL,0),
(5774001,26,600.44965,3607.2563,110.91853,NULL,0),
(5774001,27,610.69965,3625.7563,123.66853,NULL,0),
(5774001,28,630.44965,3628.2563,134.66853,NULL,0),
(5774001,29,651.69965,3608.7563,145.16853,NULL,0),
(5774001,30,674.44965,3601.0063,146.91853,NULL,0),
(5774001,31,714.69965,3602.2563,140.91853,NULL,0),
(5774001,32,730.69965,3601.5063,140.66853,NULL,0),
(5774001,33,737.0278,3596.4097,140.60616,NULL,0),
(5774002,0,735.6175,3597.9937,140.60173,NULL,0),
(5774002,1,739.58215,3587.6323,140.65636,NULL,0),
(5774002,2,742.08215,3560.3823,140.65636,NULL,0),
(5774002,3,753.33215,3533.8823,139.40636,NULL,0),
(5774002,4,755.33215,3516.6323,138.65636,NULL,0),
(5774002,5,745.83215,3496.8823,135.90636,NULL,0),
(5774002,6,729.5469,3486.7708,128.21098,NULL,0),
(5774201,0,266.22397,3870.6719,74.19445,NULL,0),
(5774201,1,277.87585,3881.7908,75.9003,NULL,0),
(5774201,2,300.62585,3886.2908,78.1503,NULL,0),
(5774201,3,331.12585,3886.7908,80.1503,NULL,0),
(5774201,4,359.62585,3886.5408,79.6503,NULL,0),
(5774201,5,385.37585,3883.5408,79.9003,NULL,0),
(5774201,6,413.12585,3887.7908,79.6503,NULL,0),
(5774201,7,437.87585,3884.5408,79.6503,NULL,0),
(5774201,8,451.62585,3871.2908,79.9003,NULL,0),
(5774201,9,459.37585,3859.0408,80.1503,NULL,0),
(5774201,10,466.37585,3839.0408,80.6503,NULL,0),
(5774201,11,466.87585,3821.5408,86.1503,NULL,0),
(5774201,12,467.37585,3800.7908,81.1503,NULL,0),
(5774201,13,466.12585,3780.7908,82.1503,NULL,0),
(5774201,14,461.12585,3752.7908,83.1503,NULL,0),
(5774201,15,449.37585,3728.7908,82.6503,NULL,0),
(5774201,16,431.37585,3707.2908,81.9003,NULL,0),
(5774201,17,430.12585,3690.5408,81.6503,NULL,0),
(5774201,18,440.12585,3671.0408,79.4003,NULL,0),
(5774201,19,460.37585,3642.7908,79.4003,NULL,0),
(5774201,20,468.62585,3616.5408,79.9003,NULL,0),
(5774201,21,477.37585,3585.0408,83.9003,NULL,0),
(5774201,22,499.62585,3582.2908,87.1503,NULL,0),
(5774201,23,522.37585,3587.5408,91.1503,NULL,0),
(5774201,24,561.37585,3583.7908,94.6503,NULL,0),
(5774201,25,589.62585,3585.5408,98.1503,NULL,0),
(5774201,26,600.37585,3607.2908,110.9003,NULL,0),
(5774201,27,610.62585,3625.7908,123.6503,NULL,0),
(5774201,28,630.37585,3628.2908,134.6503,NULL,0),
(5774201,29,651.87585,3608.7908,145.4003,NULL,0),
(5774201,30,674.37585,3601.0408,146.9003,NULL,0),
(5774201,31,714.87585,3602.2908,140.9003,NULL,0),
(5774201,32,730.87585,3601.5408,140.9003,NULL,0),
(5774201,33,737.0278,3596.4097,140.60616,NULL,0),
(5774202,0,735.60114,3598.0127,140.60167,NULL,0),
(5774202,1,737.074,3596.3916,140.65633,NULL,0),
(5774202,2,739.574,3587.6416,140.65633,NULL,0),
(5774202,3,742.074,3560.3916,140.65633,NULL,0),
(5774202,4,753.324,3533.8916,139.40633,NULL,0),
(5774202,5,755.324,3516.6416,138.65633,NULL,0),
(5774202,6,745.824,3496.8916,135.90633,NULL,0),
(5774202,7,729.5469,3486.7708,128.21098,NULL,0);

DELETE FROM `smart_scripts` WHERE (`entryorguid` IN (57741,57740,57742) AND `source_type`=0) OR (`entryorguid` IN (5774000,5774200) AND `source_type`=9) OR (`entryorguid`=7265 AND `source_type`=2);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(57741,0,0,0,73,0,100,0,0,0,0,0,0,153,0,0,0,0,0,7,0,0,0,0,0,0,0,'Delivery Cart - On Spellclick - Credit Talk-To Objective to Invoker'),
(57740,0,0,0,54,0,100,0,0,0,0,0,0,80,5774000,2,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - On Just Summoned - Run Script'),
(57740,0,1,2,58,0,100,0,0,5774001,0,0,0,11,50630,2,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - On Ride Ended - Cast ''Eject All Passengers'''),
(57740,0,2,3,61,0,100,0,0,0,0,0,0,11,108888,2,0,0,0,23,0,0,0,0,0,0,0,'Delivery Cart - Linked - Cast ''Cancel Ox Cart Invisibility'' on Summoner'),
(57740,0,3,4,61,0,100,0,0,0,0,0,0,28,108887,0,0,0,0,23,0,0,0,0,0,0,0,'Delivery Cart - Linked - Remove Aura ''Ox Cart Invisibility'' from Summoner'),
(57740,0,4,0,61,0,100,0,0,0,0,0,0,53,1,5774002,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - Linked - Start Leaving Path'),
(57740,0,5,0,58,0,100,0,0,5774002,0,0,0,41,0,0,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - On Leaving Path Ended - Despawn'),
(5774000,9,0,0,0,0,100,0,0,0,0,0,0,11,108887,2,0,0,0,23,0,0,0,0,0,0,0,'Delivery Cart - Script - Cast ''Ox Cart Invisibility'' on Summoner'),
(5774000,9,1,0,0,0,100,0,1614,1614,0,0,0,11,108627,0,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - Script - Cast ''Ox Cart Rope Left'''),
(5774000,9,2,0,0,0,100,0,0,0,0,0,0,86,108691,0,19,57742,15,1,0,0,0,0,0,0,0,'Delivery Cart - Script - Closest Nourished Yak Casts ''Ox Cart Rope Right'' on Self'),
(5774000,9,3,0,0,0,100,0,4463,4463,0,0,0,53,1,5774001,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - Script - Start Ride Path'),
(57742,0,0,0,54,0,100,0,0,0,0,0,0,80,5774200,2,0,0,0,1,0,0,0,0,0,0,0,'Nourished Yak - On Just Summoned - Run Script'),
(57742,0,1,0,58,0,100,0,0,5774201,0,0,0,53,1,5774202,0,0,0,1,0,0,0,0,0,0,0,'Nourished Yak - On Ride Ended - Start Leaving Path'),
(57742,0,2,0,58,0,100,0,0,5774202,0,0,0,41,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nourished Yak - On Leaving Path Ended - Despawn'),
(5774200,9,0,0,0,0,100,0,6077,6077,0,0,0,53,1,5774201,0,0,0,1,0,0,0,0,0,0,0,'Nourished Yak - Script - Start Ride Path'),
(7265,2,0,1,46,0,100,0,0,0,0,0,0,86,88811,0,19,57712,40,7,0,0,0,0,0,0,0,'Areatrigger (Delivery Cart Tender) - On Trigger - Closest Delivery Cart Tender Casts ''CSA Area Trigger Dummy Timer Aura'' on Invoker'),
(7265,2,1,0,61,0,100,0,0,0,0,0,0,5,3,0,0,0,0,19,57712,40,0,0,0,0,0,'Areatrigger (Delivery Cart Tender) - Linked - Closest Delivery Cart Tender Plays Emote 3');
