-- The Source of Our Livelihood (29680): the Delivery Cart could not be used and the objective was never credited.
-- Retail sniff 15:37:57-15:39:42: the standing cart (57710) is a spell click target; the player casts 107784
-- (Summon Ox Cart, Cursed Pools -> Farmlands), which summons a personal cart (57208, vehicle 1944) on the standing cart, seats the
-- player in it and triggers 107783 (Summon Ox, Cursed Pools -> Farmlands, yak 57207 on the standing yak 57709).
-- The cart casts Ox Cart Invisibility (108887) on the player at once, cart and yak tie the ropes (108627 / 108691)
-- 1213 ms later and both leave 6448 ms after appearing, at 7.988 yd/s over 75685 ms. On arrival the cart
-- casts Eject All Passengers (50630) and Cancel Ox Cart Invisibility (108888), drives on for 18688 ms and despawns.
-- The Delivery Cart Tender (57712) casts 88811 on a player entering area trigger 7258 and waves (emote 3).
-- Reconstructed: the talk-to credit on the click (no credit packet was captured), the explicit aura removal next to
-- 108888 (kept so the player cannot stay invisible if that cast fails), ropes and Wugou resolved by closest creature.
-- Not part of this fix: the tender's line (unvoiced, not in the sniff) and the invisibility auras of the standing cart.
UPDATE `creature_template` SET `npcflag`=`npcflag`|16777216, `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=57710;
UPDATE `creature_template` SET `VehicleId`=1944, `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=57208;
UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=57207;

DELETE FROM `npc_spellclick_spells` WHERE `npc_entry`=57710;
INSERT INTO `npc_spellclick_spells` (`npc_entry`,`spell_id`,`cast_flags`,`user_type`) VALUES
(57710,107784,1,0);

DELETE FROM `creature_template_addon` WHERE `entry`=57208;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(57208,0,0,0,0,0,0,1,0,0,0,0,0,0,'108692');

DELETE FROM `areatrigger_scripts` WHERE `entry`=7258;
INSERT INTO `areatrigger_scripts` (`entry`,`ScriptName`) VALUES
(7258,'SmartTrigger');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (107784,107783);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=108627 AND `ConditionValue2`=57207;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=18 AND `SourceGroup`=57710;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=7258 AND `SourceId`=2;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,107784,0,0,31,0,3,57710,0,0,0,0,'','Summon Ox Cart, Cursed Pools -> Farmlands - appear at the standing Delivery Cart'),
(13,1,107783,0,0,31,0,3,57709,0,0,0,0,'','Summon Ox, Cursed Pools -> Farmlands - appear at the standing Nourished Yak'),
(13,1,108627,0,0,31,0,3,57207,0,0,0,0,'','Ox Cart Rope Left - target Nourished Yak'),
(18,57710,107784,0,0,47,0,29680,10,0,0,0,0,'','Delivery Cart spell click requires Quest 29680 taken'),
(22,1,7258,2,0,1,0,88811,0,0,1,0,0,'','Areatrigger 7258 triggers only without aura 88811');

DELETE FROM `waypoint_path` WHERE `PathId` IN (5720801,5720802,5720701,5720702);
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(5720801,1,2,7.988,'Delivery Cart 57208 - ride'),
(5720802,1,2,7.998,'Delivery Cart 57208 - leaving after the ride'),
(5720701,1,2,7.99,'Nourished Yak 57207 - ride'),
(5720702,1,2,7.989,'Nourished Yak 57207 - leaving after the ride');

