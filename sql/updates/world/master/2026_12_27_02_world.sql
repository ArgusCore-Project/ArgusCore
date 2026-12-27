-- Only the Worthy Shall Pass (29421): the duel with Master Li Fei (54734, phase 504) could not be started or won.
-- Retail sniff: on accepting the quest the player casts Fire Crash Cover (108149) on himself; one second later its tick
-- Fire Crash (102499) lands in the middle of the braziers, Fire Crash Kick (108152) hits the quest giver
DELETE FROM `spell_target_position` WHERE `ID`=102499;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (102499,108152);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,3,102499,0,0,31,0,3,54900,0,0,0,0,'','Fire Crash - target Brazier Bunny, Red'),
(13,1,108152,0,0,31,0,3,54135,0,0,0,0,'','Fire Crash Kick - target Master Li Fei');
