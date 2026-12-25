-- Quest data out of range:
--  * Frostwolf / Stormpike exalted quests 7167 and 7172 asked for reputation 42999, above the 42000 maximum, so they could never
--    be taken; 42000 is Exalted.
--  * Quest 12598 had SpecialFlags 32, a flag the server computes itself and does not take from the DB.
UPDATE `quest_template_addon` SET `RequiredMinRepValue`=42000 WHERE `ID` IN (7167,7172) AND `RequiredMinRepValue`=42999;
UPDATE `quest_template_addon` SET `SpecialFlags`=`SpecialFlags` & ~32 WHERE `ID`=12598;
