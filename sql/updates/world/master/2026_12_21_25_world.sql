-- Kezan Partygoer in Gallywix's pool (35185): retail sends it with UNIT_FLAG_CAN_SWIM (0x8000), so the ones in the water
-- swim; without it they walked on the bottom of the pool.
UPDATE `creature_template` SET `unit_flags` = `unit_flags` | 0x8000 WHERE `entry` = 35185;
