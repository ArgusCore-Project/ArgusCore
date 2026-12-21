-- Warlock/Demonology: Implosion (196277) - commands all active Wild Imp pets to fly to the
-- target and explode. Entirely missing from ArgusCore. Implemented fresh, using an
-- independently-confirmed Wild Imp creature entry (55659).
DELETE FROM `spell_script_names` WHERE `spell_id` = 196277 AND `ScriptName` = 'spell_warl_implosion';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(196277, 'spell_warl_implosion');
