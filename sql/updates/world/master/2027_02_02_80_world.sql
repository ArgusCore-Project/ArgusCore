-- The Horde Spirit Guide of Twin Peaks (creature 13117, spawn 3000009, map 726) is not part of
-- Love is in the Air. Its spawn id lies in the range of that event's own Stormwind spawns
-- (3000005-3000008, 3000013, 3000014), and the event row for the id was left behind, so the
-- spirit guide stood at its graveyard only while the event ran.
DELETE FROM `game_event_creature` WHERE `eventEntry`=8 AND `guid`=3000009;
