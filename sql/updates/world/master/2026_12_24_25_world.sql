-- Meet Me Up Top (14326) comes only from the caged Thrall (36145): the switch from phase 172 to 179 is keyed to taking it, so
-- a player who abandons it is back in front of the cage to take it again.
DELETE FROM `creature_queststarter` WHERE `id`=36161 AND `quest`=14326;
