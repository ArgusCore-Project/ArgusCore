-- Lost Isles vendors as a user-supplied list of the zone gives them: Chawg at the cliff camp (36464) had nothing for sale and now
-- sells the same armor as the other two Chawgs; Brett "Coins" McQuid in town (38381) sells food and drink only, no throwing weapons.
DELETE FROM `npc_vendor` WHERE `entry`=36464;
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`BonusListIDs`,`PlayerConditionID`,`IgnoreFiltering`,`VerifiedBuild`)
SELECT 36464,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`BonusListIDs`,`PlayerConditionID`,`IgnoreFiltering`,0 FROM `npc_vendor` WHERE `entry`=36432;
DELETE FROM `npc_vendor` WHERE `entry`=38381 AND `item` IN (49257,49258) AND `type`=1;
