-- Warchief's Revenge (14243): the Rope Ladders on the side of Thrall's boat (196396, 196397) did nothing, so a player who fell
-- into the water could not get back aboard. The ladder casts Rope Ladder A / B - Cover (68838 / 68840), which makes the player
-- climb with Rope Ladder A / B (68488 / 68489, a jump to a fixed spot). The landing spots are deck points the player walked
-- over in the retail sniff, next to each ladder (our choice: the sniff has no climb); the facing is the spell's own.
DELETE FROM `spell_script_names` WHERE `spell_id` IN (68838, 68840) AND `ScriptName`='spell_lost_isles_rope_ladder_cover';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(68838,'spell_lost_isles_rope_ladder_cover'),
(68840,'spell_lost_isles_rope_ladder_cover');

DELETE FROM `spell_target_position` WHERE `ID` IN (68488, 68489);
INSERT INTO `spell_target_position` (`ID`,`EffectIndex`,`OrderIndex`,`MapID`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`VerifiedBuild`) VALUES
(68488,0,0,648,974.01,3817.40,8.91,5.72545,0),
(68489,0,0,648,982.27,3814.18,5.46,2.69379,0);
