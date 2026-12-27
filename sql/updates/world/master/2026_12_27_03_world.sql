-- Huo, the Spirit of Fire (29422): the quest could not be completed, nothing answered the Wind Fan's channel.
-- Retail sniff: the unlit Huo (57779) stands in phase 631, shown while the quest is in progress; the rekindled Huo (54787)
-- stands in phase 632, shown from the credit until The Passion of Shen-zin Su (29423) is accepted. The 12 s channel Fan the
-- Flames (102522, 750 ms ticks) throws wood at the start (109090), blows air on ticks 7, 9, 12 and 14 (109095), blows harder
-- on ticks 11 and 13 (109105) and ends with Blow Air Bigger (109109) on tick 15, whose missile gives the credit (109107).
-- The tick order is taken from one channel in the sniff.
UPDATE `creature` SET `PhaseId`=631, `PhaseGroup`=0 WHERE `id`=57779 AND `map`=860;
UPDATE `creature` SET `PhaseId`=632, `PhaseGroup`=0 WHERE `id`=54787 AND `map`=860;

DELETE FROM `phase_area` WHERE `AreaId`=5849 AND `PhaseId` IN (631,632);
INSERT INTO `phase_area` (`AreaId`,`PhaseId`,`Comment`) VALUES
(5849,631,'See the unlit Huo at the Shrine of Inner-Light'),
(5849,632,'See the rekindled Huo at the Shrine of Inner-Light');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=26 AND `SourceGroup` IN (631,632) AND `SourceEntry`=5849;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(26,631,5849,0,0,47,0,29422,8,0,0,0,0,'','Apply Phase 631 if Quest 29422 is in progress'),
(26,632,5849,0,0,47,0,29422,2,0,0,0,0,'','Apply Phase 632 if Quest 29422 is complete'),
(26,632,5849,0,1,47,0,29422,64,0,0,0,0,'','Apply Phase 632 if Quest 29422 is rewarded'),
(26,632,5849,0,1,47,0,29423,1,0,0,0,0,'','Apply Phase 632 if Quest 29423 is not taken');

-- the fan spells aim at the unlit Huo
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (102522,109090,109095,109105,109109);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,2,102522,0,0,31,0,3,57779,0,0,0,0,'','Fan the Flames - target Huo'),
(13,1,109090,0,0,31,0,3,57779,0,0,0,0,'','Fan the Flames: Throw Wood - target Huo'),
(13,1,109095,0,0,31,0,3,57779,0,0,0,0,'','Fan the Flames: Blow Air - target Huo'),
(13,1,109105,0,0,31,0,3,57779,0,0,0,0,'','Fan the Flames: Blow Air Big - target Huo'),
(13,1,109109,0,0,31,0,3,57779,0,0,0,0,'','Fan the Flames: Blow Air Bigger - target Huo');

DELETE FROM `spell_script_names` WHERE `spell_id`=102522 AND `ScriptName`='spell_fan_the_flames';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(102522,'spell_fan_the_flames');

UPDATE `quest_template_addon` SET `ScriptName`='quest_huo_the_spirit_of_fire' WHERE `ID`=29422;
