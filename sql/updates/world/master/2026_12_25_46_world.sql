-- Up, Up & Away! (14244): the Rocket Sling (196439) offers its "Up, Up & Away!" gossip option only while the quest is open
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=10808 AND `SourceEntry`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`,
    `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(15, 10808, 0, 0, 0, 9, 0, 14244, 0, 0, 0, 0, 0, '', 'Rocket Sling: show gossip option "Up, Up & Away!" only with quest 14244 taken and not complete');
