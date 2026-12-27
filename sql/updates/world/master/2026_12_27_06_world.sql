-- Not In the Face! (29774): Shu had no gossip, so he could not be asked for help and Wugou could not be woken.
-- Retail sniff: Shu (55556, aura Generic Quest Invisibility 1) offers gossip menu 13140; choosing the option makes the
-- player cast Summon Spirit of Water (104017): it gives the credit "Ask Shu for help", summons a personal Shu (55558) on
-- the spot of the first one, hides the first one and triggers Summon Spirit of Earth (118036), which puts a sleeping,
-- rooted Wugou (60916) on the spot of the sleeping Wugou (55539, auras Sleeping Sleep and Generic Quest Invisibility 5).
-- Shu runs to Wugou (starts after 1.6 s), turns and casts Shu's Water Splash (118027) on him; 5 s later he casts Water
-- Splash (118034) and Wugou wakes up, 0.2 s later Water Splash Credit (104023) on the player, 1.6 s later Water Spirit
-- Laugh (118035). Wugou roars 1 s after waking and both then follow the player.
-- Reconstructed: the follow distances and angles.
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=55556;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES
(55556,13140,0);

DELETE FROM `gossip_menu` WHERE `MenuID`=13140;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES
(13140,18503,0);

DELETE FROM `gossip_menu_option` WHERE `MenuID`=13140;
INSERT INTO `gossip_menu_option` (`MenuID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`ActionMenuID`,`ActionPoiID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`VerifiedBuild`) VALUES
(13140,0,0,'Shu, can you wake up Wuguo for me?',54025,0,0,0,0,NULL,0,0);

DELETE FROM `creature_template_addon` WHERE `entry` IN (55556,55539,55558,60916);
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(55556,0,0,0,0,0,0,1,0,0,0,0,0,0,'49414'),
(55539,0,0,0,0,0,0,1,0,0,0,0,0,0,'42386 80797'),
(55558,0,0,0,0,0,0,1,0,0,0,0,0,0,'105890'),
(60916,0,0,0,0,0,0,1,0,0,0,0,0,0,'105889 42386');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=13140;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (104017,118036,118027);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,13140,0,0,0,47,0,29774,8,0,0,0,0,'','Show gossip option only while Quest 29774 is in progress'),
(15,13140,0,0,0,1,0,104017,4,0,1,0,0,'','Show gossip option only without aura Summon Spirit of Water'),
(13,1,104017,0,0,31,0,3,55556,0,0,0,0,'','Summon Spirit of Water - appear at Shu'),
(13,1,118036,0,0,31,0,3,55539,0,0,0,0,'','Summon Spirit of Earth - appear at the sleeping Wugou'),
(13,1,118027,0,0,31,0,3,60916,0,0,0,0,'','Shu''s Water Splash - target Wugou');

UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry` IN (55556,55558,60916);
DELETE FROM `smart_scripts` WHERE (`entryorguid` IN (55556,55558,60916) AND `source_type`=0) OR (`entryorguid` IN (5555800,5555801,6091600) AND `source_type`=9);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
-- Shu (55556, gossip)
(55556,0,0,1,62,0,100,0,13140,0,0,0,0,72,0,0,0,7,0,0,0,0,0,0,0,'Shu - On Gossip Option 0 Selected - Close Gossip'),
(55556,0,1,0,61,0,100,0,0,0,0,0,0,85,104017,2,0,7,0,0,0,0,0,0,0,'Shu - Linked - Invoker Cast ''Summon Spirit of Water'''),
-- Shu (55558, summoned)
(55558,0,0,0,54,0,100,0,0,0,0,0,0,80,5555800,2,0,1,0,0,0,0,0,0,0,'Shu - On Just Summoned - Run Script'),
(55558,0,1,0,34,0,100,1,8,1,0,0,0,80,5555801,2,0,1,0,0,0,0,0,0,0,'Shu - On Point 1 Reached - Run Script'),
(5555800,9,0,0,0,0,100,0,1600,1600,0,0,0,69,1,0,0,8,0,0,0,621.7465,3140.7717,87.767075,0,'Shu - Script - Run to Wugou'),
(5555801,9,0,0,0,0,100,0,0,0,0,0,0,66,0,0,0,8,0,0,0,0,0,0,6.2133722,'Shu - Script - Set Orientation'),
(5555801,9,1,0,0,0,100,0,0,0,0,0,0,11,118027,0,0,1,0,0,0,0,0,0,0,'Shu - Script - Cast ''Shu''s Water Splash'''),
(5555801,9,2,0,0,0,100,0,5000,5000,0,0,0,11,118034,0,0,1,0,0,0,0,0,0,0,'Shu - Script - Cast ''Water Splash'''),
(5555801,9,3,0,0,0,100,0,0,0,0,0,0,45,1,1,0,19,60916,30,0,0,0,0,0,'Shu - Script - Set Data 1 1 on Wugou'),
(5555801,9,4,0,0,0,100,0,240,240,0,0,0,11,104023,2,0,23,0,0,0,0,0,0,0,'Shu - Script - Cast ''Water Splash Credit'' on Summoner'),
(5555801,9,5,0,0,0,100,0,1630,1630,0,0,0,11,118035,0,0,1,0,0,0,0,0,0,0,'Shu - Script - Cast ''Water Spirit Laugh'''),
(5555801,9,6,0,0,0,100,0,2420,2420,0,0,0,29,2,90,0,23,0,0,0,0,0,0,0,'Shu - Script - Follow Summoner'),
-- Wugou (60916, summoned)
(60916,0,0,0,54,0,100,0,0,0,0,0,0,103,1,0,0,1,0,0,0,0,0,0,0,'Wugou - On Just Summoned - Set Root'),
(60916,0,1,2,38,0,100,1,1,1,0,0,0,28,42386,0,0,1,0,0,0,0,0,0,0,'Wugou - On Data 1 1 Set - Remove Aura ''Sleeping Sleep'''),
(60916,0,2,3,61,0,100,0,0,0,0,0,0,103,0,0,0,1,0,0,0,0,0,0,0,'Wugou - Linked - Remove Root'),
(60916,0,3,0,61,0,100,0,0,0,0,0,0,80,6091600,2,0,1,0,0,0,0,0,0,0,'Wugou - Linked - Run Script'),
(6091600,9,0,0,0,0,100,0,1050,1050,0,0,0,5,53,0,0,1,0,0,0,0,0,0,0,'Wugou - Script - Play Emote Battle Roar'),
(6091600,9,1,0,0,0,100,0,2420,2420,0,0,0,29,3,270,0,23,0,0,0,0,0,0,0,'Wugou - Script - Follow Summoner');
