-- The Spirit and Body of Shen-zin Su (29775): the Delivery Cart could not be used and the objective was never credited.
-- Retail sniff 15:52:03-15:53:47: the standing cart (59497) is a spell click target; the player casts 114453
-- (Summon Ox Cart, Farmlands -> Temple), which summons a personal cart (59496, vehicle 1944) on the standing cart, seats the
-- player in it and triggers 114454 (Summon Ox, Farmlands -> Temple, yak 59498 on the standing yak 59499).
-- The cart casts Ox Cart Invisibility (108887) on the player at once, cart and yak tie the ropes (108627 / 108691)
-- 1207 ms later and both leave 6054 ms after appearing, at 7.991 yd/s over 80052 ms. On arrival the cart
-- casts Eject All Passengers (50630) and Cancel Ox Cart Invisibility (108888), drives on for 15219 ms and despawns.
-- Wugou (60916) boards the cart with Ride Vehicle (63313) when the ropes go on.
-- The Delivery Cart Tender (57712) casts 88811 on a player entering area trigger 7822 and waves (emote 3).
-- Reconstructed: the talk-to credit on the click (no credit packet was captured), the explicit aura removal next to
-- 108888 (kept so the player cannot stay invisible if that cast fails), ropes and Wugou resolved by closest creature.
-- Not part of this fix: the tender's line (unvoiced, not in the sniff) and the invisibility auras of the standing cart.
UPDATE `creature_template` SET `npcflag`=`npcflag`|16777216, `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=59497;
UPDATE `creature_template` SET `VehicleId`=1944, `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=59496;
UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=59498;

DELETE FROM `npc_spellclick_spells` WHERE `npc_entry`=59497;
INSERT INTO `npc_spellclick_spells` (`npc_entry`,`spell_id`,`cast_flags`,`user_type`) VALUES
(59497,114453,1,0);

DELETE FROM `creature_template_addon` WHERE `entry`=59496;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(59496,0,0,0,0,0,0,1,0,0,0,0,0,0,'108692');

DELETE FROM `creature_template_addon` WHERE `entry`=59497;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(59497,0,0,0,0,0,1,1,0,0,0,0,0,0,'108692');

DELETE FROM `areatrigger_scripts` WHERE `entry`=7822;
INSERT INTO `areatrigger_scripts` (`entry`,`ScriptName`) VALUES
(7822,'SmartTrigger');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (114453,114454);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=108627 AND `ConditionValue2`=59498;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=18 AND `SourceGroup`=59497;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=7822 AND `SourceId`=2;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,114453,0,0,31,0,3,59497,0,0,0,0,'','Summon Ox Cart, Farmlands -> Temple - appear at the standing Delivery Cart'),
(13,1,114454,0,0,31,0,3,59499,0,0,0,0,'','Summon Ox, Farmlands -> Temple - appear at the standing Nourished Yak'),
(13,1,108627,0,1,31,0,3,59498,0,0,0,0,'','Ox Cart Rope Left - target Nourished Yak'),
(18,59497,114453,0,0,47,0,29775,10,0,0,0,0,'','Delivery Cart spell click requires Quest 29775 taken'),
(22,1,7822,2,0,1,0,88811,0,0,1,0,0,'','Areatrigger 7822 triggers only without aura 88811');

DELETE FROM `waypoint_path` WHERE `PathId` IN (5949601,5949602,5949801,5949802);
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(5949601,1,2,7.991,'Delivery Cart 59496 - ride'),
(5949602,1,2,7.991,'Delivery Cart 59496 - leaving after the ride'),
(5949801,1,2,7.988,'Nourished Yak 59498 - ride'),
(5949802,1,2,7.998,'Nourished Yak 59498 - leaving after the ride');