DELETE FROM `waypoint_path_node` WHERE `PathId` IN (5720801,5720802,5720701,5720702);
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(5720801,0,979.06946,2863.8682,88.038994,NULL,0),
(5720801,1,981.8638,2857.8052,88.81589,NULL,0),
(5720801,2,978.1138,2848.5552,87.31589,NULL,0),
(5720801,3,948.3638,2835.5552,87.31589,NULL,0),
(5720801,4,919.1138,2825.0552,87.31589,NULL,0),
(5720801,5,895.6138,2811.3052,87.06589,NULL,0),
(5720801,6,880.6138,2807.0552,83.81589,NULL,0),
(5720801,7,853.3638,2799.0552,83.81589,NULL,0),
(5720801,8,825.6138,2790.8052,78.56589,NULL,0),
(5720801,9,802.3638,2785.3052,76.81589,NULL,0),
(5720801,10,790.3638,2792.8052,75.81589,NULL,0),
(5720801,11,762.8638,2815.5552,76.06589,NULL,0),
(5720801,12,746.6138,2834.8052,75.81589,NULL,0),
(5720801,13,746.3638,2851.8052,76.06589,NULL,0),
(5720801,14,755.6138,2869.8052,75.31589,NULL,0),
(5720801,15,753.3638,2890.0552,75.06589,NULL,0),
(5720801,16,732.8638,2915.0552,74.56589,NULL,0),
(5720801,17,703.6138,2939.0552,74.56589,NULL,0),
(5720801,18,683.8638,2954.8052,75.31589,NULL,0),
(5720801,19,674.1138,2975.5552,75.06589,NULL,0),
(5720801,20,667.3638,2983.3052,75.31589,NULL,0),
(5720801,21,660.6138,2990.5552,79.81589,NULL,0),
(5720801,22,652.3638,2999.3052,75.06589,NULL,0),
(5720801,23,645.1138,3006.3052,74.81589,NULL,0),
(5720801,24,629.1138,3016.5552,75.31589,NULL,0),
(5720801,25,616.1138,3035.5552,76.56589,NULL,0),
(5720801,26,612.8638,3061.3052,80.56589,NULL,0),
(5720801,27,612.8638,3080.3052,84.31589,NULL,0),
(5720801,28,615.658,3096.2422,86.59277,NULL,0),
(5720802,0,615.3565,3094.8337,86.36699,NULL,0),
(5720802,1,618.15137,3106.9668,87.43129,NULL,0),
(5720802,2,617.15137,3131.9668,87.93129,NULL,0),
(5720802,3,607.15137,3143.9668,87.93129,NULL,0),
(5720802,4,591.40137,3146.7168,87.93129,NULL,0),
(5720802,5,574.40137,3148.7168,86.93129,NULL,0),
(5720802,6,555.15137,3159.2168,77.93129,NULL,0),
(5720802,7,547.15137,3174.9668,77.43129,NULL,0),
(5720802,8,544.44617,3196.5999,76.99559,NULL,0),
(5720701,0,979.3733,2860.2925,88.377594,NULL,0),
(5720701,1,981.7656,2857.7673,88.73518,NULL,0),
(5720701,2,978.0156,2848.5173,87.23518,NULL,0),
(5720701,3,948.2656,2835.5173,87.23518,NULL,0),
(5720701,4,919.0156,2825.0173,87.23518,NULL,0),
(5720701,5,895.7656,2811.2673,86.98518,NULL,0),
(5720701,6,880.7656,2807.0173,83.98518,NULL,0),
(5720701,7,853.5156,2799.0173,83.73518,NULL,0),
(5720701,8,825.5156,2790.7673,78.73518,NULL,0),
(5720701,9,802.2656,2785.2673,76.73518,NULL,0),
(5720701,10,790.2656,2792.7673,75.73518,NULL,0),
(5720701,11,763.0156,2815.5173,76.23518,NULL,0),
(5720701,12,746.7656,2834.7673,75.73518,NULL,0),
(5720701,13,746.2656,2851.7673,75.98518,NULL,0),
(5720701,14,755.5156,2869.7673,75.23518,NULL,0),
(5720701,15,753.5156,2890.0173,74.98518,NULL,0),
(5720701,16,732.7656,2915.0173,74.73518,NULL,0),
(5720701,17,703.7656,2939.0173,74.73518,NULL,0),
(5720701,18,683.7656,2954.7673,75.23518,NULL,0),
(5720701,19,674.0156,2975.5173,74.98518,NULL,0),
(5720701,20,667.2656,2983.2673,75.23518,NULL,0),
(5720701,21,660.5156,2990.7673,79.98518,NULL,0),
(5720701,22,652.2656,2999.5173,74.98518,NULL,0),
(5720701,23,645.0156,3006.2673,74.73518,NULL,0),
(5720701,24,629.0156,3016.5173,75.48518,NULL,0),
(5720701,25,616.0156,3035.5173,76.73518,NULL,0),
(5720701,26,612.7656,3061.2673,80.48518,NULL,0),
(5720701,27,612.7656,3080.2673,84.48518,NULL,0),
(5720701,28,615.658,3096.2422,86.59277,NULL,0),
(5720702,0,615.6581,3096.2424,86.59277,NULL,0),
(5720702,1,618.0521,3107.1711,87.54418,NULL,0),
(5720702,2,617.0521,3131.9211,87.79418,NULL,0),
(5720702,3,607.0521,3143.9211,87.79418,NULL,0),
(5720702,4,591.3021,3146.6711,88.04418,NULL,0),
(5720702,5,574.5521,3148.6711,87.04418,NULL,0),
(5720702,6,555.0521,3159.1711,78.04418,NULL,0),
(5720702,7,547.3021,3174.9211,77.29418,NULL,0),
(5720702,8,544.44617,3196.5999,76.99559,NULL,0);

