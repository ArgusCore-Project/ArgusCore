-- Script bindings with no C++ script behind them (startup error "referenced by the database, but does not exist in the core").
-- Earlier updates removed most of these bindings together with their scripts, but the older world base dump still carries them, so
-- they come back on a database built from it. Every binding below was checked against the 7.3.5 client data:
--  * scripts removed on purpose, the spell works from its own data or another script now does the job:
--    spell_dh_fel_barrage_damage, spell_dk_asphyxiate, spell_dk_dark_transformation_form, spell_hun_explosive_shot,
--    spell_hun_last_stand_pet, spell_mage_arcane_blast, spell_mage_prismatic_barrier, spell_pal_light_of_dawn_trigger,
--    spell_rog_grand_melee, spell_sha_fury_of_air, spell_sha_icefury, spell_sha_resonance_effect, spell_warl_seduction,
--    spell_warr_defensive_stance, spell_warr_last_stand, spell_warr_safeguard, spell_warr_wrecking_ball_effect,
--    spell_halion_summon_exit_portals (bound to 123456, a test spell);
--  * Soul Reaper (130736): the strike is native and the Haste stacks come from the Festering Wound burst scripts; the other two
--    ids (130735, 114866) are not in the 7.3.5 client;
--  * Celestial Alignment / Incarnation: Chosen of Elune (194223, 102560): damage and Astral Power bonus are plain auras;
--  * Apothecary cologne / perfume spill (68614, 68798): the ground zones are areatrigger scripts (8752, 8753);
--  * mechanics the 7.3.5 client does not have: Cloaked in Shadows (on Vanish), Shot in the Dark (on Stealth / Shadow Dance),
--    Spirit Wolf (on Ghost Wolf), Thorim's Invocation (on Lightning Bolt, Chain Lightning, Windstrike), Death's Embrace on
--    Drain Life (7.3.5 Death's Embrace covers the damage over time spells and Drain Soul, scripted on those);
--  * npc_prof_blacksmith / npc_prof_leather / npc_prof_tailor: those specializations are not in 7.3.5 (only the alchemy ones).
DELETE FROM `spell_script_names` WHERE `ScriptName` IN (
'spell_dh_fel_barrage_damage','spell_dk_asphyxiate','spell_dk_dark_transformation_form','spell_hun_explosive_shot',
'spell_hun_last_stand_pet','spell_mage_arcane_blast','spell_mage_prismatic_barrier','spell_pal_light_of_dawn_trigger',
'spell_rog_grand_melee','spell_sha_fury_of_air','spell_sha_icefury','spell_sha_resonance_effect','spell_warl_seduction',
'spell_warr_defensive_stance','spell_warr_last_stand','spell_warr_safeguard','spell_warr_wrecking_ball_effect',
'spell_halion_summon_exit_portals','spell_dk_soul_reaper','spell_dru_celestial_alignment','spell_apothecary_cologne_spill',
'spell_apothecary_perfume_spill','spell_rog_cloaked_in_shadows','spell_rog_shot_in_the_dark','spell_rog_shot_in_the_dark_buff',
'spell_sha_spirit_wolf','spell_sha_thorims_invocation_primer','spell_sha_thorims_invocation_trigger',
'spell_warl_deaths_embrace_drain_life');
UPDATE `creature_template` SET `ScriptName`='' WHERE `ScriptName` IN ('npc_prof_blacksmith','npc_prof_leather','npc_prof_tailor');
