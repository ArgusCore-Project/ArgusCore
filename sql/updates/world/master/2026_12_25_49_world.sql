-- It's a Town-In-A-Box (14245): completing the objective re-checks phases and terrain swaps, so the player moves from phase 179
-- to 180 and sees the Town-In-A-Box terrain (map 661) right away, as retail, instead of only after the next login
DELETE FROM `quest_objectives_completion_effect` WHERE `ObjectiveID`=264005;
INSERT INTO `quest_objectives_completion_effect` (`ObjectiveID`, `GameEventID`, `SpellID`, `ConversationID`, `UpdatePhaseShift`, `UpdateZoneAuras`) VALUES
(264005, NULL, NULL, NULL, 1, 0);
