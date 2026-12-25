-- Foolish Endeavors (11705): Shadowstalker Getry gave the quest credit by casting spell 347365, which the 7.3.5 client does not
-- have, so the row was skipped and the linked line after it never played. The quest has no objectives and completes as an event
-- (flag 0x2), so Getry now completes it directly for the players he stored on accept, then says his line.
UPDATE `smart_scripts` SET `action_type`=152, `action_param1`=11705, `comment`='Shadowstalker Getry - On data 1 3 set - Complete Foolish Endeavors for stored players'
    WHERE `entryorguid`=25729 AND `source_type`=0 AND `id`=21 AND `action_type`=11 AND `action_param1`=347365;
