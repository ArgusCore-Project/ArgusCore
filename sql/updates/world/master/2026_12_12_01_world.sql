-- Enter the Illidari: Coilskar (40379): the Legion Gateway Activator (241756) could not be used, so "Coilskar forces"
-- (280771) stayed at 0/1. Its addon row carried GO_FLAG_IN_USE, which makes the client refuse the click; a goober that
-- allows multi-interact never clears that flag. Its use spell 184562 (serverside: kill credit 94406 + force cast
-- 190793, the Coilskar scene) is already complete.
UPDATE `gameobject_template_addon` SET `flags`=`flags`&~1 WHERE `entry`=241756;

-- Keep the order of the quest: the activator shows once "Soul sacrificed" (280770) is done, or after the quest.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=32 AND `SourceGroup`=5 AND `SourceEntry`=241756;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(32, 5, 241756, 0, 0, 47, 0, 40379, 8, 0, '', 0, 0, 0, '', 'Legion Gateway Activator (Coilskar) is visible while quest 40379 is in progress'),
(32, 5, 241756, 0, 0, 48, 0, 280770, 0, 1, '', 0, 0, 0, '', '... and objective "Soul sacrificed" is done'),
(32, 5, 241756, 0, 1, 47, 0, 40379, 66, 0, '', 0, 0, 0, '', 'OR: Legion Gateway Activator (Coilskar) is visible if quest 40379 is complete/rewarded');

-- The injured Ashtongue (phase 5533) and Coilskar (phase 5534) at the Illidari Foothold: the condition used type 48
-- (quest objective) with a quest id, so it was skipped at startup and both phases applied to everyone. It is a quest
-- status check (47, complete | rewarded).
UPDATE `conditions` SET `ConditionTypeOrReference`=47, `Comment`='Apply Phase 5533 if Quest 40378 is completed | rewarded'
WHERE `SourceTypeOrReferenceId`=26 AND `SourceGroup`=5533 AND `SourceEntry`=0 AND `ElseGroup`=0 AND `ConditionTypeOrReference`=48 AND `ConditionValue1`=40378;
UPDATE `conditions` SET `ConditionTypeOrReference`=47, `Comment`='Apply Phase 5534 if Quest 40379 is completed | rewarded'
WHERE `SourceTypeOrReferenceId`=26 AND `SourceGroup`=5534 AND `SourceEntry`=0 AND `ElseGroup`=0 AND `ConditionTypeOrReference`=48 AND `ConditionValue1`=40379;
