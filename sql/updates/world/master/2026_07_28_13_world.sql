-- Paladin: bind five more newly-implemented spells found while resuming the class-diff sweep after
-- it was previously "wrapped up" - Avenger's Shield (31935, boosts damage to the primary target
-- when First Avenger - 203776 - is talented; an old Grand Crusader-proc-removal half was
-- deliberately NOT implemented, since ArgusCore's existing spell_pal_grand_crusader is
-- already a modern DB2-proc-driven cooldown reset with no separate "proc buff" to consume), Crusade
-- (231895, Retribution's Avenging Wrath replacement - grows in power per Holy Power spent while
-- active), Judgment of Light (183778) plus its proc half (196941, heals the paladin for personally
-- damaging a judged target), Holy Wrath (210220, damage scaling with the caster's own missing
-- health, read from the spell's own per-target-type DB2 effects), and Light of the Protector /
-- Hand of the Protector (184092 / 213652, a self-heal scaling with the caster's own missing
-- health). Cleanse was deliberately skipped: the "nothing to dispel" check is already handled
-- generically by the engine's own dispel path.
--
-- Also confirmed as false positives during this pass, no change needed: Crusader Strike (already
-- covered - its own script only ever existed to manually reduce Holy Shock/Light of Dawn cooldown
-- when Crusader's Might was talented, which ArgusCore already implements the other way around as a
-- DB2 proc-driven aura), Flash of Light (already covered - no manual strip of the
-- Infusion of Light buff on cast is needed, as ArgusCore's Infusion of Light is charge/DB2-driven and
-- consumes itself), Activate Forbearance (already covered - ArgusCore already applies Forbearance
-- inline from each of Blessing of Protection/Divine Shield/Lay on Hands individually; not worth
-- refactoring into a single helper purely for its own sake).
--
-- Still deliberately deferred: Word of Glory (needs its Holy Power accounting reworked around the
-- GetPowerTypeCostAmount() idiom before it's safe to port - see the prior Greater Blessing of
-- Kings/Light of the Martyr entry), The Fires of Justice (a Word of Glory-cost-discount proc gate
-- that would be inert dead code until Word of Glory itself is implemented), and Aura of Sacrifice
-- (needs new custom AreaTrigger infrastructure - see the prior Bastion of Light/Divine
-- Intervention/Blade of Wrath/Seraphim entry).
--
-- No existing spell_script_names rows for any of these seven spell ids anywhere in this repo's SQL
-- or the base world dump.

DELETE FROM `spell_script_names` WHERE `ScriptName` IN
(
    'spell_pal_avengers_shield',
    'spell_pal_crusade',
    'spell_pal_judgment_of_light',
    'spell_pal_judgment_of_light_proc',
    'spell_pal_holy_wrath',
    'spell_pal_light_of_the_protector',
    'spell_pal_hand_of_the_protector'
);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(31935, 'spell_pal_avengers_shield'),
(231895, 'spell_pal_crusade'),
(183778, 'spell_pal_judgment_of_light'),
(196941, 'spell_pal_judgment_of_light_proc'),
(210220, 'spell_pal_holy_wrath'),
(184092, 'spell_pal_light_of_the_protector'),
(213652, 'spell_pal_hand_of_the_protector');
