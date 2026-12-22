-- Life of the Party (14113, 14153)
-- Three partygoer spots held a 35175 and a 35186 on top of each other. Retail has one partygoer per spot, of either
-- entry (a served one is later replaced by a new one, sometimes of the other entry), so one of each pair goes.
DELETE FROM `creature` WHERE `guid` IN (252338, 252353, 252363) AND `id` = 35186;
DELETE FROM `creature_addon` WHERE `guid` IN (252338, 252353, 252363);

-- The five party buttons only work on a partygoer that wants exactly that, with the retail error texts otherwise
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'spell_kezan_life_of_the_party_serve';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(66909, 'spell_kezan_life_of_the_party_serve'),
(66910, 'spell_kezan_life_of_the_party_serve'),
(66911, 'spell_kezan_life_of_the_party_serve'),
(66912, 'spell_kezan_life_of_the_party_serve'),
(66913, 'spell_kezan_life_of_the_party_serve');
