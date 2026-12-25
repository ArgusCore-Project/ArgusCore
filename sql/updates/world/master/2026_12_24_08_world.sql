-- Don't Go Into The Light! (14239): Summon Doc Zapnozzle (69018) had no target, so the Doc never came.
-- Retail summons him at this spot in the water off the crash beach.
DELETE FROM `spell_target_position` WHERE `ID` = 69018;
INSERT INTO `spell_target_position` (`ID`, `EffectIndex`, `OrderIndex`, `MapID`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `VerifiedBuild`) VALUES
(69018, 0, 0, 648, 551.2049, 3260.382, 0.48568, 5.642767, 0);

-- Doc Zapnozzle (36608) swims in and out on retail: the client only plays the swim animation for a unit that can swim.
-- Retail unit flags 0x8308; CAN_SWIM | IMMUNE_TO_PC | IMMUNE_TO_NPC here (the summon sets the rest).
UPDATE `creature_template` SET `unit_flags` = `unit_flags` | 0x8000 | 0x100 | 0x200 WHERE `entry` = 36608;

-- Don't Go Into the Light! (14239) is an auto-complete quest: it is offered through its starter, and the Doc was only its ender.
DELETE FROM `creature_queststarter` WHERE `id` = 36608 AND `quest` = 14239;
INSERT INTO `creature_queststarter` (`id`, `quest`) VALUES (36608, 14239);
