-- Kezan quests checked one by one against a retail sniff (12.1.7.71586)

-- Do it Yourself (14070): the deadbeats vanish about 6 s after they give up and are back a second later
UPDATE `smart_scripts` SET `action_param2`=6000, `action_param3`=6000, `comment`=CONCAT(SUBSTRING_INDEX(`comment`,' - ',1),' - At 20% Health - Timed Event 1 in 6 s') WHERE `entryorguid` IN (34835,34876,34877,34878) AND `source_type`=0 AND `id`=22;
UPDATE `smart_scripts` SET `action_type`=41, `action_param1`=0, `action_param2`=1, `comment`=CONCAT(SUBSTRING_INDEX(`comment`,' - ',1),' - On Timed Event 1 - Despawn, Respawn in 1 s') WHERE `entryorguid` IN (34835,34876,34877,34878) AND `source_type`=0 AND `id`=24;

-- The New You (14109): the vendor casts the Cover spell on the player, then the player gets the item
UPDATE `smart_scripts` SET `link`=3, `action_type`=11, `action_param1`=70417, `action_param2`=2, `comment`='Gappy Silvertooth - On Gossip Option 0 Selected - Cast The New You: Create Shiny Bling Cover' WHERE `entryorguid`=35126 AND `source_type`=0 AND `id`=0;
UPDATE `smart_scripts` SET `link`=3, `action_type`=11, `action_param1`=70455, `action_param2`=2, `comment`='Szabo - On Gossip Option 0 Selected - Cast The New You: Create Hip New Outfit Cover' WHERE `entryorguid`=35128 AND `source_type`=0 AND `id`=0;
UPDATE `smart_scripts` SET `link`=3, `action_type`=11, `action_param1`=70454, `action_param2`=2, `comment`='Missa Spekkies - On Gossip Option 0 Selected - Cast The New You: Create Cool Shades Cover' WHERE `entryorguid`=35130 AND `source_type`=0 AND `id`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (35126,35128,35130) AND `source_type`=0 AND `id`=3;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`comment`) VALUES
(35126,0,3,1,61,0,100,0,0,0,0,0,134,66780,2,0,0,7,0,'Gappy Silvertooth - On Gossip Option 0 Selected - Invoker Cast The New You: Create Shiny Bling'),
(35128,0,3,1,61,0,100,0,0,0,0,0,134,66781,2,0,0,7,0,'Szabo - On Gossip Option 0 Selected - Invoker Cast The New You: Create Hip New Outfit'),
(35130,0,3,1,61,0,100,0,0,0,0,0,134,66782,2,0,0,7,0,'Missa Spekkies - On Gossip Option 0 Selected - Invoker Cast The New You: Create Cool Shades');

-- 447 (14125): the Defective Generator, Flammable Bed and Leaky Stove set a fire the player summons (180 s)
DELETE FROM `spell_script_names` WHERE `spell_id` IN (70223,70239,70247,70220,70240,70248);
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(70223,'spell_kezan_447_master'),
(70239,'spell_kezan_447_master'),
(70247,'spell_kezan_447_master'),
(70220,'spell_kezan_447_despawn'),
(70240,'spell_kezan_447_despawn'),
(70248,'spell_kezan_447_despawn');
DELETE FROM `spell_target_position` WHERE `ID` IN (70198,70241,70249) AND `EffectIndex`=0;
-- The summons target the nearest object of an entry: the fire appears at the object the player set alight
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (70198,70241,70249);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,70198,0,0,31,0,5,201735,0,0,0,0,'','447: Summon Overloaded Generator - at the Defective Generator'),
(13,1,70241,0,0,31,0,5,201733,0,0,0,0,'','447: Summon Stove Leak - at the Leaky Stove'),
(13,1,70249,0,0,31,0,5,201734,0,0,0,0,'','447: Summon Smoldering Bed - at the Flammable Bed');
UPDATE `creature_template` SET `unit_flags`=33555200 WHERE `entry` IN (37561,37590,37594); -- not selectable, immune to players and NPCs
DELETE FROM `creature_template_addon` WHERE `entry` IN (37561,37590,37594);
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(37561,0,0,0,0,3,0,1,0,0,0,0,0,0,'70226'), -- Overloaded Generator: 447: Overloaded Generator Visual
(37590,0,0,0,0,3,0,1,0,0,0,0,0,0,'70236'), -- Stove Leak: 447: Stove Leak Visual
(37594,0,0,0,0,3,0,1,0,0,0,0,0,0,'70250'); -- Smoldering Bed: 447: Smoldering Bed Visual

