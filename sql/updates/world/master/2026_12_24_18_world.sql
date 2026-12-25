-- Capturing the Unknown (14031): the player casts the KTC Snapflash flash on the sight itself, as retail does, so the
-- bunny the player looks through no longer has a script.
DELETE FROM `spell_script_names` WHERE `spell_id`=70641 AND `ScriptName`='spell_lost_isles_ctu_bind_sight';
