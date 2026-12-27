-- The Passion of Shen-zin Su (29423): Huo was never summoned and nothing credited bringing him to the temple.
-- Retail sniff: on accepting the quest the player casts Summon Spirit of Fire (128700) and Huo (54958) appears where the
-- rekindled Huo stood and follows the player. Entering the Temple of Five Dawns (area trigger 7835) makes the player cast
-- Trigger Spirit of Fire at Temple (105090, credit 61128). Huo then walks to the middle of the temple (10.4 s), turns,
-- takes his Fire Form (109135), drifts back and up for 5.4 s and, 22.5 s after the credit, casts Forcecast Fire Turn-in
-- Statue/Brazier Change (106665) on his summoner and is gone. That spell makes the player cast 106465 (hits Legacy of Liu Lang, 56479)
-- and 106497 (hits the twelve Braziers, 56622).
-- Reconstructed: the follow distance.
DELETE FROM `creature_template_addon` WHERE `entry`=54958;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(54958,0,0,0,0,0,0,1,0,0,0,0,0,0,'102630');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (128700,105090,109178,106465,106497);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,128700,0,0,31,0,3,54787,0,0,0,0,'','Summon Spirit of Fire - appear at the rekindled Huo'),
(13,1,105090,0,0,31,0,3,54958,0,0,0,0,'','Trigger Spirit of Fire at Temple - target Huo'),
(13,1,109178,0,0,31,0,3,54958,0,0,0,0,'','Despawn Fire Spirit - target Huo'),
(13,2,106465,0,0,31,0,3,56479,0,0,0,0,'','Trigger Cental Statue Fire Change - target Legacy of Liu Lang'),
(13,1,106497,0,0,31,0,3,56622,0,0,0,0,'','Trigger Cental Brazier Fire Change - target the Braziers');

UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=54958;
DELETE FROM `smart_scripts` WHERE (`entryorguid`=54958 AND `source_type`=0) OR (`entryorguid`=5495800 AND `source_type`=9) OR (`entryorguid`=7835 AND `source_type`=2);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(54958,0,0,0,54,0,100,0,0,0,0,0,0,29,2,0,0,23,0,0,0,0,0,0,0,'Huo - On Just Summoned - Follow Summoner'),
(54958,0,1,0,8,0,100,1,105090,0,0,0,0,80,5495800,2,0,1,0,0,0,0,0,0,0,'Huo - On Spellhit ''Trigger Spirit of Fire at Temple'' - Run Script'),
(54958,0,2,0,8,0,100,0,109178,0,0,0,0,41,0,0,0,1,0,0,0,0,0,0,0,'Huo - On Spellhit ''Despawn Fire Spirit'' - Despawn'),
(5495800,9,0,0,0,0,100,0,400,400,0,0,0,29,0,0,0,0,0,0,0,0,0,0,0,'Huo - Script - Stop Following'),
(5495800,9,1,0,0,0,100,0,0,0,0,0,0,59,0,0,0,1,0,0,0,0,0,0,0,'Huo - Script - Walk'),
(5495800,9,2,0,0,0,100,0,0,0,0,0,0,69,1,0,1,8,0,0,0,955.11584,3604.04,200.71814,0,'Huo - Script - Move to the middle of the temple'),
(5495800,9,3,0,0,0,100,0,10460,10460,0,0,0,66,0,0,0,8,0,0,0,0,0,0,6.2133722,'Huo - Script - Set Orientation'),
(5495800,9,4,0,0,0,100,0,2220,2220,0,0,0,11,109135,0,0,1,0,0,0,0,0,0,0,'Huo - Script - Cast ''Fire Form'''),
(5495800,9,5,0,0,0,100,0,3820,3820,0,0,0,69,2,0,1,8,0,0,0,950.00775,3601.0046,203.81929,0,'Huo - Script - Drift back and up'),
(5495800,9,6,0,0,0,100,0,5610,5610,0,0,0,11,106665,0,0,23,0,0,0,0,0,0,0,'Huo - Script - Cast ''Forcecast Fire Turn-in Statue/Brazier Change'' on Summoner'),
(5495800,9,7,0,0,0,100,0,0,0,0,0,0,28,128700,0,0,23,0,0,0,0,0,0,0,'Huo - Script - Remove Aura ''Summon Spirit of Fire'' from Summoner'),
(5495800,9,8,0,0,0,100,0,0,0,0,0,0,41,0,0,0,1,0,0,0,0,0,0,0,'Huo - Script - Despawn'),
-- area trigger 7835: Temple of Five Dawns
(7835,2,0,0,46,0,100,0,0,0,0,0,0,85,105090,2,0,7,0,0,0,0,0,0,0,'Areatrigger (Temple of Five Dawns) - On Trigger - Invoker Cast ''Trigger Spirit of Fire at Temple''');

DELETE FROM `areatrigger_scripts` WHERE `entry`=7835;
INSERT INTO `areatrigger_scripts` (`entry`,`ScriptName`) VALUES
(7835,'SmartTrigger');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=7835 AND `SourceId`=2;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,7835,2,0,47,0,29423,8,0,0,0,0,'','Areatrigger 7835 triggers only while Quest 29423 is in progress');
