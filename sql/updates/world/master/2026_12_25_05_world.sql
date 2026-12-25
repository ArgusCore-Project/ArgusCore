-- Miner Troubles: Summon Frightened Miner (68059) now summons at a DB destination (spell correction), so the implicit target
-- condition on a nearby Frightened Miner no longer applies and only logged a startup error.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceGroup`=1 AND `SourceEntry`=68059;
