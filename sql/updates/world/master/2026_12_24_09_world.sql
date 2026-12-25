-- Goblin Escape Pods exists twice. Retail gives a female goblin 14474 after Don't Go Into the Light! (14239); 14001 is the male one.
UPDATE `quest_template_addon` SET `PrevQuestID` = 14239 WHERE `ID` IN (14001, 14474);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 19 AND `SourceEntry` IN (14001, 14474) AND `ConditionTypeOrReference` = 20;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(19,0,14001,0,0,20,0,0,0,0,0,0,0,'','Goblin Escape Pods (male)'),
(19,0,14474,0,0,20,0,1,0,0,0,0,0,'','Goblin Escape Pods (female)');

-- The Goblin Escape Pods (195188) use PlayerCondition 8914, which the 7.3.5 client data does not have, so they counted
-- as usable for everyone. Retail lets a player open them only while Goblin Escape Pods (14001 or 14474) is in progress.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=34 AND `SourceEntry`=8914;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(34,0,8914,0,0,47,0,14001,8,0,0,0,0,'','Satisfy PlayerCondition 8914 (Goblin Escape Pod) while Goblin Escape Pods (male) is in progress'),
(34,0,8914,0,1,47,0,14474,8,0,0,0,0,'','Satisfy PlayerCondition 8914 (Goblin Escape Pod) while Goblin Escape Pods (female) is in progress');

-- Geargrinder Gizmo on the crash beach talks about the trapped survivors when a player takes Goblin Escape Pods, as on retail.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=36600 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=-253763 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`comment`) VALUES
(-253763,0,0,0,19,0,100,0,14001,0,0,0,1,0,0,0,0,7,'Geargrinder Gizmo - On Goblin Escape Pods (male) accepted - Talk'),
(-253763,0,1,0,19,0,100,0,14474,0,0,0,1,0,0,0,0,7,'Geargrinder Gizmo - On Goblin Escape Pods (female) accepted - Talk');

-- The goblins freed from the escape pods (34748 survivor, 35649 Trade Prince Gallywix) swim to the shore on retail; without the swim
-- flag the client shows them running along the sea floor.
UPDATE `creature_template` SET `unit_flags` = `unit_flags` | 0x8000 WHERE `entry` IN (34748, 35649);

-- Goblin Escape Pods: Summon Live Goblin Survivor (66137) and Summon Trade Prince Gallywix (67845) aim at a nearby object no data
-- named, so the goblin came out wherever the player stood. Retail brings it out of the pod that was opened.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (66137, 67845);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,66137,0,0,31,0,5,195188,0,0,0,0,'','Summon Live Goblin Survivor - at the Goblin Escape Pod'),
(13,1,67845,0,0,31,0,5,195188,0,0,0,0,'','Summon Trade Prince Gallywix - at the Goblin Escape Pod');

-- Taking Goblin Escape Pods gives the player the Trade Prince Controller Aura (67433) on retail; the first pod opened with it holds
-- Gallywix and takes the aura away.
DELETE FROM `smart_scripts` WHERE `entryorguid`=-253763 AND `source_type`=0 AND `id` IN (2,3);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`comment`) VALUES
(-253763,0,2,0,19,0,100,0,14001,0,0,0,85,67433,2,0,0,7,'Geargrinder Gizmo - On Goblin Escape Pods (male) accepted - Invoker Cast Trade Prince Controller Aura'),
(-253763,0,3,0,19,0,100,0,14474,0,0,0,85,67433,2,0,0,7,'Geargrinder Gizmo - On Goblin Escape Pods (female) accepted - Invoker Cast Trade Prince Controller Aura');

-- Thermohydratic Flippers (68258, swim faster): retail puts them on when Goblin Escape Pods is taken and takes them off at the hand-in.
DELETE FROM `spell_area` WHERE `spell`=68258 AND `area`=4720;
INSERT INTO `spell_area` (`spell`,`area`,`quest_start`,`quest_end`,`aura_spell`,`racemask`,`gender`,`flags`,`quest_start_status`,`quest_end_status`) VALUES
(68258,4720,14001,0,0,0,2,3,10,0),
(68258,4720,14474,0,0,0,2,3,10,0);

-- The freed goblins (34748, 35649) are amphibious, and an amphibious creature loses the swim unit flag at spawn unless its static
-- flags allow swimming; they kept walking on the sea floor. Retail has them swim.
UPDATE `creature_template_difficulty` SET `StaticFlags1` = `StaticFlags1` | 0x10000000 WHERE `Entry` IN (34748, 35649) AND `DifficultyID` = 0;
