-- Kezan (map 648): fixes from a retail sniff (12.1.7.71586) of a whole goblin run, Taking Care of Business to Life
-- Savings. Every line is the 7.3.5 broadcast text of the same words; phases are the 7.3.5 client phase groups.

-- 1. Chapter 1 (phase 378) ends with The New You: retail swaps 378 for 379 when 14109 is rewarded. 378 stayed until
--    Life of the Party, so both chapters showed at once.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=26 AND `SourceGroup`=378 AND `SourceEntry`=4737 AND `ConditionTypeOrReference`=8
    AND `ConditionValue1` IN (14109, 14110);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`,
`ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`,
`ErrorTextId`, `ScriptName`, `Comment`) VALUES
(26, 378, 4737, 0, 0, 8, 0, 14109, 0, 0, '', 1, 0, 0, '', 'Kezan - Chapter 1 - The New You (male) not rewarded'),
(26, 378, 4737, 0, 0, 8, 0, 14110, 0, 0, '', 1, 0, 0, '', 'Kezan - Chapter 1 - The New You (female) not rewarded');

-- 2. Spawns the retail sniff keeps visible across a phase change are in both phases. Each gets the 7.3.5 phase group
--    of exactly the phases it was seen in; the copies that stood in for the other phases go.
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=557 WHERE `guid` IN (251608, 251610); -- phases 378-381
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=558 WHERE `guid` IN (251612, 251676, 251738, 251739); -- phases 378-384
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=559 WHERE `guid` IN (251718); -- phases 378-382
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=562 WHERE `guid` IN (1520011); -- phases 378-379
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=563 WHERE `guid` IN (252769, 252770, 252773, 252774, 252776, 252780, 252782, 252783, 252787, 252792, 252796, 252798, 252800, 252802, 252805); -- phases 382-384
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=565 WHERE `guid` IN (44000333, 44000334); -- phases 379-382
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=568 WHERE `guid` IN (44000249); -- phases 380-382
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=569 WHERE `guid` IN (252662, 252663, 252665, 252678, 252683, 252686, 252693, 252695, 252707, 252733, 252739); -- phases 381-383
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=570 WHERE `guid` IN (252664, 252666, 252668, 252669, 252670, 252676, 252680, 252687, 252689, 252691, 252697, 252700, 252704, 252705, 252710, 252711, 252713, 252714, 252715, 252734, 252735, 252748, 252751, 252757, 252758, 252764, 252766, 44000362); -- phases 381-384
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=571 WHERE `guid` IN (252828, 44000253); -- phases 383-384
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=573 WHERE `guid` IN (252256); -- phases 379, 381, 382
UPDATE `gameobject` SET `PhaseId`=0, `PhaseGroup`=558 WHERE `guid` IN (222429, 222443, 222444, 222447, 222501, 222502, 222504, 222506); -- phases 378-384
UPDATE `gameobject` SET `PhaseId`=0, `PhaseGroup`=561 WHERE `guid` IN (222500); -- phases 378-383
UPDATE `gameobject` SET `PhaseId`=0, `PhaseGroup`=563 WHERE `guid` IN (222667, 222673, 222674, 222683, 222684, 222685, 222686, 222687, 222688, 222691, 222692, 222693, 222694, 222695, 222696, 222697, 222698, 222699, 222700, 222701, 222702, 222703, 222704, 222705, 222706, 222707, 222708, 222709, 222710, 222711, 222712, 222713, 222714, 222726, 222727, 222749, 222754, 222758, 222759, 222760, 222761, 222768, 222771, 222772, 222773, 222775, 222777, 222779, 222781, 44000121, 44000133); -- phases 382-384
UPDATE `gameobject` SET `PhaseId`=0, `PhaseGroup`=564 WHERE `guid` IN (222672); -- phases 382-383
UPDATE `gameobject` SET `PhaseId`=0, `PhaseGroup`=567 WHERE `guid` IN (222648); -- phases 380-381
UPDATE `gameobject` SET `PhaseId`=0, `PhaseGroup`=571 WHERE `guid` IN (222716); -- phases 383-384
UPDATE `gameobject` SET `PhaseId`=0, `PhaseGroup`=572 WHERE `guid` IN (222441, 222445); -- phases 378, 379, 381
UPDATE `gameobject` SET `PhaseId`=0, `PhaseGroup`=573 WHERE `guid` IN (222628); -- phases 379, 381, 382
UPDATE `gameobject` SET `PhaseId`=0, `PhaseGroup`=574 WHERE `guid` IN (222446, 222494, 222495, 222498, 222499); -- phases 378, 379, 381-384
DELETE FROM `creature` WHERE `guid` IN (252771, 44000252);
DELETE FROM `creature_addon` WHERE `guid` IN (252771, 44000252);
DELETE FROM `gameobject` WHERE `guid` IN (222750, 222767, 44000116, 44000117, 44000118, 44000119, 44000120, 44000122, 44000123, 44000124, 44000125, 44000126, 44000127, 44000128, 44000129, 44000130, 44000131, 44000132);
DELETE FROM `gameobject_addon` WHERE `guid` IN (222750, 222767, 44000116, 44000117, 44000118, 44000119, 44000120, 44000122, 44000123, 44000124, 44000125, 44000126, 44000127, 44000128, 44000129, 44000130, 44000131, 44000132);

-- 3. Spawns the sniff shows and the database lacks
DELETE FROM `creature` WHERE `guid` BETWEEN 44001312 AND 44001321;
DELETE FROM `creature_addon` WHERE `guid` BETWEEN 44001312 AND 44001321;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(44001312,35200,648,4737,4765,'0',0,380,0,-1,0,0,-8361.8418,1345.3496,99.4367,2.7229,120,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),
(44001313,35200,648,4737,4765,'0',0,380,0,-1,0,0,-8358.168,1346.3616,98.1925,2.6246,120,10,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),
(44001314,35200,648,4737,4765,'0',0,380,0,-1,0,0,-8344.4727,1341.0538,89.411,2.8449,120,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),
(44001315,35200,648,4737,4765,'0',0,380,0,-1,0,0,-8386.8076,1346.8423,102.0919,3.5694,120,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),
(44001316,35200,648,4737,4765,'0',0,380,0,-1,0,0,-8383.8232,1346.295,102.0383,3.3509,120,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),
(44001317,48721,648,4737,4765,'0',0,379,0,-1,0,0,-8455.2207,1374.3195,102.1086,3.8572,120,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),
(44001318,48721,648,4737,4765,'0',0,379,0,-1,0,0,-8444.2725,1334.1007,102.2442,3.194,120,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),
(44001319,35186,648,4737,4765,'0',0,379,0,-1,0,0,-8508.0781,1327.757,101.78,3.8048,120,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),
(44001320,35613,648,4737,4767,'0',0,383,0,-1,0,0,-8034.2979,1879.2181,52.528,6.2041,120,10,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),
(44001321,49772,648,4737,4822,'0',0,383,0,-1,0,0,-8336.6045,1458.7614,46.9664,0.9055,120,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(44001312,0,0,0,0,0,0,1,0,0,0,0,0,0,''),
(44001313,0,25871,0,0,0,0,1,0,416,0,0,0,0,''),
(44001314,0,0,0,0,0,0,1,0,333,0,0,0,0,''),
(44001315,0,25871,0,0,0,0,1,0,416,0,0,0,0,''),
(44001316,0,0,0,0,0,0,1,0,333,0,0,0,0,''),
(44001317,0,0,0,0,0,0,1,0,0,0,0,0,0,'89842'),
(44001318,0,0,0,0,0,0,1,0,0,0,0,0,0,'89842'),
(44001319,0,0,0,0,0,0,1,0,0,0,0,0,0,'46957 55664 75044');

-- The Kaja'Cola Balloon of chapters 1-6 floats over the KTC headquarters, not over the Pipe
UPDATE `creature` SET `areaId`=4765, `PhaseId`=0, `PhaseGroup`=561, `position_x`=-8323.263, `position_y`=1244.9204, `position_z`=193.101,
    `orientation`=6.0879 WHERE `guid`=251576;

-- Trade Prince Gallywix tours Kezan in chapter 1. His spawn was in phase 169 (Lost Isles), so it never showed.
-- Retail drives him on a long route the sniff saw only in pieces; he keeps the random movement of his spawn.
UPDATE `creature` SET `PhaseId`=378, `PhaseGroup`=0 WHERE `guid`=251597;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=35222 AND `ScriptName`='';

-- 4. Texts. The old Dampwick, Brute Enforcer, Slinky, Claims Adjuster and balloon lines were garbled translations
--    without broadcast text (the balloon had partygoer lines).
DELETE FROM `creature_text` WHERE `CreatureID` IN (37804) OR (`CreatureID`=34872 AND `GroupID` BETWEEN 0 AND 5)
    OR (`CreatureID`=34693 AND `GroupID`=0)
    OR (`CreatureID`=34957 AND `GroupID`=1)
    OR (`CreatureID`=34958 AND `GroupID`=1)
    OR (`CreatureID`=34959 AND `GroupID`=1)
    OR (`CreatureID`=35075 AND `GroupID`=0)
    OR (`CreatureID`=35075 AND `GroupID`=1)
    OR (`CreatureID`=35075 AND `GroupID`=2)
    OR (`CreatureID`=35075 AND `GroupID`=3)
    OR (`CreatureID`=35075 AND `GroupID`=4)
    OR (`CreatureID`=35075 AND `GroupID`=5)
    OR (`CreatureID`=35075 AND `GroupID`=6)
    OR (`CreatureID`=35075 AND `GroupID`=7)
    OR (`CreatureID`=35222 AND `GroupID`=0)
    OR (`CreatureID`=35222 AND `GroupID`=1)
    OR (`CreatureID`=35304 AND `GroupID`=0)
    OR (`CreatureID`=37179 AND `GroupID`=0)
    OR (`CreatureID`=37602 AND `GroupID`=0)
    OR (`CreatureID`=48494 AND `GroupID`=22)
    OR (`CreatureID`=48494 AND `GroupID`=23)
    OR (`CreatureID`=48494 AND `GroupID`=24)
    OR (`CreatureID`=48494 AND `GroupID`=25)
    OR (`CreatureID`=48494 AND `GroupID`=26)
    OR (`CreatureID`=48494 AND `GroupID`=27)
    OR (`CreatureID`=48494 AND `GroupID`=28)
    OR (`CreatureID`=48494 AND `GroupID`=29)
    OR (`CreatureID`=48496 AND `GroupID`=15)
    OR (`CreatureID`=48496 AND `GroupID`=16)
    OR (`CreatureID`=48496 AND `GroupID`=17)
    OR (`CreatureID`=48496 AND `GroupID`=18)
    OR (`CreatureID`=48496 AND `GroupID`=19)
    OR (`CreatureID`=48496 AND `GroupID`=20)
    OR (`CreatureID`=48496 AND `GroupID`=21)
    OR (`CreatureID`=48496 AND `GroupID`=22);
DELETE FROM `creature_text` WHERE (`CreatureID`=34692 AND `GroupID`=0 AND `ID`=3) OR (`CreatureID`=34692 AND `GroupID`=0 AND `ID`=4) OR (`CreatureID`=35120 AND `GroupID`=1 AND `ID`=1) OR (`CreatureID`=34695 AND `GroupID`=0 AND `ID`=1) OR (`CreatureID`=34695 AND `GroupID`=0 AND `ID`=2) OR (`CreatureID`=35294 AND `GroupID`=0 AND `ID`=4);
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `SoundPlayType`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(34872, 0, 0, 'Always nice to get a gift hand delivered by the second-in-command. I''ll unwrap this right now!', 12, 0, 100, 0, 0, 0, 0, 43949, 0, 'Foreman Dampwick - Taking Care of Business rewarded'),
(34872, 1, 0, 'OUCH!', 14, 0, 100, 0, 0, 0, 0, 43950, 0, 'Foreman Dampwick - after line 0'),
(34872, 2, 0, 'Okay, okay! I got the message!', 12, 0, 100, 0, 0, 0, 0, 43952, 0, 'Foreman Dampwick - after line 1'),
(34872, 3, 0, 'Boss, tell Sassy that I''ll get her more Kaja''Cola just as soon as production resumes.', 12, 0, 100, 0, 0, 0, 0, 49017, 0, 'Foreman Dampwick - KajaCola accepted'),
(34872, 4, 0, 'I can''t believe the nerve of those trolls. Rebelling after all that I''ve done for them!', 12, 0, 100, 0, 0, 0, 0, 49038, 0, 'Foreman Dampwick - Liberate the Kajamite accepted'),
(35304, 0, 0, 'Hey deres, boss.', 12, 0, 100, 0, 0, 0, 0, 40213, 0, 'Brute Enforcer - idle'),
(35304, 0, 1, 'Yous be careful. Trolls bad!', 12, 0, 100, 0, 0, 0, 0, 40214, 0, 'Brute Enforcer - idle'),
(35304, 0, 2, 'Why we not gets no Kaja''Cola? We wants to have ideas!', 12, 0, 100, 0, 0, 0, 0, 40215, 0, 'Brute Enforcer - idle'),
(35304, 0, 3, 'We watch dem trolls real good!', 12, 0, 100, 0, 0, 0, 0, 40216, 0, 'Brute Enforcer - idle'),
(35304, 0, 4, 'Trolls been saying stuff, boss.', 12, 0, 100, 0, 0, 0, 0, 40217, 0, 'Brute Enforcer - idle'),
(35304, 0, 5, 'You wants us go bash bad trolls?', 12, 0, 100, 0, 0, 0, 0, 40218, 0, 'Brute Enforcer - idle'),
(35304, 0, 6, 'Dem trolls wanna fight?', 12, 0, 100, 0, 0, 0, 0, 40219, 0, 'Brute Enforcer - idle'),
(35304, 0, 7, 'How kaja''mite rock made into Kaja''Cola?', 12, 0, 100, 0, 0, 0, 0, 40220, 0, 'Brute Enforcer - idle'),
(34693, 0, 0, 'I''ll set the cap to auto-activate once you''re at the villa. Just make sure you avoid those pigs!', 12, 0, 100, 0, 0, 0, 0, 49035, 0, 'Slinky Sharpshiv - Waltz Right In accepted'),
(37602, 0, 0, 'Another faulty electrical-gas-flammable bed-fireworks accident?!', 14, 0, 100, 0, 0, 0, 0, 37203, 0, 'Claims Adjuster - 447 complete'),
(37804, 0, 0, 'Drink Kaja''Cola!', 14, 0, 100, 0, 0, 0, 0, 37401, 0, 'KajaCola Balloon - advert'),
(37804, 0, 1, 'All new Kaja''Cola! Now with 100 percent more ideas!', 14, 0, 100, 0, 0, 0, 0, 37402, 0, 'KajaCola Balloon - advert'),
(37804, 0, 2, 'Take the Kaja''Cola Taste Test Challenge!', 14, 0, 100, 0, 0, 0, 0, 37403, 0, 'KajaCola Balloon - advert'),
(37804, 0, 3, 'Kaja''Cola! It gives you IDEAS!', 14, 0, 100, 0, 0, 0, 0, 37404, 0, 'KajaCola Balloon - advert'),
(37804, 0, 4, 'Kaja''Cola! Jinxy the Weasel says, Drink it... or else!', 14, 0, 100, 0, 0, 0, 0, 37405, 0, 'KajaCola Balloon - advert'),
(37804, 0, 5, 'Kaja''Cola is a proud sponsor of the Bilgewater Buccaneers!', 14, 0, 100, 0, 0, 0, 0, 37406, 0, 'KajaCola Balloon - advert'),
(37804, 0, 6, 'Kaja''Cola! When your tinkering has to be second to none!', 14, 0, 100, 0, 0, 0, 0, 37407, 0, 'KajaCola Balloon - advert'),
(37804, 0, 7, 'Enjoy the refreshingly intelligent taste of all new Kaja''Cola!', 14, 0, 100, 0, 0, 0, 0, 37408, 0, 'KajaCola Balloon - advert'),
(35075, 0, 0, 'My neck! I''m gonna sue!', 14, 0, 100, 0, 0, 0, 0, 35313, 0, 'Kezan Citizen - hit by the Hot Rod'),
(35075, 1, 0, 'I''ll get you, $n!', 14, 0, 100, 0, 0, 0, 0, 35314, 0, 'Kezan Citizen - hit by the Hot Rod'),
(35075, 2, 0, 'The Trade Prince will hear about this, $n!', 14, 0, 100, 0, 0, 0, 0, 35316, 0, 'Kezan Citizen - hit by the Hot Rod'),
(35075, 3, 0, 'Learn how to drive you maniac!', 14, 0, 100, 0, 0, 0, 0, 35311, 0, 'Kezan Citizen - hit by the Hot Rod'),
(35075, 4, 0, 'Watch where you''re going!', 14, 0, 100, 0, 0, 0, 0, 35310, 0, 'Kezan Citizen - hit by the Hot Rod'),
(35075, 5, 0, 'You''re a public nuisance, $n!', 14, 0, 100, 0, 0, 0, 0, 35315, 0, 'Kezan Citizen - hit by the Hot Rod'),
(35075, 6, 0, 'You''re gonna hear from my lawyer!', 14, 0, 100, 0, 0, 0, 0, 35309, 0, 'Kezan Citizen - hit by the Hot Rod'),
(35075, 7, 0, 'Ouch!', 14, 0, 100, 0, 0, 0, 0, 35312, 0, 'Kezan Citizen - hit by the Hot Rod'),
(35222, 0, 0, 'What''s this I hear about a party? I wasn''t invited!', 14, 0, 100, 0, 0, 0, 0, 37240, 0, 'Trade Prince Gallywix - touring Kezan (chapter 1)'),
(35222, 0, 1, 'You''re all lazy! Get back to work. Especially you, $n!', 14, 0, 100, 0, 0, 0, 0, 37241, 0, 'Trade Prince Gallywix - touring Kezan (chapter 1)'),
(35222, 0, 2, 'It''s demotions for everyone if the Sharks beat the Buccaneers!', 14, 0, 100, 0, 0, 0, 0, 37242, 0, 'Trade Prince Gallywix - touring Kezan (chapter 1)'),
(35222, 0, 3, 'Is that you, $n? What are you doing away from headquarters? Get back to work!', 14, 0, 100, 0, 0, 0, 0, 37243, 0, 'Trade Prince Gallywix - touring Kezan (chapter 1)'),
(35222, 0, 4, 'All hail the greatest trade prince on Azeroth... me!', 14, 0, 100, 0, 0, 0, 0, 37244, 0, 'Trade Prince Gallywix - touring Kezan (chapter 1)'),
(35222, 0, 5, 'Thank you for your hard work and dedication. Unpaid overtime is approved for all!', 14, 0, 100, 0, 0, 0, 0, 37245, 0, 'Trade Prince Gallywix - touring Kezan (chapter 1)'),
(35222, 0, 6, 'Drink Kaja''Cola!', 14, 0, 100, 0, 0, 0, 0, 37246, 0, 'Trade Prince Gallywix - touring Kezan (chapter 1)'),
(35222, 0, 7, 'I''m beginning to regret promoting you, $n!', 14, 0, 100, 0, 0, 0, 0, 37247, 0, 'Trade Prince Gallywix - touring Kezan (chapter 1)'),
(35222, 1, 0, 'You brutes make sure that my number one executive doesn''t get anywhere near the villa.', 14, 0, 100, 0, 0, 0, 0, 35917, 0, 'Trade Prince Gallywix - at the villa (chapter 6)'),
(37179, 0, 0, 'Throw your Footbombs at those Steamwheedle Sharks!', 42, 0, 100, 0, 0, 0, 0, 36985, 0, 'Bilgewater Buccaneer - boarded (Necessary Roughness)'),
(34957, 1, 0, 'Go for the face! Go for the face!', 12, 0, 100, 0, 0, 0, 0, 35385, 0, 'Ace - fights a deadbeat'),
(34957, 1, 1, 'Is this the deadbeat?', 12, 0, 100, 0, 0, 0, 0, 35386, 0, 'Ace - fights a deadbeat'),
(34957, 1, 2, 'Get ''em!', 12, 0, 100, 0, 0, 0, 0, 35387, 0, 'Ace - fights a deadbeat'),
(34957, 1, 3, 'I never liked you anyway!', 12, 0, 100, 0, 0, 0, 0, 35388, 0, 'Ace - fights a deadbeat'),
(34957, 1, 4, 'It''s payback time!', 12, 0, 100, 0, 0, 0, 0, 35389, 0, 'Ace - fights a deadbeat'),
(34957, 1, 5, 'You do NOT mess with us!', 12, 0, 100, 0, 0, 0, 0, 35390, 0, 'Ace - fights a deadbeat'),
(34957, 1, 6, 'You lookin'' at me?', 12, 0, 100, 0, 0, 0, 0, 35391, 0, 'Ace - fights a deadbeat'),
(34957, 1, 7, 'I been waitin'' all day for this!', 12, 0, 100, 0, 0, 0, 0, 35392, 0, 'Ace - fights a deadbeat'),
(34958, 1, 0, 'Go for the face! Go for the face!', 12, 0, 100, 0, 0, 0, 0, 35385, 0, 'Gobber - fights a deadbeat'),
(34958, 1, 1, 'Is this the deadbeat?', 12, 0, 100, 0, 0, 0, 0, 35386, 0, 'Gobber - fights a deadbeat'),
(34958, 1, 2, 'Get ''em!', 12, 0, 100, 0, 0, 0, 0, 35387, 0, 'Gobber - fights a deadbeat'),
(34958, 1, 3, 'I never liked you anyway!', 12, 0, 100, 0, 0, 0, 0, 35388, 0, 'Gobber - fights a deadbeat'),
(34958, 1, 4, 'It''s payback time!', 12, 0, 100, 0, 0, 0, 0, 35389, 0, 'Gobber - fights a deadbeat'),
(34958, 1, 5, 'You do NOT mess with us!', 12, 0, 100, 0, 0, 0, 0, 35390, 0, 'Gobber - fights a deadbeat'),
(34958, 1, 6, 'You lookin'' at me?', 12, 0, 100, 0, 0, 0, 0, 35391, 0, 'Gobber - fights a deadbeat'),
(34958, 1, 7, 'I been waitin'' all day for this!', 12, 0, 100, 0, 0, 0, 0, 35392, 0, 'Gobber - fights a deadbeat'),
(34959, 1, 0, 'Go for the face! Go for the face!', 12, 0, 100, 0, 0, 0, 0, 35385, 0, 'Izzy - fights a deadbeat'),
(34959, 1, 1, 'Is this the deadbeat?', 12, 0, 100, 0, 0, 0, 0, 35386, 0, 'Izzy - fights a deadbeat'),
(34959, 1, 2, 'Get ''em!', 12, 0, 100, 0, 0, 0, 0, 35387, 0, 'Izzy - fights a deadbeat'),
(34959, 1, 3, 'I never liked you anyway!', 12, 0, 100, 0, 0, 0, 0, 35388, 0, 'Izzy - fights a deadbeat'),
(34959, 1, 4, 'It''s payback time!', 12, 0, 100, 0, 0, 0, 0, 35389, 0, 'Izzy - fights a deadbeat'),
(34959, 1, 5, 'You do NOT mess with us!', 12, 0, 100, 0, 0, 0, 0, 35390, 0, 'Izzy - fights a deadbeat'),
(34959, 1, 6, 'You lookin'' at me?', 12, 0, 100, 0, 0, 0, 0, 35391, 0, 'Izzy - fights a deadbeat'),
(34959, 1, 7, 'I been waitin'' all day for this!', 12, 0, 100, 0, 0, 0, 0, 35392, 0, 'Izzy - fights a deadbeat'),
(48494, 22, 0, 'We have to get off the island! Quick, Greely, grab the schematics! And my toothbrush!', 14, 0, 100, 0, 0, 0, 0, 49232, 0, 'Hobart Grapplehammer - packing up (chapters 2-5)'),
(48496, 15, 0, 'I''m on it, doctor. Schematics, check. Toothbrush, check.', 12, 0, 100, 0, 0, 0, 0, 49241, 0, 'Assistant Greely - answers Hobart (chapters 2-5)'),
(48494, 23, 0, 'Get everything packed! We have to find a way off of Kezan! We''ll jump into the closest Town-In-A-Box! They''ll load it on the Trade Prince''s yacht.', 14, 0, 100, 0, 0, 0, 0, 49233, 0, 'Hobart Grapplehammer - packing up (chapters 2-5)'),
(48496, 16, 0, 'I will, I will. But, Hobart, you have to calm down. Your blood pressure! You''re turning deep green!', 12, 0, 100, 0, 0, 0, 0, 49242, 0, 'Assistant Greely - answers Hobart (chapters 2-5)'),
(48494, 24, 0, 'Whatever you do, don''t let me forget my Ingenious Cap of Mook Foolery!', 14, 0, 100, 0, 0, 0, 0, 49234, 0, 'Hobart Grapplehammer - packing up (chapters 2-5)'),
(48496, 17, 0, 'Hmm, I know I saw it around here somewhere, but are you sure? That thing turns the user into a brute instead of projecting an image of one about fifty percent of the time. And then they explode!', 12, 0, 100, 0, 0, 0, 0, 49243, 0, 'Assistant Greely - answers Hobart (chapters 2-5)'),
(48494, 25, 0, 'Deathwing?! The Cataclysm?! We''re doomed!! We have to get off of Kezan before Mount Kajaro blows for good!!!', 14, 0, 100, 0, 0, 0, 0, 49235, 0, 'Hobart Grapplehammer - packing up (chapters 2-5)'),
(48496, 18, 0, 'You''re going to blow if you don''t calm down! Don''t you think it was a little bit convenient? The dragon flying over right as the winning field goal for the footbomb finals was kicked into Mount Kajaro?', 12, 0, 100, 0, 0, 0, 0, 49244, 0, 'Assistant Greely - answers Hobart (chapters 2-5)'),
(48494, 26, 0, 'How are we going to get Subject Nine through customs? I know! Pack her into the Lab-In-A-Box!', 14, 0, 100, 0, 0, 0, 0, 49236, 0, 'Hobart Grapplehammer - packing up (chapters 2-5)'),
(48496, 19, 0, 'Right away. I''ll flag the Lab-In-A-Box for deployment in Azshara.  I''ll pack her little cushion in with her, too. She''s so cute!', 12, 0, 100, 0, 0, 0, 0, 49245, 0, 'Assistant Greely - answers Hobart (chapters 2-5)'),
(48494, 27, 0, 'The sky is falling!', 14, 0, 100, 0, 0, 0, 0, 49237, 0, 'Hobart Grapplehammer - packing up (chapters 2-5)'),
(48496, 20, 0, 'Technically speaking, that''s not true, doctor. The rocks that fly out of a volcano like Mount Kajaro are called ejecta. It''s not the sky. It''s molten rock, or tephra. It cools as it descends, becoming lava bombs. Very appropriate, wouldn''t you say?', 12, 0, 100, 0, 0, 0, 0, 49246, 0, 'Assistant Greely - answers Hobart (chapters 2-5)'),
(48494, 28, 0, 'A party? Can you believe it? A party and the whole island is about to explode?! What are they thinking!!!', 14, 0, 100, 0, 0, 0, 0, 49238, 0, 'Hobart Grapplehammer - packing up (chapters 2-5)'),
(48496, 21, 0, 'Yeah, a real party that I was actually invited to. Why does something always happen and I never get to go? I could use a drink.', 12, 0, 100, 0, 0, 0, 0, 49247, 0, 'Assistant Greely - answers Hobart (chapters 2-5)'),
(48494, 29, 0, 'There''s just not enough time to pack all of this stuff up! Grab only the important stuff! Where''d I put my Blastproof Underwater G-Ray Goggles?!', 14, 0, 100, 0, 0, 0, 0, 49239, 0, 'Hobart Grapplehammer - packing up (chapters 2-5)'),
(48496, 22, 0, 'Um, Hobart, you''re wearing them.', 12, 0, 100, 0, 0, 0, 0, 49248, 0, 'Assistant Greely - answers Hobart (chapters 2-5)'),
(34692, 0, 3, 'I really should charge you for that.', 12, 0, 100, 0, 0, 0, 0, 36721, 0, 'Sister Goldskimmer - fortitude'),
(34692, 0, 4, 'Nothing wrong with a little drive-by fortitude!', 12, 0, 100, 0, 0, 0, 0, 36723, 0, 'Sister Goldskimmer - fortitude'),
(35120, 1, 1, 'Next please!', 12, 0, 100, 0, 0, 0, 0, 35920, 0, 'FBoK Bank Teller - idle'),
(34695, 0, 1, 'Taking all bets on who wins between these two idiots.', 12, 0, 100, 0, 0, 0, 0, 36780, 0, 'Maxx Avalanche - idle'),
(34695, 0, 2, 'I can''t wait to learn how to Hex. The two of you are going to be frogs for the rest of your miserable lives!', 12, 0, 100, 0, 0, 0, 0, 36784, 0, 'Maxx Avalanche - idle'),
(35294, 0, 4, 'Ya bring down da big badda dragon an'' destroy da island!', 12, 0, 100, 0, 0, 0, 0, 49040, 0, 'Rebellious Troll');

-- 5. Scripts
-- Dampwick: the idle lines (group 5) had no broadcast text and retail never says them
DELETE FROM `smart_scripts` WHERE `entryorguid`=34872 AND `source_type`=0 AND `id`=6;
-- Slinky's line belongs to accepting Waltz Right In, not Pirate Party Crashers
UPDATE `smart_scripts` SET `event_param1`=14123, `comment`='Slinky Sharpshiv - On Quest ''Waltz Right In'' Taken - Say Line 0'
    WHERE `entryorguid`=34693 AND `source_type`=0 AND `id`=3;
-- The balloon's advert: retail plays one every 10 minutes
UPDATE `smart_scripts` SET `event_param1`=0, `event_param2`=600000, `event_param3`=600000, `event_param4`=600000,
    `comment`='Kaja''Cola Balloon - Out of Combat - Say Line 0 every 10 min' WHERE `entryorguid`=37804 AND `source_type`=0 AND `id`=0;

-- Gallywix: yells while touring in chapter 1; at the villa in chapter 6 he warns his brutes when the player comes near.
-- How often he yells (45-90 s) is our choice: the sniff saw him only while the player was near.
-- Hobart and Greely in chapters 2-5: Hobart yells while packing, Greely answers 3.5 s later (as the sniff shows for
-- two of the pairs; the others are paired by their broadcast texts). The guid scripts replace the Micro
-- Mechachicken show of chapter 1 for these two spawns. The 2-3 min between pairs is our choice.
DELETE FROM `smart_scripts` WHERE (`entryorguid` IN (-251597, -253263, -44000333, -44000334) AND `source_type`=0)
    OR (`entryorguid` BETWEEN 4849400 AND 4849407 AND `source_type`=9);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`, `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_param_string`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(-251597, 0, 0, 0, '', 1, 0, 100, 0, 10000, 30000, 45000, 90000, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Trade Prince Gallywix - Out of Combat - Say Line 0 (chapter 1)'),
(-253263, 0, 0, 0, '', 10, 0, 100, 0, 1, 40, 60000, 60000, 1, '', 1, 1, 0, 0, 0, 0, 0, 0, NULL, 7, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Trade Prince Gallywix - Within 40 yd OOC LoS - Say Line 1 (chapter 6)'),
(-44000333, 0, 0, 0, '', 10, 0, 100, 0, 1, 40, 120000, 180000, 1, '', 88, 4849400, 4849407, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Hobart Grapplehammer - Within 40 yd OOC LoS - Random packing dialogue (chapters 2-5)'),
(-44000333, 0, 1, 0, '', 64, 0, 100, 0, 0, 0, 0, 0, 0, '', 10, 1, 3, 5, 6, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Hobart Grapplehammer - On Gossip Hello - Play Random Emote (1, 3, 5, 6)'),
(-44000334, 0, 0, 0, '', 64, 0, 100, 0, 0, 0, 0, 0, 0, '', 10, 1, 3, 5, 6, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Assistant Greely - On Gossip Hello - Play Random Emote (1, 3, 5, 6)'),
(4849400, 9, 0, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 22, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Hobart Grapplehammer - Packing dialogue 1 - Say Line 22'),
(4849400, 9, 1, 0, '', 0, 0, 100, 0, 3500, 3500, 0, 0, 0, '', 1, 15, 0, 0, 0, 0, 0, 0, NULL, 10, 44000334, 48496, 0, 0, NULL, 0, 0, 0, 0, 'Hobart Grapplehammer - Packing dialogue 1 - Greely Say Line 15'),
(4849401, 9, 0, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 23, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Hobart Grapplehammer - Packing dialogue 2 - Say Line 23'),
(4849401, 9, 1, 0, '', 0, 0, 100, 0, 3500, 3500, 0, 0, 0, '', 1, 16, 0, 0, 0, 0, 0, 0, NULL, 10, 44000334, 48496, 0, 0, NULL, 0, 0, 0, 0, 'Hobart Grapplehammer - Packing dialogue 2 - Greely Say Line 16'),
(4849402, 9, 0, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 24, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Hobart Grapplehammer - Packing dialogue 3 - Say Line 24'),
(4849402, 9, 1, 0, '', 0, 0, 100, 0, 3500, 3500, 0, 0, 0, '', 1, 17, 0, 0, 0, 0, 0, 0, NULL, 10, 44000334, 48496, 0, 0, NULL, 0, 0, 0, 0, 'Hobart Grapplehammer - Packing dialogue 3 - Greely Say Line 17'),
(4849403, 9, 0, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 25, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Hobart Grapplehammer - Packing dialogue 4 - Say Line 25'),
(4849403, 9, 1, 0, '', 0, 0, 100, 0, 3500, 3500, 0, 0, 0, '', 1, 18, 0, 0, 0, 0, 0, 0, NULL, 10, 44000334, 48496, 0, 0, NULL, 0, 0, 0, 0, 'Hobart Grapplehammer - Packing dialogue 4 - Greely Say Line 18'),
(4849404, 9, 0, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 26, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Hobart Grapplehammer - Packing dialogue 5 - Say Line 26'),
(4849404, 9, 1, 0, '', 0, 0, 100, 0, 3500, 3500, 0, 0, 0, '', 1, 19, 0, 0, 0, 0, 0, 0, NULL, 10, 44000334, 48496, 0, 0, NULL, 0, 0, 0, 0, 'Hobart Grapplehammer - Packing dialogue 5 - Greely Say Line 19'),
(4849405, 9, 0, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 27, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Hobart Grapplehammer - Packing dialogue 6 - Say Line 27'),
(4849405, 9, 1, 0, '', 0, 0, 100, 0, 3500, 3500, 0, 0, 0, '', 1, 20, 0, 0, 0, 0, 0, 0, NULL, 10, 44000334, 48496, 0, 0, NULL, 0, 0, 0, 0, 'Hobart Grapplehammer - Packing dialogue 6 - Greely Say Line 20'),
(4849406, 9, 0, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 28, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Hobart Grapplehammer - Packing dialogue 7 - Say Line 28'),
(4849406, 9, 1, 0, '', 0, 0, 100, 0, 3500, 3500, 0, 0, 0, '', 1, 21, 0, 0, 0, 0, 0, 0, NULL, 10, 44000334, 48496, 0, 0, NULL, 0, 0, 0, 0, 'Hobart Grapplehammer - Packing dialogue 7 - Greely Say Line 21'),
(4849407, 9, 0, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 29, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Hobart Grapplehammer - Packing dialogue 8 - Say Line 29'),
(4849407, 9, 1, 0, '', 0, 0, 100, 0, 3500, 3500, 0, 0, 0, '', 1, 22, 0, 0, 0, 0, 0, 0, NULL, 10, 44000334, 48496, 0, 0, NULL, 0, 0, 0, 0, 'Hobart Grapplehammer - Packing dialogue 8 - Greely Say Line 22');
