-- Irresistible Pool Pony (24864): a Naga Hatchling (44578, 44579, 44580) that comes within about 8 yards of a player riding the
-- Irresistible Pool Pony (71914) while on the quest gives the credit (38413), cheers (emote 35) and is gone 1.7 s later, and
-- the player summons a Naga Hatchling follower in its place (71918, 71919, 83116 by hatchling entry; retail sniff). The 8 yard
-- range and the 5 s cooldown per hatchling are our choice: the sniff shows the trigger at about 7.6 yards
UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry` IN (44578,44579,44580);
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (44578,44579,44580) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(44578,0,0,1,10,0,100,0,2,8,5000,5000,0,33,38413,0,0,7,0,0,0,'Naga Hatchling - Within 8 yd of a Pool Pony rider - Quest Credit ''Irresistible Pool Pony'''),
(44578,0,1,2,61,0,100,0,0,0,0,0,0,134,71918,2,0,7,0,0,0,'Naga Hatchling - Linked - Invoker Cast ''Irresistible Pool Pony: Summon Naga Hatchling'''),
(44578,0,2,3,61,0,100,0,0,0,0,0,0,5,35,0,0,1,0,0,0,'Naga Hatchling - Linked - Play Emote OneShotAttackUnarmed'),
(44578,0,3,0,61,0,100,0,0,0,0,0,0,41,1700,0,0,1,0,0,0,'Naga Hatchling - Linked - Despawn after 1.7 s'),
(44579,0,0,1,10,0,100,0,2,8,5000,5000,0,33,38413,0,0,7,0,0,0,'Naga Hatchling - Within 8 yd of a Pool Pony rider - Quest Credit ''Irresistible Pool Pony'''),
(44579,0,1,2,61,0,100,0,0,0,0,0,0,134,71919,2,0,7,0,0,0,'Naga Hatchling - Linked - Invoker Cast ''Irresistible Pool Pony: Summon Naga Hatchling'''),
(44579,0,2,3,61,0,100,0,0,0,0,0,0,5,35,0,0,1,0,0,0,'Naga Hatchling - Linked - Play Emote OneShotAttackUnarmed'),
(44579,0,3,0,61,0,100,0,0,0,0,0,0,41,1700,0,0,1,0,0,0,'Naga Hatchling - Linked - Despawn after 1.7 s'),
(44580,0,0,1,10,0,100,0,2,8,5000,5000,0,33,38413,0,0,7,0,0,0,'Naga Hatchling - Within 8 yd of a Pool Pony rider - Quest Credit ''Irresistible Pool Pony'''),
(44580,0,1,2,61,0,100,0,0,0,0,0,0,134,83116,2,0,7,0,0,0,'Naga Hatchling - Linked - Invoker Cast ''Irresistible Pool Pony: Summon Naga Hatchling'''),
(44580,0,2,3,61,0,100,0,0,0,0,0,0,5,35,0,0,1,0,0,0,'Naga Hatchling - Linked - Play Emote OneShotAttackUnarmed'),
(44580,0,3,0,61,0,100,0,0,0,0,0,0,41,1700,0,0,1,0,0,0,'Naga Hatchling - Linked - Despawn after 1.7 s');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceGroup`=1 AND `SourceEntry` IN (44578,44579,44580) AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`,
    `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(22,1,44578,0,0,1,0,71914,0,0,0,0,0,'','Naga Hatchling - Invoker rides the Irresistible Pool Pony'),
(22,1,44578,0,0,9,0,24864,0,0,0,0,0,'','Naga Hatchling - Invoker has Irresistible Pool Pony taken and not complete'),
(22,1,44579,0,0,1,0,71914,0,0,0,0,0,'','Naga Hatchling - Invoker rides the Irresistible Pool Pony'),
(22,1,44579,0,0,9,0,24864,0,0,0,0,0,'','Naga Hatchling - Invoker has Irresistible Pool Pony taken and not complete'),
(22,1,44580,0,0,1,0,71914,0,0,0,0,0,'','Naga Hatchling - Invoker rides the Irresistible Pool Pony'),
(22,1,44580,0,0,9,0,24864,0,0,0,0,0,'','Naga Hatchling - Invoker has Irresistible Pool Pony taken and not complete');