-- Neill Penny drinks and emotes like the socialites around him
UPDATE `smart_scripts` SET `event_param3`=5000, `event_param4`=12000, `action_param1`=274, `action_param2`=25, `action_param3`=5, `action_param4`=1, `comment`='Neill Penny - Out of Combat - Play Random Emote (No, Point, Exclamation, Talk)' WHERE `entryorguid`=51411 AND `source_type`=0 AND `id`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=51411 AND `source_type`=0 AND `id`=2;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`comment`) VALUES
(51411,0,2,0,1,0,100,0,3000,8000,5000,38000,11,91292,0,0,0,1,0,'Neill Penny - Out of Combat - Cast Drink Alcohol');

-- KTC Headquarters lightning bunnies: Lightning Impact every 1.2 to 5 s
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (-251719,-251720,-251723,-251725,-251727,-251728,-251729,-251731,-251732,-251733,-251734,-251735,-251736,-251737) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`comment`) VALUES
(-251719,0,0,0,1,0,100,0,1000,5000,1200,5000,11,89139,0,0,0,1,0,'Lightning Impact Bunny - Out of Combat - Cast Lightning Impact Bunny: Lightning Impact'),
(-251720,0,0,0,1,0,100,0,1000,5000,1200,5000,11,89139,0,0,0,1,0,'Lightning Impact Bunny - Out of Combat - Cast Lightning Impact Bunny: Lightning Impact'),
(-251723,0,0,0,1,0,100,0,1000,5000,1200,5000,11,89139,0,0,0,1,0,'Lightning Impact Bunny - Out of Combat - Cast Lightning Impact Bunny: Lightning Impact'),
(-251725,0,0,0,1,0,100,0,1000,5000,1200,5000,11,89139,0,0,0,1,0,'Lightning Impact Bunny - Out of Combat - Cast Lightning Impact Bunny: Lightning Impact'),
(-251727,0,0,0,1,0,100,0,1000,5000,1200,5000,11,89139,0,0,0,1,0,'Lightning Impact Bunny - Out of Combat - Cast Lightning Impact Bunny: Lightning Impact'),
(-251728,0,0,0,1,0,100,0,1000,5000,1200,5000,11,89139,0,0,0,1,0,'Lightning Impact Bunny - Out of Combat - Cast Lightning Impact Bunny: Lightning Impact'),
(-251729,0,0,0,1,0,100,0,1000,5000,1200,5000,11,89139,0,0,0,1,0,'Lightning Impact Bunny - Out of Combat - Cast Lightning Impact Bunny: Lightning Impact'),
(-251731,0,0,0,1,0,100,0,1000,5000,1200,5000,11,89139,0,0,0,1,0,'Lightning Impact Bunny - Out of Combat - Cast Lightning Impact Bunny: Lightning Impact'),
(-251732,0,0,0,1,0,100,0,1000,5000,1200,5000,11,89139,0,0,0,1,0,'Lightning Impact Bunny - Out of Combat - Cast Lightning Impact Bunny: Lightning Impact'),
(-251733,0,0,0,1,0,100,0,1000,5000,1200,5000,11,89139,0,0,0,1,0,'Lightning Impact Bunny - Out of Combat - Cast Lightning Impact Bunny: Lightning Impact'),
(-251734,0,0,0,1,0,100,0,1000,5000,1200,5000,11,89139,0,0,0,1,0,'Lightning Impact Bunny - Out of Combat - Cast Lightning Impact Bunny: Lightning Impact'),
(-251735,0,0,0,1,0,100,0,1000,5000,1200,5000,11,89139,0,0,0,1,0,'Lightning Impact Bunny - Out of Combat - Cast Lightning Impact Bunny: Lightning Impact'),
(-251736,0,0,0,1,0,100,0,1000,5000,1200,5000,11,89139,0,0,0,1,0,'Lightning Impact Bunny - Out of Combat - Cast Lightning Impact Bunny: Lightning Impact'),
(-251737,0,0,0,1,0,100,0,1000,5000,1200,5000,11,89139,0,0,0,1,0,'Lightning Impact Bunny - Out of Combat - Cast Lightning Impact Bunny: Lightning Impact');

