-- The Suffering of Shen-zin Su (29791): Shang Xi's Hot Air Balloon could not be boarded and never flew.
-- Retail sniff: clicking the balloon (55918) makes it cast AICast Summon Hot Air Balloon (128815) on the player, who casts
-- Summon Hot Air Balloon (105002): a personal balloon (55649, vehicle 1820) appears on the spot of the first one and
-- Summon Aysa (106636) puts Aysa Cloudsinger (56661) where Aysa stands. The balloon carries Ji Firepaw (56660, seat 2),
-- the Balloon Air Spirit Bunny (65476, seat 3, with Dafeng 65102) and the Balloon Fire Spirit Bunny (65477, seat 4, with
-- Huo 65107). It credits "Board the Hot Air Balloon" (105895), takes the player aboard (82721), then Aysa (106617, seat
-- 1), and 4 s after appearing starts a flight of four splines (44.5 s, 98.9 s, 42.3 s, 29.3 s). At the end of the third
-- it casts Speak to Shen-zin Su Credit (105010); 1.7 s after the fourth it casts Parachute (45472) on the player and
-- Eject Passenger 1 (60603). Ji, Aysa and Shen-zin Su (56676) speak 24 voiced lines on the way; texts and sounds are
-- the broadcast texts named in the sniffed sound packets.
-- Reconstructed: the hearing range of Shen-zin Su's lines (zone), the despawn of the balloon after the ejection.
UPDATE `creature_template` SET `npcflag`=`npcflag`|16777216 WHERE `entry`=55918;
UPDATE `creature_template` SET `VehicleId`=1820, `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=55649;
UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=56662;

DELETE FROM `vehicle_template_accessory` WHERE `entry` IN (55649,65476,65477);
INSERT INTO `vehicle_template_accessory` (`entry`,`accessory_entry`,`seat_id`,`minion`,`description`,`summontype`,`summontimer`,`RideSpellID`) VALUES
(55649,56660,2,1,'Ji Firepaw rides Shang Xi''s Hot Air Balloon',8,0,NULL),
(55649,65476,3,1,'Balloon Air Spirit Bunny rides Shang Xi''s Hot Air Balloon',8,0,NULL),
(55649,65477,4,1,'Balloon Fire Spirit Bunny rides Shang Xi''s Hot Air Balloon',8,0,NULL),
(65476,65102,0,1,'Dafeng rides Balloon Air Spirit Bunny',8,0,NULL),
(65477,65107,0,1,'Huo rides Balloon Fire Spirit Bunny',8,0,NULL);

DELETE FROM `npc_spellclick_spells` WHERE `npc_entry` IN (55918,55649,65476,65477);
INSERT INTO `npc_spellclick_spells` (`npc_entry`,`spell_id`,`cast_flags`,`user_type`) VALUES
(55918,128815,2,0),
(55649,46598,1,0),
(65476,46598,1,0),
(65477,46598,1,0);

DELETE FROM `spell_script_names` WHERE `spell_id` IN (82721,106617) AND `ScriptName`='spell_gen_reverse_cast_target_to_caster_triggered';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(82721,'spell_gen_reverse_cast_target_to_caster_triggered'),
(106617,'spell_gen_reverse_cast_target_to_caster_triggered');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (105002,106636,106617);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=18 AND `SourceGroup`=55918;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,105002,0,0,31,0,3,55918,0,0,0,0,'','Summon Hot Air Balloon - appear at Shang Xi''s Hot Air Balloon'),
(13,1,106636,0,0,31,0,3,56662,0,0,0,0,'','Summon Aysa - appear at Aysa Cloudsinger'),
(13,1,106617,0,0,31,0,3,56661,0,0,0,0,'','Reverse Cast Ride Vehicle, Seat 2 - target Aysa Cloudsinger'),
(18,55918,128815,0,0,47,0,29791,8,0,0,0,0,'','Spellclick only while Quest 29791 is in progress'),
(18,55918,128815,0,0,1,0,105002,1,0,1,0,0,'','Spellclick only without aura Summon Hot Air Balloon');

DELETE FROM `creature_text` WHERE `CreatureID` IN (56660,56661,56676,56662);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(56662,0,0,'Hop in.',12,0,100,0,0,27429,0,55551,0,'Aysa Cloudsinger'),
(56660,0,0,'$p, where''s Master Shang?',12,0,100,6,0,27297,0,55554,0,'Ji Firepaw'),
(56661,0,0,'...Ji, they were in the Wood of Staves.  You know where Master Shang is now.',12,0,100,1,0,27431,0,55555,0,'Aysa Cloudsinger'),
(56660,1,0,'Bah, let a pandaren hope, would you?  I''m going to miss the old man.',12,0,100,1,0,27298,0,55556,0,'Ji Firepaw'),
(56661,1,0,'Ji, be respectful when we speak to Shen-zin Su.',12,0,100,1,0,27432,0,55560,0,'Aysa Cloudsinger'),
(56660,2,0,'When am I not respectful?  You hurt me, Aysa.',12,0,100,6,0,27299,0,55561,0,'Ji Firepaw'),
(56661,2,0,'I might if you embarrass us.',12,0,100,1,0,27433,0,55562,0,'Aysa Cloudsinger'),
(56661,3,0,'Shen-zin Su, we are the descendants of Liu Lang.  We''ve sensed your pain, and we want to help.',12,0,100,1,0,27434,0,55563,0,'Aysa Cloudsinger'),
(56661,4,0,'What ails you Shen-zin Su?  What can we do?',12,0,100,6,0,27435,0,55564,0,'Aysa Cloudsinger'),
(56676,0,0,'I am in pain, but it warms my heart that Liu Lang''s grandchildren have not forgotten me.',12,0,100,0,0,27822,0,55550,2,'Shen-zin Su'),
(56676,1,0,'There is a thorn in my side.  I cannot remove it.',12,0,100,0,0,27823,0,55568,2,'Shen-zin Su'),
(56676,2,0,'The pain is unbearable, and I can no longer swim straight.',12,0,100,0,0,27824,0,55569,2,'Shen-zin Su'),
(56676,3,0,'Please grandchildren, can you remove this thorn?  I cannot do so on my own.',12,0,100,0,0,27825,0,55570,2,'Shen-zin Su'),
(56661,5,0,'Of course, Shen-zin Su!  But your shell is large, and I do not know where this thorn could be.',12,0,100,1,0,27436,0,55571,0,'Aysa Cloudsinger'),
(56676,4,0,'It is in the forest where your feet do not walk.  Continue along the mountains and you will find it.',12,0,100,0,0,27826,0,55572,2,'Shen-zin Su'),
(56661,6,0,'We will find it, and we will remove it.  You have our word!',12,0,100,1,0,27437,0,55573,0,'Aysa Cloudsinger'),
(56676,5,0,'Thank you, grandchildren.',12,0,100,0,0,27827,0,63407,2,'Shen-zin Su'),
(56660,3,0,'A thorn?  And I left my tweezers at home.',12,0,100,6,0,27300,0,55574,0,'Ji Firepaw'),
(56660,4,0,'How could such a thing cause pain to something so large?',12,0,100,6,0,27301,0,55575,0,'Ji Firepaw'),
(56661,7,0,'We''ll know soon enough.',12,0,100,1,0,27438,0,55576,0,'Aysa Cloudsinger'),
(56660,5,0,'Are you seeing what I''m seeing?!  Is that a boat?!',12,0,100,5,0,27302,0,55577,0,'Ji Firepaw'),
(56661,8,0,'It is a boat... a whole airship!  That''s a bigger thorn than I was expecting.',12,0,100,1,0,27439,0,55578,0,'Aysa Cloudsinger'),
(56660,6,0,'And those aren''t pandaren down there.  They''ve got no fur.',12,0,100,1,0,27303,0,55579,0,'Ji Firepaw'),
(56661,9,0,'Someone has crashed into our island.  Removing this thorn may be more complicated than we thought.',12,0,100,1,0,27440,0,55581,0,'Aysa Cloudsinger'),
(56661,10,0,'We should let Elder Shaopai know and then plan our next move.',12,0,100,1,0,27441,0,55582,0,'Aysa Cloudsinger');

DELETE FROM `waypoint_path` WHERE `PathId` IN (5564901,5564902,5564903,5564904);
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(5564901,1,2,7.405,'Shang Xi''s Hot Air Balloon - Flight Part 1'),
(5564902,1,2,8.107,'Shang Xi''s Hot Air Balloon - Flight Part 2'),
(5564903,1,2,26.818,'Shang Xi''s Hot Air Balloon - Flight Part 3'),
(5564904,1,2,32.181,'Shang Xi''s Hot Air Balloon - Flight Part 4');

DELETE FROM `waypoint_path_node` WHERE `PathId` IN (5564901,5564902,5564903,5564904);
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(5564901,0,934.23956,4571.0444,233.65158,NULL,0),
(5564901,1,1015.7153,4604.329,216.54951,NULL,0),
(5564901,2,1056.4479,4658.655,187.73737,NULL,0),
(5564901,3,1081.4185,4796.375,157.66225,NULL,0),
(5564902,0,1091.849,4926.616,137.92683,NULL,0),
(5564902,1,1026.3281,5137.097,138.05545,NULL,0),
(5564902,2,818.2934,5216.31,134.63963,NULL,0),
(5564902,3,621.7153,5132.5566,142.15,NULL,0),
(5564903,0,547.2552,5035.9062,130.49385,NULL,0),
(5564903,1,440.75174,4867.261,117.57952,NULL,0),
(5564903,2,403.52084,4650.163,81.13639,NULL,0),
(5564903,3,341.30383,4475.935,75.50136,NULL,0),
(5564903,4,222.5573,4369.2725,93.21405,NULL,0),
(5564903,5,164.75868,4297.126,112.24255,NULL,0),
(5564903,6,131.75174,4156.7075,124.63768,NULL,0),
(5564904,0,123.95139,4109.0522,124.63768,NULL,0),
(5564904,1,112.04688,3931.9045,128.3417,NULL,0),
(5564904,2,218.5,3824.769,137.57524,NULL,0),
(5564904,3,388.9236,3765.605,159.46547,NULL,0),
(5564904,4,596.57117,3689.2534,183.04228,NULL,0),
(5564904,5,745.1858,3664.5322,194.04964,NULL,0);

DELETE FROM `smart_scripts` WHERE (`entryorguid` IN (55918,55649,56662) AND `source_type`=0) OR (`entryorguid` IN (5564900,5564905) AND `source_type`=9);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(56662,0,0,0,19,0,100,0,29791,0,0,0,0,1,0,0,1,7,0,0,0,'Aysa Cloudsinger - On Quest ''The Suffering of Shen-zin Su'' Accepted - Talk 0'),
(55649,0,0,1,54,0,100,0,0,0,0,0,0,60,1,0,0,1,0,0,0,'Shang Xi''s Hot Air Balloon - On Just Summoned - Disable Gravity'),
(55649,0,1,0,61,0,100,0,0,0,0,0,0,80,5564900,2,0,1,0,0,0,'Shang Xi''s Hot Air Balloon - Linked - Run Script'),
(55649,0,2,0,58,0,100,0,0,5564901,0,0,0,53,1,5564902,0,1,0,0,0,'Shang Xi''s Hot Air Balloon - On Flight Part 1 Ended - Start Flight Part 2'),
(55649,0,3,0,58,0,100,0,0,5564902,0,0,0,53,1,5564903,0,1,0,0,0,'Shang Xi''s Hot Air Balloon - On Flight Part 2 Ended - Start Flight Part 3'),
(55649,0,4,5,58,0,100,0,0,5564903,0,0,0,11,105010,0,0,23,0,0,0,'Shang Xi''s Hot Air Balloon - On Flight Part 3 Ended - Cast ''Speak to Shen-zin Su Credit'' on Summoner'),
(55649,0,5,0,61,0,100,0,0,0,0,0,0,53,1,5564904,0,1,0,0,0,'Shang Xi''s Hot Air Balloon - Linked - Start Flight Part 4'),
(55649,0,6,0,58,0,100,0,0,5564904,0,0,0,80,5564905,2,0,1,0,0,0,'Shang Xi''s Hot Air Balloon - On Flight Part 4 Ended - Run Script'),
(5564900,9,0,0,0,0,100,0,800,800,0,0,0,11,105895,0,0,23,0,0,0,'Shang Xi''s Hot Air Balloon - Script - Cast ''Hot Air Balloon Credit'' on Summoner'),
(5564900,9,1,0,0,0,100,0,0,0,0,0,0,11,82721,0,0,1,0,0,0,'Shang Xi''s Hot Air Balloon - Script - Cast ''Reverse Cast Ride Vehicle (HC) on Demon Creator'''),
(5564900,9,2,0,0,0,100,0,1620,1620,0,0,0,11,106617,0,0,1,0,0,0,'Shang Xi''s Hot Air Balloon - Script - Cast ''Reverse Cast Ride Vehicle, Seat 2'''),
(5564900,9,3,0,0,0,100,0,1618,1618,0,0,0,1,0,0,0,29,4,0,0,'Shang Xi''s Hot Air Balloon - Script - Ji Firepaw Talk 0'),
(5564900,9,4,0,0,0,100,0,0,0,0,0,0,53,1,5564901,0,1,0,0,0,'Shang Xi''s Hot Air Balloon - Script - Start Flight Part 1'),
(5564900,9,5,0,0,0,100,0,3232,3232,0,0,0,1,0,0,0,29,2,0,0,'Shang Xi''s Hot Air Balloon - Script - Aysa Cloudsinger Talk 0'),
(5564900,9,6,0,0,0,100,0,6481,6481,0,0,0,1,1,0,0,29,4,0,0,'Shang Xi''s Hot Air Balloon - Script - Ji Firepaw Talk 1'),
(5564900,9,7,0,0,0,100,0,10529,10529,0,0,0,1,1,0,0,29,2,0,0,'Shang Xi''s Hot Air Balloon - Script - Aysa Cloudsinger Talk 1'),
(5564900,9,8,0,0,0,100,0,5677,5677,0,0,0,1,2,0,0,29,4,0,0,'Shang Xi''s Hot Air Balloon - Script - Ji Firepaw Talk 2'),
(5564900,9,9,0,0,0,100,0,5648,5648,0,0,0,1,2,0,0,29,2,0,0,'Shang Xi''s Hot Air Balloon - Script - Aysa Cloudsinger Talk 2'),
(5564900,9,10,0,0,0,100,0,12522,12522,0,0,0,1,3,0,0,29,2,0,0,'Shang Xi''s Hot Air Balloon - Script - Aysa Cloudsinger Talk 3'),
(5564900,9,11,0,0,0,100,0,7680,7680,0,0,0,1,4,0,0,29,2,0,0,'Shang Xi''s Hot Air Balloon - Script - Aysa Cloudsinger Talk 4'),
(5564900,9,12,0,0,0,100,0,5664,5664,0,0,0,1,0,0,0,10,451717,56676,0,'Shang Xi''s Hot Air Balloon - Script - Shen-zin Su Talk 0'),
(5564900,9,13,0,0,0,100,0,13709,13709,0,0,0,1,1,0,0,10,451717,56676,0,'Shang Xi''s Hot Air Balloon - Script - Shen-zin Su Talk 1'),
(5564900,9,14,0,0,0,100,0,13758,13758,0,0,0,1,2,0,0,10,451717,56676,0,'Shang Xi''s Hot Air Balloon - Script - Shen-zin Su Talk 2'),
(5564900,9,15,0,0,0,100,0,13725,13725,0,0,0,1,3,0,0,10,451717,56676,0,'Shang Xi''s Hot Air Balloon - Script - Shen-zin Su Talk 3'),
(5564900,9,16,0,0,0,100,0,15354,15354,0,0,0,1,5,0,0,29,2,0,0,'Shang Xi''s Hot Air Balloon - Script - Aysa Cloudsinger Talk 5'),
(5564900,9,17,0,0,0,100,0,6490,6490,0,0,0,1,4,0,0,10,451717,56676,0,'Shang Xi''s Hot Air Balloon - Script - Shen-zin Su Talk 4'),
(5564900,9,18,0,0,0,100,0,15385,15385,0,0,0,1,6,0,0,29,2,0,0,'Shang Xi''s Hot Air Balloon - Script - Aysa Cloudsinger Talk 6'),
(5564900,9,19,0,0,0,100,0,6467,6467,0,0,0,1,5,0,0,10,451717,56676,0,'Shang Xi''s Hot Air Balloon - Script - Shen-zin Su Talk 5'),
(5564900,9,20,0,0,0,100,0,6070,6070,0,0,0,1,3,0,0,29,4,0,0,'Shang Xi''s Hot Air Balloon - Script - Ji Firepaw Talk 3'),
(5564900,9,21,0,0,0,100,0,6453,6453,0,0,0,1,4,0,0,29,4,0,0,'Shang Xi''s Hot Air Balloon - Script - Ji Firepaw Talk 4'),
(5564900,9,22,0,0,0,100,0,6477,6477,0,0,0,1,7,0,0,29,2,0,0,'Shang Xi''s Hot Air Balloon - Script - Aysa Cloudsinger Talk 7'),
(5564900,9,23,0,0,0,100,0,14565,14565,0,0,0,1,5,0,0,29,4,0,0,'Shang Xi''s Hot Air Balloon - Script - Ji Firepaw Talk 5'),
(5564900,9,24,0,0,0,100,0,6464,6464,0,0,0,1,8,0,0,29,2,0,0,'Shang Xi''s Hot Air Balloon - Script - Aysa Cloudsinger Talk 8'),
(5564900,9,25,0,0,0,100,0,7281,7281,0,0,0,1,6,0,0,29,4,0,0,'Shang Xi''s Hot Air Balloon - Script - Ji Firepaw Talk 6'),
(5564900,9,26,0,0,0,100,0,7274,7274,0,0,0,1,9,0,0,29,2,0,0,'Shang Xi''s Hot Air Balloon - Script - Aysa Cloudsinger Talk 9'),
(5564900,9,27,0,0,0,100,0,6486,6486,0,0,0,1,10,0,0,29,2,0,0,'Shang Xi''s Hot Air Balloon - Script - Aysa Cloudsinger Talk 10'),
(5564905,9,0,0,0,0,100,0,1700,1700,0,0,0,11,45472,0,0,23,0,0,0,'Shang Xi''s Hot Air Balloon - Script - Cast ''Parachute'' on Summoner'),
(5564905,9,1,0,0,0,100,0,0,0,0,0,0,28,105002,0,0,23,0,0,0,'Shang Xi''s Hot Air Balloon - Script - Remove Aura ''Summon Hot Air Balloon'' from Summoner'),
(5564905,9,2,0,0,0,100,0,0,0,0,0,0,11,60603,0,0,1,0,0,0,'Shang Xi''s Hot Air Balloon - Script - Cast ''Eject Passenger 1'''),
(5564905,9,3,0,0,0,100,0,2000,2000,0,0,0,41,0,0,0,29,2,0,0,'Shang Xi''s Hot Air Balloon - Script - Despawn Aysa Cloudsinger'),
(5564905,9,4,0,0,0,100,0,0,0,0,0,0,41,0,0,0,1,0,0,0,'Shang Xi''s Hot Air Balloon - Script - Despawn');