DELETE FROM `smart_scripts` WHERE (`entryorguid` IN (57710,57208,57207) AND `source_type`=0) OR (`entryorguid` IN (5720800,5720700) AND `source_type`=9) OR (`entryorguid`=7258 AND `source_type`=2);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(57710,0,0,0,73,0,100,0,0,0,0,0,0,153,0,0,0,0,0,7,0,0,0,0,0,0,0,'Delivery Cart - On Spellclick - Credit Talk-To Objective to Invoker'),
(57208,0,0,0,54,0,100,0,0,0,0,0,0,80,5720800,2,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - On Just Summoned - Run Script'),
(57208,0,1,2,58,0,100,0,0,5720801,0,0,0,11,50630,2,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - On Ride Ended - Cast ''Eject All Passengers'''),
(57208,0,2,3,61,0,100,0,0,0,0,0,0,11,108888,2,0,0,0,23,0,0,0,0,0,0,0,'Delivery Cart - Linked - Cast ''Cancel Ox Cart Invisibility'' on Summoner'),
(57208,0,3,4,61,0,100,0,0,0,0,0,0,28,108887,0,0,0,0,23,0,0,0,0,0,0,0,'Delivery Cart - Linked - Remove Aura ''Ox Cart Invisibility'' from Summoner'),
(57208,0,4,0,61,0,100,0,0,0,0,0,0,53,1,5720802,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - Linked - Start Leaving Path'),
(57208,0,5,0,58,0,100,0,0,5720802,0,0,0,41,0,0,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - On Leaving Path Ended - Despawn'),
(5720800,9,0,0,0,0,100,0,0,0,0,0,0,11,108887,2,0,0,0,23,0,0,0,0,0,0,0,'Delivery Cart - Script - Cast ''Ox Cart Invisibility'' on Summoner'),
(5720800,9,1,0,0,0,100,0,1213,1213,0,0,0,11,108627,0,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - Script - Cast ''Ox Cart Rope Left'''),
(5720800,9,2,0,0,0,100,0,0,0,0,0,0,86,108691,0,19,57207,15,1,0,0,0,0,0,0,0,'Delivery Cart - Script - Closest Nourished Yak Casts ''Ox Cart Rope Right'' on Self'),
(5720800,9,3,0,0,0,100,0,5235,5235,0,0,0,53,1,5720801,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - Script - Start Ride Path'),
(57207,0,0,0,54,0,100,0,0,0,0,0,0,80,5720700,2,0,0,0,1,0,0,0,0,0,0,0,'Nourished Yak - On Just Summoned - Run Script'),
(57207,0,1,0,58,0,100,0,0,5720701,0,0,0,53,1,5720702,0,0,0,1,0,0,0,0,0,0,0,'Nourished Yak - On Ride Ended - Start Leaving Path'),
(57207,0,2,0,58,0,100,0,0,5720702,0,0,0,41,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nourished Yak - On Leaving Path Ended - Despawn'),
(5720700,9,0,0,0,0,100,0,6448,6448,0,0,0,53,1,5720701,0,0,0,1,0,0,0,0,0,0,0,'Nourished Yak - Script - Start Ride Path'),
(7258,2,0,1,46,0,100,0,0,0,0,0,0,86,88811,0,19,57712,40,7,0,0,0,0,0,0,0,'Areatrigger (Delivery Cart Tender) - On Trigger - Closest Delivery Cart Tender Casts ''CSA Area Trigger Dummy Timer Aura'' on Invoker'),
(7258,2,1,0,61,0,100,0,0,0,0,0,0,5,3,0,0,0,0,19,57712,40,0,0,0,0,0,'Areatrigger (Delivery Cart Tender) - Linked - Closest Delivery Cart Tender Plays Emote 3');
