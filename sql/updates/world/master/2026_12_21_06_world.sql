-- Fourth and Goal (24503, 28414)
-- 48572 Deathwing is seen from the whole map (UNIT_FLAG2_INFINITE_AOI on a retail sniff, 12.1.7.71586). Without it he
-- vanished from view once his flight took him a few hundred yards west and up, so the flyover broke off halfway.
DELETE FROM `creature_template_addon` WHERE `entry` = 48572;
INSERT INTO `creature_template_addon` (`entry`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`,
`PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(48572, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 5, '');

-- 28414, the copy of Fourth and Goal Coach Crosscheck gives when the one offered after Necessary Roughness is passed up, has
-- no completion text and turned in with an empty window. Reconstructed: it takes the text of 24503, the same quest.
DELETE FROM `quest_offer_reward` WHERE `ID` = 28414;
INSERT INTO `quest_offer_reward` (`ID`, `Emote1`, `Emote2`, `Emote3`, `Emote4`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `EmoteDelay4`,
`RewardText`, `VerifiedBuild`)
SELECT 28414, `Emote1`, `Emote2`, `Emote3`, `Emote4`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `EmoteDelay4`, `RewardText`, 0
FROM `quest_offer_reward` WHERE `ID` = 24503;