-- Fourth and Goal (24503): Izzy and Ace speak 2 s after Deathwing put the player out of the shredder
DELETE FROM `creature_text` WHERE `CreatureID` IN (34957,34959) AND `GroupID`=2;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(34959,2,0,'Why''s the ground shaking, $n?!',12,0,100,0,0,0,0,48861,0,'Izzy to Player (Fourth and Goal, after Deathwing)'),
(34957,2,0,'What was that thing, $g dude : toots;?',12,0,100,0,0,0,0,48862,0,'Ace to Player (Fourth and Goal, after Deathwing)');

-- Fourth and Goal (24503): the field-goal shredder is created on the tee and the player moves straight into it
DELETE FROM `spell_script_names` WHERE `spell_id`=70075 AND `ScriptName`='spell_kezan_summon_fourth_and_goal_shredder';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(70075,'spell_kezan_summon_fourth_and_goal_shredder');

-- The Uninvited Guest (14116): the first fiery boulder of A Bazillion Macaroons?! as the quest is rewarded
UPDATE `quest_template_addon` SET `ScriptName`='quest_kezan_the_uninvited_guest' WHERE `ID`=14116;
DELETE FROM `spell_script_names` WHERE `spell_id` IN (70472,70473) AND `ScriptName`='spell_kezan_first_fiery_boulder';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(70472,'spell_kezan_first_fiery_boulder'),
(70473,'spell_kezan_first_fiery_boulder');
UPDATE `creature_template` SET `AIName`='SmartAI', `unit_flags`=33555200 WHERE `entry`=37748;
DELETE FROM `creature_template_addon` WHERE `entry`=37748;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(37748,0,0,0,0,3,0,1,0,0,0,0,0,0,'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=37748 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`comment`) VALUES
(37748,0,0,1,54,0,100,0,0,0,0,0,11,70472,2,0,0,1,0,'A Bazillion Macaroons Fiery Boulder Caster - On Just Summoned - Cast A Bazillion Macaroons?!: Fiery Boulder'),
(37748,0,1,0,61,0,100,0,0,0,0,0,41,5600,0,0,0,1,0,'A Bazillion Macaroons Fiery Boulder Caster - On Just Summoned - Despawn in 5.6 s');

-- Foreman Dampwick unwraps Sassy's Incentive (82025) before his OUCH!, not a rocket barrage
UPDATE `smart_scripts` SET `action_param1`=82025, `comment`='Foreman Dampwick - On Text 0 Over - Cast Taking Care of Business: Sassy''s Incentive' WHERE `entryorguid`=34872 AND `source_type`=0 AND `id`=1;

-- Maxx Avalanche: Lightning Bolt (69626) and 3.6 s later the second Lightning Bolt (69630), both at a fixed spot.
-- Positions: the mean of the two retail casts of each (the spells add a random radius).
DELETE FROM `spell_target_position` WHERE `ID` IN (69626,69630) AND `EffectIndex`=0;
INSERT INTO `spell_target_position` (`ID`,`EffectIndex`,`OrderIndex`,`MapID`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`VerifiedBuild`) VALUES
(69626,0,0,648,-8400.512,1345.262,102.29,0,0),
(69630,0,0,648,-8395.04,1325.725,102.122,0,0);
UPDATE `smart_scripts` SET `link`=4, `target_type`=1, `target_param1`=0, `comment`='Maxx Avalanche - Out of Combat - Cast Lightning Bolt' WHERE `entryorguid`=34695 AND `source_type`=0 AND `id`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=34695 AND `source_type`=0 AND `id` IN (4,5);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`comment`) VALUES
(34695,0,4,0,61,0,100,0,0,0,0,0,67,1,3600,3600,0,1,0,'Maxx Avalanche - Out of Combat - Timed Event 1 in 3.6 s'),
(34695,0,5,0,59,0,100,0,1,0,0,0,11,69630,0,0,0,1,0,'Maxx Avalanche - On Timed Event 1 - Cast Lightning Bolt');
