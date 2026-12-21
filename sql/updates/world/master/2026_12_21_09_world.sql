-- Kezan, Fourth and Goal: the field-goal shredder (37213) starts aimed at the retail pitch (sniff 12.1.7.71586: 0.6632251,
-- the MouseLookOffsetPitch of vehicle 579) instead of its lowest pitch
DELETE FROM `vehicle_template` WHERE `creatureId`=37213;
INSERT INTO `vehicle_template` (`creatureId`,`despawnDelayMs`,`Pitch`,`CustomFlags`) VALUES
(37213,0,0.6632251,0);
