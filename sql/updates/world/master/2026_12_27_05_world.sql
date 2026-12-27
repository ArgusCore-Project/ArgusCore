-- Shu, the Spirit of Water (29678): "Cross to the Pool of Reflection" was never credited.
-- Retail sniff: entering area trigger 7783 at the far end of the rocks makes the player cast Cross Rocks to Pool of
-- Reflection Credit (108590, kill credit 57476).
DELETE FROM `areatrigger_scripts` WHERE `entry`=7783;
INSERT INTO `areatrigger_scripts` (`entry`,`ScriptName`) VALUES
(7783,'SmartTrigger');

DELETE FROM `smart_scripts` WHERE `entryorguid`=7783 AND `source_type`=2;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(7783,2,0,0,46,0,100,0,0,0,0,0,0,85,108590,2,0,7,0,0,0,'Areatrigger (Pool of Reflection) - On Trigger - Invoker Cast ''Cross Rocks to Pool of Reflection Credit''');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=7783 AND `SourceId`=2;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,7783,2,0,47,0,29678,8,0,0,0,0,'','Areatrigger 7783 triggers only while Quest 29678 is in progress');
