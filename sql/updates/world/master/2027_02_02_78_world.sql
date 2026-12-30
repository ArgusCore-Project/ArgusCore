-- Six Dungeon Finder dungeons could not be finished: the encounter that LFGDungeons
-- names as the last one had no kill credit, and no instance script carries it.
-- The creature is the one spawned in that dungeon whose name is the name of the
-- DungeonEncounter row (matched by name, not taken from a capture).
DELETE FROM `instance_encounters` WHERE `entry` IN (1425, 1430, 1661, 1666, 1672, 1948);
INSERT INTO `instance_encounters` (`entry`, `creditType`, `creditEntry`, `lastEncounterDungeon`, `comment`) VALUES
(1425, 0, 3977, 0, 'Scarlet Monastery - High Inquisitor Whitemane'),
(1430, 0, 59080, 0, 'Scholomance - Darkmaster Gandling'),
(1661, 0, 4421, 0, 'Razorfen Kraul - Charlga Razorflank'),
(1666, 0, 7358, 0, 'Razorfen Downs - Amnennar the Coldbringer'),
(1672, 0, 75158, 0, 'Blackfathom Deeps - Aku''mai'),
(1948, 0, 17882, 0, 'The Underbog - The Black Stalker');

-- Razorfen Kraul: journal encounter 901 (Charlga Razorflank) is the last one of
-- LFG dungeon 16 and had no dungeon encounter assigned.
DELETE FROM `instance_final_encounter` WHERE `JournalEncounterID` = 901;
INSERT INTO `instance_final_encounter` (`JournalEncounterID`, `FinalDungeonEncounterID`, `Comment`) VALUES
(901, 1661, 'Razorfen Kraul - Charlga Razorflank');
