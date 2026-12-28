-- To Be Prepared (42782): the soldiers on the way to Knight Dameron's ship have a word for the player. The script
-- sets the speakers. Source: a retail sniff (12.1.7.71586), checked against
-- the 7.3.5 client data.
DELETE FROM `conversation_template` WHERE `Id` IN (2482, 2552, 2553, 2554);
INSERT INTO `conversation_template` (`Id`, `FirstLineId`, `LastLineEndTime`, `Flags`, `ScriptName`, `VerifiedBuild`) VALUES
(2482, 5267, 8550, 0, '', 0),
(2552, 5386, 5850, 0, '', 0),
(2553, 5387, 2050, 0, '', 0),
(2554, 5388, 5950, 0, '', 0);
DELETE FROM `conversation_line_template` WHERE `Id` IN (5267, 5386, 5387, 5388, 8383);
INSERT INTO `conversation_line_template` (`Id`, `StartTime`, `UiCameraID`, `ActorIdx`, `Flags`, `VerifiedBuild`) VALUES
(5267, 0, 0, 0, 0, 0), -- Recruiter Burns: Your ship is waiting at the end of this dock, $n. Be careful out there.
(5386, 0, 0, 0, 0, 0), -- Harbor Guard: For the Alliance!
(5387, 0, 0, 0, 0, 0), -- the Horde's words for its own ship, the line before Dameron's in the client data
(5388, 0, 0, 0, 0, 0), -- Commander Sharp: Give them hell, $n.
(8383, 0, 0, 0, 0, 0); -- Knight Dameron: This is your ship, $n. Light be with you.

-- In the client data Dameron's line follows the Horde's in one conversation; an Alliance player only hears his, as in the sniff
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 29 AND `SourceEntry` = 5387;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(29, 0, 5387, 0, 0, 6, 0, 67, 0, 0, '', 0, 0, 0, '', 'Conversation 2553: the Horde''s line for Horde players only');

UPDATE `creature` SET `ScriptName` = 'npc_stormwind_harbor_send_off' WHERE `guid` IN (651241, 651255, 651257, 651273);
