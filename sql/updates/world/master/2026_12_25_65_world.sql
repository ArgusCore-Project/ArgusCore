-- Bilgewater Cartel Represent (24858): a used Naga Banner (202133) is gone (it comes back with its 2 minute spawn timer), and the
-- Bilgewater Cartel banner (202134) from Bilgewater Cartel Banner (71857) goes up where it stood, on the ELM General Purpose Bunny
-- (23837) that marks each banner, instead of at the player's feet (retail sniff)
UPDATE `gameobject_template` SET `Data5`=1 WHERE `entry`=202133;

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=71857;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`,
    `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(13, 1, 71857, 0, 0, 31, 0, 3, 23837, 0, 0, 0, 0, '', 'Bilgewater Cartel Banner: put the banner on the nearest ELM General Purpose Bunny');
