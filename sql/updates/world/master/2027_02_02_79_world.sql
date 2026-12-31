-- The Wakening (24960): Lilian Voss, Marshal Redpath and Valdred Moray stand in Deathknell all year.
-- Their spawns (3000010, 3000011, 3000012) share their ids with a block of Love is in the Air spawns
-- and were listed for that event (8), so they were only in the world while it ran.
DELETE FROM `game_event_creature` WHERE `eventEntry`=8 AND `guid` IN (3000010,3000011,3000012);
