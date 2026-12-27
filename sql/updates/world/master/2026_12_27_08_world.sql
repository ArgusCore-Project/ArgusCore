-- None Left Behind (29794): the Injured Sailors could not be picked up.
-- Retail sniff: clicking an Injured Sailor (55999) makes the player cast CSA Dummy Effect 1 (56685) on him; the sailor
-- answers with Forcecast Rescue Injured Sailor (106155), the player casts 129341 and, by gender, Rescue Injured Sailor
-- (105520 male, 129340 female; 3 minutes), which turns the player into a vehicle. An Injured Sailor (56236) then boards
-- the player. Entering area trigger 7087 at the camp makes that sailor cast Cancel Injured Sailor Rescue Aura (117987)
-- on the player, the quest is credited (55999), the sailor walks to 237.4 3852.3 73.2 and lies down.
-- Reconstructed: how long the carried sailor stays after lying down (30 s) and the respawn of the clicked one.
UPDATE `creature_template` SET `npcflag`=`npcflag`|16777216, `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=55999;
UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=56236;

DELETE FROM `npc_spellclick_spells` WHERE `npc_entry`=55999;
INSERT INTO `npc_spellclick_spells` (`npc_entry`,`spell_id`,`cast_flags`,`user_type`) VALUES
(55999,56685,1,0);

DELETE FROM `spell_script_names` WHERE `spell_id`=129341 AND `ScriptName`='spell_aicast_rescue_injured_sailor';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(129341,'spell_aicast_rescue_injured_sailor');

DELETE FROM `areatrigger_scripts` WHERE `entry`=7087;
INSERT INTO `areatrigger_scripts` (`entry`,`ScriptName`) VALUES
(7087,'SmartTrigger');

DELETE FROM `smart_scripts` WHERE (`entryorguid` IN (55999,56236) AND `source_type`=0) OR (`entryorguid`=5623600 AND `source_type`=9) OR (`entryorguid`=7087 AND `source_type`=2);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
-- Injured Sailor (55999, lying in the wreckage)
(55999,0,0,1,73,0,100,0,0,0,0,0,0,64,1,0,0,0,0,7,0,0,0,0,0,0,0,'Injured Sailor - On Spellclick - Store Target (Clicker)'),
(55999,0,1,2,61,0,100,0,0,0,0,0,0,11,106155,0,0,0,0,7,0,0,0,0,0,0,0,'Injured Sailor - Linked - Cast ''Forcecast Rescue Injured Sailor'' on Clicker'),
(55999,0,2,3,61,0,100,0,0,0,0,0,0,12,56236,3,180000,0,0,1,0,0,0,0,0,0,0,'Injured Sailor - Linked - Summon Injured Sailor'),
(55999,0,3,0,61,0,100,0,0,0,0,0,0,41,500,0,0,0,0,1,0,0,0,0,0,0,0,'Injured Sailor - Linked - Despawn'),
(55999,0,4,5,17,0,100,0,56236,0,0,0,0,100,1,0,0,0,0,7,0,0,0,0,0,0,0,'Injured Sailor - On Summoned Injured Sailor - Send Stored Target'),
(55999,0,5,0,61,0,100,0,0,0,0,0,0,45,1,1,0,0,0,7,0,0,0,0,0,0,0,'Injured Sailor - Linked - Set Data 1 1 on Summon'),
-- Injured Sailor (56236, carried)
(56236,0,0,0,38,0,100,0,1,1,0,0,0,11,46598,0,0,0,0,12,1,0,0,0,0,0,0,'Injured Sailor - On Data 1 1 Set - Cast ''Ride Vehicle Hardcoded'' on Stored Target'),
(56236,0,1,0,38,0,100,0,2,2,0,0,0,80,5623600,2,0,0,0,1,0,0,0,0,0,0,0,'Injured Sailor - On Data 2 2 Set - Run Script'),
(5623600,9,0,0,0,0,100,0,800,800,0,0,0,59,0,0,0,0,0,1,0,0,0,0,0,0,0,'Injured Sailor - Script - Walk'),
(5623600,9,1,0,0,0,100,0,0,0,0,0,0,69,1,0,0,0,0,8,0,0,0,237.38287,3852.292,73.167984,0,'Injured Sailor - Script - Move to the camp'),
(5623600,9,2,0,0,0,100,0,4050,4050,0,0,0,90,3,0,0,0,0,1,0,0,0,0,0,0,0,'Injured Sailor - Script - Lie Down'),
(5623600,9,3,0,0,0,100,0,30000,30000,0,0,0,41,0,0,0,0,0,1,0,0,0,0,0,0,0,'Injured Sailor - Script - Despawn'),
-- area trigger 7087: the camp
(7087,2,0,1,46,0,100,0,0,0,0,0,0,86,117987,0,19,56236,5,7,0,0,0,0,0,0,0,'Areatrigger (camp) - On Trigger - Carried Injured Sailor Cast ''Cancel Injured Sailor Rescue Aura'' on Invoker'),
(7087,2,1,2,61,0,100,0,0,0,0,0,0,45,2,2,0,0,0,19,56236,5,0,0,0,0,0,'Areatrigger (camp) - Linked - Set Data 2 2 on carried Injured Sailor'),
(7087,2,2,0,61,0,100,0,0,0,0,0,0,33,55999,0,0,0,0,7,0,0,0,0,0,0,0,'Areatrigger (camp) - Linked - Quest Credit ''None Left Behind''');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=18 AND `SourceGroup`=55999;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry` IN (55999,7087) AND `SourceId` IN (0,2);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(18,55999,56685,0,0,47,0,29794,8,0,0,0,0,'','Spellclick only while Quest 29794 is in progress'),
(18,55999,56685,0,0,1,0,105520,0,0,1,0,0,'','Spellclick only without aura Rescue Injured Sailor (male)'),
(18,55999,56685,0,0,1,0,129340,0,0,1,0,0,'','Spellclick only without aura Rescue Injured Sailor (female)'),
(22,1,55999,0,0,47,0,29794,8,0,0,0,0,'','Injured Sailor reacts only while Quest 29794 is in progress'),
(22,1,55999,0,0,1,0,105520,0,0,1,0,0,'','Injured Sailor reacts only without aura Rescue Injured Sailor (male)'),
(22,1,55999,0,0,1,0,129340,0,0,1,0,0,'','Injured Sailor reacts only without aura Rescue Injured Sailor (female)'),
(22,1,7087,2,0,1,0,105520,0,0,0,0,0,'','Areatrigger 7087 triggers with aura Rescue Injured Sailor (male)'),
(22,1,7087,2,1,1,0,129340,0,0,0,0,0,'','Areatrigger 7087 triggers with aura Rescue Injured Sailor (female)');