DELETE FROM `waypoint_path_node` WHERE `PathId` IN (5949601,5949602,5949801,5949802);
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(5949601,0,588.7031,3165.64,89.0208,NULL,0),
(5949601,1,581.86975,3153.3235,88.28402,NULL,0),
(5949601,2,573.36975,3149.8235,86.53402,NULL,0),
(5949601,3,557.86975,3157.0735,79.28402,NULL,0),
(5949601,4,548.11975,3172.5735,77.53402,NULL,0),
(5949601,5,545.11975,3197.3235,77.28402,NULL,0),
(5949601,6,538.11975,3210.8235,76.28402,NULL,0),
(5949601,7,517.86975,3225.0735,74.53402,NULL,0),
(5949601,8,508.11975,3244.8235,76.53402,NULL,0),
(5949601,9,507.86975,3265.3235,77.78402,NULL,0),
(5949601,10,512.36975,3291.0735,74.53402,NULL,0),
(5949601,11,519.86975,3315.0735,73.53402,NULL,0),
(5949601,12,524.36975,3324.0735,77.78402,NULL,0),
(5949601,13,527.36975,3328.8235,78.28402,NULL,0),
(5949601,14,532.11975,3336.5735,73.78402,NULL,0),
(5949601,15,543.36975,3355.8235,76.78402,NULL,0),
(5949601,16,555.11975,3367.0735,78.53402,NULL,0),
(5949601,17,568.11975,3375.8235,80.53402,NULL,0),
(5949601,18,608.11975,3383.5735,87.03402,NULL,0),
(5949601,19,634.86975,3392.0735,93.03402,NULL,0),
(5949601,20,653.11975,3404.8235,99.03402,NULL,0),
(5949601,21,675.61975,3427.3235,106.78402,NULL,0),
(5949601,22,685.36975,3443.5735,112.03402,NULL,0),
(5949601,23,694.11975,3467.5735,118.03402,NULL,0),
(5949601,24,715.61975,3480.5735,121.53402,NULL,0),
(5949601,25,741.86975,3492.3235,133.78403,NULL,0),
(5949601,26,751.36975,3506.3235,137.78403,NULL,0),
(5949601,27,756.11975,3525.3235,139.28403,NULL,0),
(5949601,28,743.11975,3552.5735,140.53403,NULL,0),
(5949601,29,741.61975,3572.5735,140.78403,NULL,0),
(5949601,30,744.53644,3595.507,140.54724,NULL,0),
(5949602,0,744.1929,3593.1104,140.55429,NULL,0),
(5949602,1,739.68494,3604.366,140.75063,NULL,0),
(5949602,2,722.43494,3605.116,140.75063,NULL,0),
(5949602,3,704.18494,3600.866,142.00063,NULL,0),
(5949602,4,683.93494,3600.866,146.00063,NULL,0),
(5949602,5,659.93494,3602.366,147.00063,NULL,0),
(5949602,6,640.17706,3621.6216,138.94696,NULL,0),
(5949801,0,587.61456,3161.9185,89.47642,NULL,0),
(5949801,1,582.0755,3153.463,88.261826,NULL,0),
(5949801,2,573.3255,3149.963,86.761826,NULL,0),
(5949801,3,558.0755,3156.963,79.261826,NULL,0),
(5949801,4,548.0755,3172.463,77.511826,NULL,0),
(5949801,5,545.0755,3197.463,77.511826,NULL,0),
(5949801,6,538.0755,3210.713,76.511826,NULL,0),
(5949801,7,517.8255,3224.963,74.511826,NULL,0),
(5949801,8,508.0755,3244.713,76.511826,NULL,0),
(5949801,9,508.0755,3265.463,77.761826,NULL,0),
(5949801,10,512.3255,3291.213,74.511826,NULL,0),
(5949801,11,520.0755,3315.213,73.511826,NULL,0),
(5949801,12,524.3255,3323.963,77.761826,NULL,0),
(5949801,13,527.3255,3328.713,78.261826,NULL,0),
(5949801,14,532.0755,3336.463,73.761826,NULL,0),
(5949801,15,543.5755,3355.713,76.761826,NULL,0),
(5949801,16,555.0755,3366.963,78.511826,NULL,0),
(5949801,17,568.3255,3375.713,80.511826,NULL,0),
(5949801,18,608.0755,3383.463,87.011826,NULL,0),
(5949801,19,635.0755,3392.213,93.261826,NULL,0),
(5949801,20,653.0755,3404.963,99.011826,NULL,0),
(5949801,21,675.5755,3427.213,106.761826,NULL,0),
(5949801,22,685.3255,3443.713,112.011826,NULL,0),
(5949801,23,694.0755,3467.463,118.011826,NULL,0),
(5949801,24,715.5755,3480.713,121.511826,NULL,0),
(5949801,25,741.8255,3492.213,133.76183,NULL,0),
(5949801,26,751.3255,3506.463,137.76183,NULL,0),
(5949801,27,756.0755,3525.213,139.26183,NULL,0),
(5949801,28,743.0755,3552.713,140.51183,NULL,0),
(5949801,29,741.5755,3572.463,140.76183,NULL,0),
(5949801,30,744.53644,3595.507,140.54724,NULL,0),
(5949802,0,744.53644,3595.507,140.54724,NULL,0),
(5949802,1,739.85675,3604.3145,140.7471,NULL,0),
(5949802,2,722.35675,3605.0645,140.7471,NULL,0),
(5949802,3,704.10675,3600.8145,141.9971,NULL,0),
(5949802,4,683.85675,3600.8145,145.9971,NULL,0),
(5949802,5,659.85675,3602.3145,146.9971,NULL,0),
(5949802,6,640.17706,3621.6216,138.94696,NULL,0);

