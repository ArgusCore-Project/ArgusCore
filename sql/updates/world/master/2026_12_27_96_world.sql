-- Long-Eared Mink (64439): all 50 spawns stood still.
-- Retail sniff: the spawns roam around their spot; the farthest point from the centre of each spawn's sniffed moves is
-- 15.4 yd in the median (13.8-17.8 yd for the middle half), so the roam distance is set to 15 yd.
UPDATE `creature` SET `MovementType`=1, `wander_distance`=15 WHERE `id`=64439 AND `MovementType`=0;
