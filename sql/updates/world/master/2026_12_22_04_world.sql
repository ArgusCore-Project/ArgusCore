-- Assault on Mardum (39279), the Mardum lowlands' bonus objective: added on entering its areas and rewarded when the bar
-- is full (quest_mardum_assault_on_mardum, player_mardum_assault_on_mardum); its Fel Spreaders (97142) are destroyed
-- by their spellclick, Destroying Fel Spreader (191827), which had no effect.
DELETE FROM `quest_template_addon` WHERE `ID` = 39279;
INSERT INTO `quest_template_addon` (`ID`, `ScriptName`) VALUES
(39279, 'quest_mardum_assault_on_mardum');

DELETE FROM `spell_script_names` WHERE `spell_id` = 191827;
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(191827, 'spell_mardum_destroying_fel_spreader');
