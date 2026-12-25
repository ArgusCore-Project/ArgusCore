-- Thrall on the boat (36161) storms the Alliance fleet while the player is in phase 179, as retail: every 12-15 s he casts
-- Chain Lightning (68441 or 68440). The Invisible Stalkers up on the ships (36177) answer the way retail shows them: 23 pass the
-- same Chain Lightning on and 10 set Cosmetic - Flame Patch (42345), each in about half the waves. The 21 stalkers in the
-- water and low on the hulls do neither, and the lightning never reaches them. Warchief's Revenge accept (68408) moves from
-- his C++ script to SmartAI.
UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=36161;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=36177 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (36161,36177) AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (-391109,-391112,-391114,-391117,-391132,-391137,-391146,-391155,-391159,-391165,-391166,-391171,-391174,-391175,-391183,-391190,-391191,-391192,-391194,-391200,-391202,-391203,-391204,-391205,-391207,-391208,-391209,-391210,-391213,-391215,-391216,-391217,-391218) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(36161,0,0,0,19,0,100,0,14243,0,0,0,85,68408,2,0,0,7,0,0,0,'Thrall - On Quest Warchief''s Revenge Accepted - Invoker casts Warchief''s Revenge: Quest Accept'),
(36161,0,1,2,1,0,50,0,8000,12000,12000,15000,11,68441,2,0,0,1,0,0,0,'Thrall - Out of Combat - Cast Chain Lightning at the fleet'),
(36161,0,2,0,61,0,100,0,0,0,0,0,45,1,1,0,0,11,36177,200,0,'Thrall - Linked - Set data 1 on the fleet stalkers'),
(36161,0,3,4,1,0,50,0,8000,12000,12000,15000,11,68440,2,0,0,1,0,0,0,'Thrall - Out of Combat - Cast Chain Lightning at the fleet'),
(36161,0,4,0,61,0,100,0,0,0,0,0,45,2,2,0,0,11,36177,200,0,'Thrall - Linked - Set data 2 on the fleet stalkers');

-- The stalkers' parts, per spawn as retail (chain: 23 spawns, fire: 10 spawns).
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(-391109,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391109,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391112,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391112,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391114,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391114,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391117,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391117,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391132,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391132,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391137,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391137,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391146,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391146,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391165,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391165,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391166,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391166,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391171,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391171,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391183,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391183,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391190,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391190,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391191,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391191,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391194,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391194,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391200,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391200,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391202,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391202,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391203,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391203,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391204,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391204,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391205,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391205,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391207,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391207,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391208,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391208,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391215,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391215,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391216,0,0,0,38,0,50,0,1,1,0,0,11,68441,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Pass on Chain Lightning'),
(-391216,0,1,0,38,0,50,0,2,2,0,0,11,68440,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Pass on Chain Lightning'),
(-391155,0,0,0,38,0,50,0,1,1,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Cosmetic - Flame Patch'),
(-391155,0,1,0,38,0,50,0,2,2,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Cosmetic - Flame Patch'),
(-391159,0,0,0,38,0,50,0,1,1,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Cosmetic - Flame Patch'),
(-391159,0,1,0,38,0,50,0,2,2,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Cosmetic - Flame Patch'),
(-391174,0,0,0,38,0,50,0,1,1,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Cosmetic - Flame Patch'),
(-391174,0,1,0,38,0,50,0,2,2,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Cosmetic - Flame Patch'),
(-391175,0,0,0,38,0,50,0,1,1,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Cosmetic - Flame Patch'),
(-391175,0,1,0,38,0,50,0,2,2,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Cosmetic - Flame Patch'),
(-391192,0,0,0,38,0,50,0,1,1,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Cosmetic - Flame Patch'),
(-391192,0,1,0,38,0,50,0,2,2,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Cosmetic - Flame Patch'),
(-391209,0,0,0,38,0,50,0,1,1,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Cosmetic - Flame Patch'),
(-391209,0,1,0,38,0,50,0,2,2,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Cosmetic - Flame Patch'),
(-391210,0,0,0,38,0,50,0,1,1,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Cosmetic - Flame Patch'),
(-391210,0,1,0,38,0,50,0,2,2,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Cosmetic - Flame Patch'),
(-391213,0,0,0,38,0,50,0,1,1,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Cosmetic - Flame Patch'),
(-391213,0,1,0,38,0,50,0,2,2,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Cosmetic - Flame Patch'),
(-391217,0,0,0,38,0,50,0,1,1,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Cosmetic - Flame Patch'),
(-391217,0,1,0,38,0,50,0,2,2,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Cosmetic - Flame Patch'),
(-391218,0,0,0,38,0,50,0,1,1,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 1 Set - Cosmetic - Flame Patch'),
(-391218,0,1,0,38,0,50,0,2,2,0,0,11,42345,2,0,0,1,0,0,0,'Invisible Stalker - On Data 2 Set - Cosmetic - Flame Patch');
-- The stalkers on the decks and in the rigging, the only ones the lightning jumps between.
UPDATE `creature` SET `StringId`=NULL WHERE `id`=36177 AND `StringId`='lost_isles_fleet_deck';
UPDATE `creature` SET `StringId`='lost_isles_fleet_deck' WHERE `guid` IN (391109,391112,391114,391117,391132,391137,391146,391155,391159,391165,391166,391171,391174,391175,391183,391190,391191,391192,391194,391200,391202,391203,391204,391205,391207,391208,391209,391210,391213,391215,391216,391217,391218);
-- Chain Lightning picks its target among nearby units: only the fleet stalkers.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (68440,68441);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,68440,0,0,31,0,3,36177,0,0,0,0,'','Chain Lightning - target Invisible Stalker (Alliance fleet)'),
(13,1,68441,0,0,31,0,3,36177,0,0,0,0,'','Chain Lightning - target Invisible Stalker (Alliance fleet)');
DELETE FROM `spell_script_names` WHERE `spell_id` IN (68440,68441);
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(68440,'spell_lost_isles_fleet_chain_lightning'),
(68441,'spell_lost_isles_fleet_chain_lightning');
