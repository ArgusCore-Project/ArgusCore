-- Frozen in Time (39685): the Vault of Ice icicles (246418) were spawned twice on the same spot (6002428 and 14680210),
-- so only the nearest one closed over Ash'golm and the other stayed open. Keep one.
DELETE FROM `gameobject_addon` WHERE `guid` = 14680210;
DELETE FROM `gameobject` WHERE `guid` = 14680210;
