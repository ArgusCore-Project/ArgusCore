-- The Fallen Lion (40517), the throne room of Stormwind Keep, from a retail sniff (12.1.7.71586): the court stood up to 13 yards
-- from its places, and the council began by itself. It begins when the player gives Anduin the letter (his gossip option, menu
-- 19075, npc_the_fallen_lion_anduin).

-- The court
UPDATE `creature` SET `position_x` = -8361.81, `position_y` = 230.62, `position_z` = 157.61, `orientation` = 2.25, `equipment_id` = 1 WHERE `guid` = 15190020; -- Anduin Wrynn, on the throne
UPDATE `creature` SET `position_x` = -8365.74, `position_y` = 230.47, `position_z` = 157.07, `orientation` = 1.65, `equipment_id` = 0 WHERE `guid` = 15190021; -- Lady Jaina Proudmoore
UPDATE `creature` SET `position_x` = -8374.95, `position_y` = 239.58, `position_z` = 155.43, `orientation` = 1.54, `equipment_id` = 1 WHERE `guid` = 15190022; -- Tyrande Whisperwind
UPDATE `creature` SET `position_x` = -8377.78, `position_y` = 239.68, `position_z` = 155.43, `orientation` = 1.08, `equipment_id` = 0 WHERE `guid` = 15190023; -- Malfurion Stormrage
UPDATE `creature` SET `position_x` = -8367.56, `position_y` = 245.36, `position_z` = 155.43, `orientation` = 2.90, `equipment_id` = 1 WHERE `guid` = 15190024; -- Prophet Velen
UPDATE `creature` SET `position_x` = -8367.85, `position_y` = 248.81, `position_z` = 155.43, `orientation` = 3.40, `equipment_id` = 1 WHERE `guid` = 15190025; -- Muradin Bronzebeard
UPDATE `creature` SET `position_x` = -8379.39, `position_y` = 242.20, `position_z` = 155.43, `orientation` = 0.62, `equipment_id` = 1 WHERE `guid` = 15190026; -- Gelbin Mekkatorque
UPDATE `creature` SET `position_x` = -8368.69, `position_y` = 250.79, `position_z` = 155.43, `orientation` = 3.67, `equipment_id` = 0 WHERE `guid` = 15190027; -- Moira Thaurissan
UPDATE `creature` SET `position_x` = -8370.14, `position_y` = 252.10, `position_z` = 155.43, `orientation` = 4.10, `equipment_id` = 1 WHERE `guid` = 15190028; -- Falstad Wildhammer

DELETE FROM `creature_addon` WHERE `guid` = 15190020;
INSERT INTO `creature_addon` (`guid`, `SheathState`, `emote`, `auras`) VALUES
(15190020, 1, 461, ''); -- sits
-- The sniff's throne is a newer model, 0.37 yards further back and 0.06 lower than the 7.3.5 client's: the same place on this one
UPDATE `creature` SET `position_x` = -8362.043, `position_y` = 230.911, `position_z` = 157.67, `orientation` = 2.25377 WHERE `guid` = 15190020 AND `id` = 100429;

-- Anduin takes the letter
UPDATE `creature_template` SET `npcflag` = 3, `ScriptName` = 'npc_the_fallen_lion_anduin' WHERE `entry` = 100429;
DELETE FROM `creature_template_gossip` WHERE `CreatureID` = 100429;
INSERT INTO `creature_template_gossip` (`CreatureID`, `MenuID`, `VerifiedBuild`) VALUES
(100429, 19075, 0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 19075 AND `SourceEntry` = 0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(15, 19075, 0, 0, 0, 47, 0, 40517, 8, 0, '', 0, 0, 0, '', 'Varian''s letter: The Fallen Lion in progress'),
(15, 19075, 0, 0, 0, 48, 0, 280850, 0, 0, '', 0, 0, 0, '', 'Varian''s letter: not yet delivered'),
(15, 19075, 0, 0, 0, 1, 0, 202552, 0, 0, '', 1, 0, 0, '', 'Varian''s letter: the council is not being held');

-- The timing of the mourning, and of the council's lines for which there was only an estimate
UPDATE `conversation_template` SET `LastLineEndTime` = 16050, `ScriptName` = '' WHERE `Id` = 926;
UPDATE `conversation_line_template` SET `StartTime` = 3150 WHERE `Id` = 6555;
UPDATE `conversation_line_template` SET `StartTime` = 5950 WHERE `Id` = 2300;
UPDATE `conversation_line_template` SET `StartTime` = 10300 WHERE `Id` = 2298;
UPDATE `conversation_line_template` SET `StartTime` = 12450 WHERE `Id` = 2299;
UPDATE `conversation_line_template` SET `StartTime` = 66600 WHERE `Id` = 1968;
UPDATE `conversation_line_template` SET `StartTime` = 73900 WHERE `Id` = 1969;
UPDATE `conversation_line_template` SET `StartTime` = 78750 WHERE `Id` = 5014;
UPDATE `conversation_line_template` SET `StartTime` = 86550 WHERE `Id` = 5015;
