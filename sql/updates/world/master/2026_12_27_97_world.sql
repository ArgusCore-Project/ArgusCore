-- Emerald Singer (64442): all 22 spawns stood still.
-- Retail sniff: the spawns roam around their spot; the farthest point from the centre of each spawn's sniffed moves is
-- 17.9 yd in the median (16.3-21.0 yd for the middle half), so the roam distance is set to 18 yd.
UPDATE `creature` SET `MovementType`=1, `wander_distance`=18 WHERE `id`=64442 AND `MovementType`=0;
