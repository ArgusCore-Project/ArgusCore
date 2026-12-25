-- Miner Troubles (14021): the Frightened Miner's lines as retail says them on the walk. At the emptied deposit it talks about the
-- monkeys having taken the kaja'mite, and at the last big deposit it has hit the jackpot.
DELETE FROM `creature_text` WHERE `CreatureID`=35813 AND `GroupID` IN (2,5);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(35813,2,0,'The monkeys already extracted most of the kaja''mite out of this deposit.',12,0,100,396,0,0,0,36015,0,'Frightened Miner to Player'),
(35813,5,0,'We''ve hit the jackpot in this place!',12,0,100,396,0,0,0,36013,0,'Frightened Miner to Player');

-- Miner Troubles (14021): Summon Frightened Miner (68059) had no target, so the miner never came. Retail summons him at this
-- spot by Foreman Dampwick.
DELETE FROM `spell_target_position` WHERE `ID` = 68059;
INSERT INTO `spell_target_position` (`ID`, `EffectIndex`, `OrderIndex`, `MapID`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `VerifiedBuild`) VALUES
(68059, 0, 0, 648, 492.4184, 2976.3213, 7.956874, 0, 0);

-- Miner Troubles (14021): the Ore Cart's unit flags as retail sends them.
UPDATE `creature_template` SET `unit_flags`=33554432 WHERE `entry`=35814; -- retail 33554440; 8 is set by the core, not the template

-- Miner Troubles (14021): speeds as retail sends them. Frightened Miner walks 4 and runs 8 yd/s, the Ore Cart walks 3 and
-- runs 7 yd/s.
UPDATE `creature_template` SET `speed_walk`=1.6, `speed_run`=1.14286 WHERE `entry`=35813;
UPDATE `creature_template` SET `speed_walk`=1.2, `speed_run`=1 WHERE `entry`=35814;

-- Miner Troubles (14021): Frightened Miner and Ore Cart as retail sends them: level scaling (content tuning 79, levels 1-20)
-- and the miner's swim flag.
UPDATE `creature_template_difficulty` SET `ContentTuningID`=79 WHERE `Entry` IN (35813,35814) AND `DifficultyID`=0;
UPDATE `creature_template` SET `unit_flags`=`unit_flags`&~32768 WHERE `entry`=35813;
UPDATE `creature_template_difficulty` SET `StaticFlags1`=`StaticFlags1`|0x10000000 WHERE `Entry`=35813 AND `DifficultyID`=0; -- CAN_SWIM

-- Smart Mining Monkey: opens each fight by throwing its weapon at the miner or the player, as retail does.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=35812 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=35812 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`comment`) VALUES
(35812,0,0,0,4,0,100,0,0,0,0,0,11,38560,0,0,0,2,'Smart Mining Monkey - On Aggro - Cast Throw');

-- Miner Troubles (14021): the Frightened Miner has twice retail's health (our choice: more Smart Mining Monkeys reach it
-- here than on retail, and it died before the escort was over).
UPDATE `creature_template_difficulty` SET `HealthModifier`=2.5 WHERE `Entry`=35813 AND `DifficultyID`=0;