DELETE FROM `smart_scripts` WHERE (`entryorguid` IN (59497,59496,59498) AND `source_type`=0) OR (`entryorguid` IN (5949600,5949800) AND `source_type`=9) OR (`entryorguid`=7822 AND `source_type`=2);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(59497,0,0,0,73,0,100,0,0,0,0,0,0,153,0,0,0,0,0,7,0,0,0,0,0,0,0,'Delivery Cart - On Spellclick - Credit Talk-To Objective to Invoker'),
(59496,0,0,0,54,0,100,0,0,0,0,0,0,80,5949600,2,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - On Just Summoned - Run Script'),
(59496,0,1,2,58,0,100,0,0,5949601,0,0,0,11,50630,2,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - On Ride Ended - Cast ''Eject All Passengers'''),
(59496,0,2,3,61,0,100,0,0,0,0,0,0,11,108888,2,0,0,0,23,0,0,0,0,0,0,0,'Delivery Cart - Linked - Cast ''Cancel Ox Cart Invisibility'' on Summoner'),
(59496,0,3,4,61,0,100,0,0,0,0,0,0,28,108887,0,0,0,0,23,0,0,0,0,0,0,0,'Delivery Cart - Linked - Remove Aura ''Ox Cart Invisibility'' from Summoner'),
(59496,0,4,0,61,0,100,0,0,0,0,0,0,53,1,5949602,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - Linked - Start Leaving Path'),
(59496,0,5,0,58,0,100,0,0,5949602,0,0,0,41,0,0,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - On Leaving Path Ended - Despawn'),
(5949600,9,0,0,0,0,100,0,0,0,0,0,0,11,108887,2,0,0,0,23,0,0,0,0,0,0,0,'Delivery Cart - Script - Cast ''Ox Cart Invisibility'' on Summoner'),
(5949600,9,1,0,0,0,100,0,1207,1207,0,0,0,11,108627,0,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - Script - Cast ''Ox Cart Rope Left'''),
(5949600,9,2,0,0,0,100,0,0,0,0,0,0,86,108691,0,19,59498,15,1,0,0,0,0,0,0,0,'Delivery Cart - Script - Closest Nourished Yak Casts ''Ox Cart Rope Right'' on Self'),
(5949600,9,3,0,0,0,100,0,0,0,0,0,0,86,63313,2,19,60916,20,1,0,0,0,0,0,0,0,'Delivery Cart - Script - Closest Wugou Casts ''Ride Vehicle'' on Self'),
(5949600,9,4,0,0,0,100,0,4847,4847,0,0,0,53,1,5949601,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - Script - Start Ride Path'),
(59498,0,0,0,54,0,100,0,0,0,0,0,0,80,5949800,2,0,0,0,1,0,0,0,0,0,0,0,'Nourished Yak - On Just Summoned - Run Script'),
(59498,0,1,0,58,0,100,0,0,5949801,0,0,0,53,1,5949802,0,0,0,1,0,0,0,0,0,0,0,'Nourished Yak - On Ride Ended - Start Leaving Path'),
(59498,0,2,0,58,0,100,0,0,5949802,0,0,0,41,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nourished Yak - On Leaving Path Ended - Despawn'),
(5949800,9,0,0,0,0,100,0,6054,6054,0,0,0,53,1,5949801,0,0,0,1,0,0,0,0,0,0,0,'Nourished Yak - Script - Start Ride Path'),
(7822,2,0,1,46,0,100,0,0,0,0,0,0,86,88811,0,19,57712,40,7,0,0,0,0,0,0,0,'Areatrigger (Delivery Cart Tender) - On Trigger - Closest Delivery Cart Tender Casts ''CSA Area Trigger Dummy Timer Aura'' on Invoker'),
(7822,2,1,0,61,0,100,0,0,0,0,0,0,5,3,0,0,0,0,19,57712,40,0,0,0,0,0,'Areatrigger (Delivery Cart Tender) - Linked - Closest Delivery Cart Tender Plays Emote 3');
