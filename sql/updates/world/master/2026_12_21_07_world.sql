-- Necessary Roughness (24502)
-- 70016 Bilgewater Buccaneer: the ride aura brings the eight sharks 5 s after boarding and clears them on leaving
DELETE FROM `spell_script_names` WHERE `spell_id` = 70016 AND `ScriptName` = 'spell_kezan_necessary_roughness_ride';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(70016, 'spell_kezan_necessary_roughness_ride');
