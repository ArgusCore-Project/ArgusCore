-- Cluster Cluck (24671): right-clicking a Wild Clucker (38111) puts the Remote Control Fireworks (71170) on it, as the retail
-- client does by using the quest item on a right-click. The 7.3.5 client needs the spellclick flag for that; the click is only
-- offered with the quest open and the Remote Control Fireworks (52712) in the bags
UPDATE `creature_template` SET `npcflag`=`npcflag`|16777216 WHERE `entry`=38111;

DELETE FROM `npc_spellclick_spells` WHERE `npc_entry`=38111 AND `spell_id`=71170;
INSERT INTO `npc_spellclick_spells` (`npc_entry`, `spell_id`, `cast_flags`, `user_type`) VALUES
(38111, 71170, 1, 0);

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=18 AND `SourceGroup`=38111 AND `SourceEntry`=71170;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`,
    `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(18, 38111, 71170, 0, 0, 9, 0, 24671, 0, 0, 0, 0, 0, '', 'Wild Clucker: Remote Control Fireworks click only with Cluster Cluck (24671) taken and not complete'),
(18, 38111, 71170, 0, 0, 2, 0, 52712, 1, 0, 0, 0, 0, '', 'Wild Clucker: Remote Control Fireworks click only with Remote Control Fireworks (52712) in the bags');
