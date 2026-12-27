-- Battle for the Skies (29786): Zhao-Ren hung in the air without a script and the Firework Launchers could not be used.
-- Retail sniff: clicking a Firework Launcher (64507) makes the player cast Overpacked Firework Launcher Ping (125961) on
-- it; the launcher answers with AICast Overpacked Firework (125970) and Firework Launcher Inactive (125964) and cannot be
-- clicked for 2.7 s. The player then casts Overpacked Firework (104855: 5% of Zhao-Ren's health, 20 yards plus his combat
-- reach of 11) and 125969 on the launcher. Zhao-Ren (55786) circles the platform on a 12 point path (26 s per round) and
-- throws Lightning Pool (126006) at a player every 5 s. At 70% and again at 23.4% health he flies down to
-- 723.16 4163.8 205, is Stunned by Fireworks (125992) for 12 s while Ji Firepaw (64505: Jab, Blackout Kick) and Aysa
-- Cloudsinger (64506) attack him, then casts Serpent Sweep (125990), one Lightning Pool and takes off again.
-- Reconstructed: the second landing threshold (25%; the sniff only shows it lies between 28.4% and 23.4%) and the timers
-- of Ji's attacks (taken from two short ground phases).
DELETE FROM `creature_model_info` WHERE `DisplayID`=41369;
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(41369,11.446316,11,0,71586);

UPDATE `creature_template` SET `AIName`='', `ScriptName`='npc_zhao_ren' WHERE `entry`=55786;
UPDATE `creature_template` SET `npcflag`=`npcflag`|16777216, `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=64507;
UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry` IN (64505,64506);

DELETE FROM `waypoint_path` WHERE `PathId`=5578600;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(5578600,1,2,8.49,'Zhao-Ren - Cyclic Flight Path');

DELETE FROM `waypoint_path_node` WHERE `PathId`=5578600;
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(5578600,0,688.19617,4186.408,214.86598,NULL,0),
(5578600,1,682.38196,4176.079,214.51819,NULL,0),
(5578600,2,682.0573,4157.6797,214.09117,NULL,0),
(5578600,3,691.184,4145.19,214.6194,NULL,0),
(5578600,4,709.0799,4137.2173,216.30153,NULL,0),
(5578600,5,734.2969,4134.318,220.84547,NULL,0),
(5578600,6,750.4809,4142.905,222.94606,NULL,0),
(5578600,7,760.1233,4158.6597,223.89026,NULL,0),
(5578600,8,752.1667,4179.3037,222.46095,NULL,0),
(5578600,9,736.6215,4189.5806,220.0907,NULL,0),
(5578600,10,720.88715,4193.512,216.79323,NULL,0),
(5578600,11,704.30035,4195.2725,215.21266,NULL,0);

DELETE FROM `npc_spellclick_spells` WHERE `npc_entry`=64507;
INSERT INTO `npc_spellclick_spells` (`npc_entry`,`spell_id`,`cast_flags`,`user_type`) VALUES
(64507,125961,1,0);

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (64507,64505,64506) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
-- Firework Launcher
(64507,0,0,1,8,0,100,0,125961,0,2700,2700,0,11,125970,0,0,7,0,0,0,'Firework Launcher - On Spellhit ''Overpacked Firework Launcher Ping'' - Cast ''AICast Overpacked Firework'' on Invoker'),
(64507,0,1,0,61,0,100,0,0,0,0,0,0,11,125964,0,0,1,0,0,0,'Firework Launcher - Linked - Cast ''Firework Launcher Inactive'''),
-- Ji Firepaw
(64505,0,0,0,25,0,100,0,0,0,0,0,0,8,0,0,0,1,0,0,0,'Ji Firepaw - On Reset - Set React State Passive'),
(64505,0,1,2,38,0,100,0,1,1,0,0,0,8,2,0,0,1,0,0,0,'Ji Firepaw - On Data 1 1 Set - Set React State Aggressive'),
(64505,0,2,0,61,0,100,0,0,0,0,0,0,49,0,0,0,19,55786,100,0,'Ji Firepaw - Linked - Attack Zhao-Ren'),
(64505,0,3,4,38,0,100,0,2,2,0,0,0,8,0,0,0,1,0,0,0,'Ji Firepaw - On Data 2 2 Set - Set React State Passive'),
(64505,0,4,0,61,0,100,0,0,0,0,0,0,24,0,0,0,1,0,0,0,'Ji Firepaw - Linked - Evade'),
(64505,0,5,0,0,0,100,0,2000,2000,4000,4000,0,11,128630,0,0,2,0,0,0,'Ji Firepaw - In Combat - Cast ''Jab'''),
(64505,0,6,0,0,0,100,0,3500,3500,7000,7000,0,11,128631,0,0,2,0,0,0,'Ji Firepaw - In Combat - Cast ''Blackout Kick'''),
-- Aysa Cloudsinger
(64506,0,0,0,25,0,100,0,0,0,0,0,0,8,0,0,0,1,0,0,0,'Aysa Cloudsinger - On Reset - Set React State Passive'),
(64506,0,1,2,38,0,100,0,1,1,0,0,0,8,2,0,0,1,0,0,0,'Aysa Cloudsinger - On Data 1 1 Set - Set React State Aggressive'),
(64506,0,2,0,61,0,100,0,0,0,0,0,0,49,0,0,0,19,55786,100,0,'Aysa Cloudsinger - Linked - Attack Zhao-Ren'),
(64506,0,3,4,38,0,100,0,2,2,0,0,0,8,0,0,0,1,0,0,0,'Aysa Cloudsinger - On Data 2 2 Set - Set React State Passive'),
(64506,0,4,0,61,0,100,0,0,0,0,0,0,24,0,0,0,1,0,0,0,'Aysa Cloudsinger - Linked - Evade');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=18 AND `SourceGroup`=64507;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (104855,125969);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(18,64507,125961,0,0,47,0,29786,8,0,0,0,0,'','Spellclick only while Quest 29786 is in progress'),
(13,1,104855,0,0,31,0,3,55786,0,0,0,0,'','Overpacked Firework - target Zhao-Ren'),
(13,1,125969,0,0,31,0,3,64507,0,0,0,0,'','Overpacked Firework Launcher Successful Ping - target Firework Launcher');
