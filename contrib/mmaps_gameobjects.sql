-- Writes the list mmaps_generator reads with --gameObjectInput: the game objects that stand
-- in the world for everybody and for good, so that the movement mesh knows the floor they
-- give and the wall they are.
--
--   mysql -N -B -u<user> -p <world database> < contrib/mmaps_gameobjects.sql > gameobjects.txt
--   mmaps_generator --gameObjectInput gameobjects.txt
--
-- Left out, because they are not there for everybody or not for good:
--   - every type but scenery (5 generic, 7 chair, 8 spell focus, 9 text, 19 mailbox,
--     23 meeting stone, 34 guild bank): doors open, chests and nodes are taken, transports move
--   - spawns of a game event or a pool, in a phase or a terrain swap, or not spawned at start
SELECT g.`map`, g.`position_x`, g.`position_y`, g.`position_z`,
       g.`rotation0`, g.`rotation1`, g.`rotation2`, g.`rotation3`, t.`size`, t.`displayId`
FROM `gameobject` g
JOIN `gameobject_template` t ON t.`entry` = g.`id`
WHERE t.`type` IN (5, 7, 8, 9, 19, 23, 34)
  AND t.`displayId` <> 0
  AND g.`PhaseId` = 0 AND g.`PhaseGroup` = 0 AND g.`terrainSwapMap` = -1
  AND g.`spawntimesecs` >= 0
  AND NOT EXISTS (SELECT 1 FROM `game_event_gameobject` e WHERE e.`guid` = g.`guid`)
  AND NOT EXISTS (SELECT 1 FROM `pool_members` p WHERE p.`type` = 1 AND p.`spawnId` = g.`guid`)
ORDER BY g.`map`, g.`guid`;
