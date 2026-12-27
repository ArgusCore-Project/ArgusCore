-- Aysa Cloudsinger (56662) at the hot air balloon: she said nothing when the player walked up.
-- Retail sniff 16:31:18: on entering area trigger 7106 with Passing Wisdom (29790) complete and not yet handed in, she
-- says "We're ready to go whenever you are, $n." (broadcast text 55549, sound 27428, emote 1).
-- Not part of this fix: Generic Controller Bunny 40789 casting Forcecast Summon Balloon Arrival Control (106604) at the same moment.
DELETE FROM `creature_text` WHERE `CreatureID`=56662 AND `GroupID`=1;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(56662,1,0,'We''re ready to go whenever you are, $n.',12,0,100,1,0,27428,0,55549,0,'Aysa Cloudsinger');

DELETE FROM `areatrigger_scripts` WHERE `entry`=7106;
INSERT INTO `areatrigger_scripts` (`entry`,`ScriptName`) VALUES
(7106,'SmartTrigger');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=7106 AND `SourceId`=2;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,7106,2,0,47,0,29790,2,0,0,0,0,'','Areatrigger 7106 triggers only while Quest 29790 is complete and not handed in');

DELETE FROM `smart_scripts` WHERE `entryorguid`=7106 AND `source_type`=2;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(7106,2,0,0,46,0,100,0,0,0,0,0,0,1,1,0,1,19,56662,60,0,'Areatrigger (Hot Air Balloon) - On Trigger - Aysa Cloudsinger Talk 1');
