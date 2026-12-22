-- Trading Up (24741): Wild Clucker Eggs (56576) puts the Wild Clucker Egg into the nearest Raptor Trap, and the Raptor Egg
-- the player summons when a Spiny Raptor takes the bait (66726) appears in that trap. Both spells target the nearest
-- object of an entry; without a condition the egg landed at the player's feet and no raptor came.
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'npc_lost_isles_wild_clucker_egg' WHERE `entry` = 38195;

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` IN (56576, 66726);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`,
    `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(13, 1, 56576, 0, 0, 31, 0, 5, 201972, 0, 0, 0, 0, '', 'Wild Clucker Eggs: summon the egg in a Raptor Trap'),
(13, 1, 66726, 0, 0, 31, 0, 5, 201972, 0, 0, 0, 0, '', 'Trading Up: Summon Spiny Raptor Egg in the Raptor Trap');
