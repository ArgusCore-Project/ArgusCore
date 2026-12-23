-- Mardum (map 1481): what its NPCs say, as on a retail sniff (12.1.7.71586) of an Alliance demon hunter. The sniff has
-- only the chat of Mardum, no movement or combat, so each line's moment is read from its words and its time between the
-- quest steps; every line is the 7.3.5 broadcast text of the same words ("Demonitosi" is the player's name: $n).
-- - Bosses: Doom Commander Beliash, Fel Lord Caza and Prolifica get their aggro and death lines in their scripts;
--   Brood Queen Tyranna her "disappears Into the Shadows" emote.
-- - The Illidari's lines at quest steps, the summoned Ashtongue, Coilskar and Shivarra on arrival and in combat, and the
--   demons' battle cries. How often a demon cries out on a pull (30%) is our choice: the sniff cannot show the pulls.
-- - Not added: Brood Queen Tyranna 95048, Matron Mother Malevolence 97425 and the Demon Hunters 100548/100549 are not
--   spawned; Kor'vas 98460's "Just point me in the right direction." has no clear moment.

DELETE FROM `creature_text` WHERE (`CreatureID` = 98483 AND `GroupID` = 0) OR (`CreatureID` = 98486 AND `GroupID` = 0) OR (`CreatureID` = 98497 AND `GroupID` = 0) OR (`CreatureID` = 95226 AND `GroupID` = 0) OR (`CreatureID` = 93112 AND `GroupID` = 0) OR (`CreatureID` = 96400 AND `GroupID` = 0) OR (`CreatureID` = 94654 AND `GroupID` = 0) OR (`CreatureID` = 95046 AND `GroupID` = 0) OR (`CreatureID` = 93716 AND `GroupID` = 0) OR (`CreatureID` = 97034 AND `GroupID` = 0) OR (`CreatureID` = 97706 AND `GroupID` = 0) OR (`CreatureID` = 96277 AND `GroupID` = 0) OR (`CreatureID` = 96402 AND `GroupID` = 0) OR (`CreatureID` = 96280 AND `GroupID` = 0) OR (`CreatureID` = 97014 AND `GroupID` = 0) OR (`CreatureID` = 96877 AND `GroupID` = 0) OR (`CreatureID` = 96877 AND `GroupID` = 1) OR (`CreatureID` = 96884 AND `GroupID` = 0) OR (`CreatureID` = 96884 AND `GroupID` = 1) OR (`CreatureID` = 96888 AND `GroupID` = 0) OR (`CreatureID` = 94410 AND `GroupID` = 1) OR (`CreatureID` = 93759 AND `GroupID` = 0) OR (`CreatureID` = 93759 AND `GroupID` = 1) OR (`CreatureID` = 98711 AND `GroupID` = 0) OR (`CreatureID` = 98711 AND `GroupID` = 1) OR (`CreatureID` = 99045 AND `GroupID` = 1) OR (`CreatureID` = 93127 AND `GroupID` = 4) OR (`CreatureID` = 96653 AND `GroupID` = 0) OR (`CreatureID` = 97057 AND `GroupID` = 0) OR (`CreatureID` = 97057 AND `GroupID` = 1) OR (`CreatureID` = 97303 AND `GroupID` = 0) OR (`CreatureID` = 93221 AND `GroupID` = 0) OR (`CreatureID` = 93221 AND `GroupID` = 1) OR (`CreatureID` = 93221 AND `GroupID` = 2) OR (`CreatureID` = 96441 AND `GroupID` = 0) OR (`CreatureID` = 96441 AND `GroupID` = 1) OR (`CreatureID` = 96441 AND `GroupID` = 2) OR (`CreatureID` = 98986 AND `GroupID` = 2) OR (`CreatureID` = 93802 AND `GroupID` = 5);
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `SoundPlayType`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(98483, 0, 0, 'We''ll feast on your flesh and devour your soul.', 12, 0, 100, 0, 0, 0, 0, 96656, 0, 'Hellish Imp - aggro'),
(98486, 0, 0, 'Brood Queen Tyranna orders your death.', 12, 0, 100, 0, 0, 0, 0, 98762, 0, 'Wrath Warrior - aggro'),
(98486, 0, 1, 'We will cleanse the universe in fire.', 12, 0, 100, 0, 0, 0, 0, 98766, 0, 'Wrath Warrior - aggro'),
(98486, 0, 2, 'You will not gain the keystone.', 12, 0, 100, 0, 0, 0, 0, 98761, 0, 'Wrath Warrior - aggro'),
(98486, 0, 3, 'My blade will cut through you.', 12, 0, 100, 0, 0, 0, 0, 98763, 0, 'Wrath Warrior - aggro'),
(98497, 0, 0, 'My children will cook you up nicely.', 12, 0, 100, 0, 0, 0, 0, 102146, 0, 'Imp Mother - aggro'),
(95226, 0, 0, 'Your soul will be mine.', 12, 0, 100, 0, 0, 0, 0, 97908, 0, 'Anguish Jailer - aggro'),
(95226, 0, 1, 'So eager to be enslaved.', 12, 0, 100, 0, 0, 0, 0, 97913, 0, 'Anguish Jailer - aggro'),
(95226, 0, 2, 'Into my cage you go.', 12, 0, 100, 0, 0, 0, 0, 97912, 0, 'Anguish Jailer - aggro'),
(93112, 0, 0, 'The fel you wield will not be enough.', 12, 0, 100, 0, 0, 0, 0, 96661, 0, 'Felguard Sentry - aggro'),
(93112, 0, 1, 'Invaders. Warn the Brood Queen!', 12, 0, 100, 0, 0, 0, 0, 94932, 0, 'Felguard Sentry - aggro'),
(96400, 0, 0, 'I''m going to destroy you, little demon hunter.', 12, 0, 100, 0, 0, 0, 0, 97907, 0, 'Mo''arg Brute - aggro'),
(94654, 0, 0, 'Doom!', 12, 0, 100, 0, 0, 0, 0, 96645, 0, 'Doomguard Eradicator - aggro'),
(95046, 0, 0, 'For the Brood Queen.', 12, 0, 100, 0, 0, 0, 0, 96721, 0, 'Eredar Summoner - aggro'),
(93716, 0, 0, 'A fatal mistake, mortal.', 12, 0, 100, 0, 0, 0, 0, 96650, 0, 'Doom Slayer - aggro'),
(97034, 0, 0, 'I live to serve.', 12, 0, 100, 0, 0, 0, 0, 98759, 0, 'Fury Champion - aggro'),
(97706, 0, 0, 'Come closer, my little friend.', 12, 0, 100, 0, 0, 0, 0, 103519, 0, 'Fel Weaver - aggro'),
(96277, 0, 0, 'The fel you wield will not be enough.', 12, 0, 100, 0, 0, 0, 0, 96661, 0, 'Queen''s Centurion - aggro'),
(96402, 0, 0, 'Ahahahahaha! I will cut you down.', 12, 0, 100, 0, 0, 0, 0, 94883, 0, 'Hulking Forgefiend - aggro'),
(96280, 0, 0, 'I''ll burn your kneecaps off.', 12, 0, 100, 0, 0, 0, 0, 96660, 0, 'Volatile Minion - aggro'),
(96280, 0, 1, 'Warn the Brood Queen!', 12, 0, 100, 0, 0, 0, 0, 96659, 0, 'Volatile Minion - aggro'),
(96280, 0, 2, 'Hey! You''re not supposed to be here.', 12, 0, 100, 0, 0, 0, 0, 96657, 0, 'Volatile Minion - aggro'),
(97014, 0, 0, 'Kill the Illidari.', 12, 0, 100, 0, 0, 0, 0, 96720, 0, 'Vile Soulmaster - aggro'),
(96877, 0, 0, 'I am here to assist you.', 12, 0, 100, 0, 0, 0, 0, 99735, 0, 'Ashtongue Stalker - summoned'),
(96877, 0, 1, 'The Battlelord sent me.', 12, 0, 100, 0, 0, 0, 0, 99729, 0, 'Ashtongue Stalker - summoned'),
(96877, 1, 0, 'We will destroy the Burning Legion.', 12, 0, 100, 0, 0, 0, 0, 99731, 0, 'Ashtongue Stalker - aggro'),
(96877, 1, 1, 'It is an honor to kill in Lord Illidan''s name.', 12, 0, 100, 0, 0, 0, 0, 99732, 0, 'Ashtongue Stalker - aggro'),
(96877, 1, 2, 'Lord Illidan commands and I follow.', 12, 0, 100, 0, 0, 0, 0, 99733, 0, 'Ashtongue Stalker - aggro'),
(96884, 0, 0, 'Lady S''theno requested I join you.', 12, 0, 100, 0, 0, 0, 0, 99738, 0, 'Coilskar Sea-Caller - summoned'),
(96884, 0, 1, 'I have come to your aid.', 12, 0, 100, 0, 0, 0, 0, 99744, 0, 'Coilskar Sea-Caller - summoned'),
(96884, 1, 0, 'This demon will die.', 12, 0, 100, 0, 0, 0, 0, 99743, 0, 'Coilskar Sea-Caller - aggro'),
(96884, 1, 1, 'The Legion must be stopped before they burn our world.', 12, 0, 100, 0, 0, 0, 0, 99746, 0, 'Coilskar Sea-Caller - aggro'),
(96884, 1, 2, 'The Coilskar honor their allegiance.', 12, 0, 100, 0, 0, 0, 0, 99745, 0, 'Coilskar Sea-Caller - aggro'),
(96888, 0, 0, 'I serve Illidan.', 12, 0, 100, 0, 0, 0, 0, 99750, 0, 'Shivarra Destroyer - summoned'),
(94410, 1, 0, '$n, over here.', 12, 0, 100, 0, 0, 0, 0, 96441, 0, 'Allari the Souleater - calls the player over'),
(93759, 0, 0, 'I sense greater power within you, $n. Have you stolen a demon''s essence?', 12, 0, 100, 0, 0, 0, 0, 96428, 0, 'Jace Darkweaver - Eye On the Prize turned in'),
(93759, 1, 0, 'Use the crucible to complete the ritual.', 12, 0, 100, 0, 0, 0, 0, 96680, 0, 'Jace Darkweaver - Meeting With the Queen accepted'),
(98711, 0, 0, 'The imp mother is in that cave, right there.', 12, 0, 100, 0, 0, 0, 0, 100666, 0, 'Kor''vas Bloodthorn - The Imp Mother''s Tome accepted'),
(98711, 1, 0, 'I have to go. Kayn''s called me back to handle something. He probably needs help killing a demon.', 12, 0, 100, 0, 0, 0, 0, 98845, 0, 'Kor''vas Bloodthorn - The Imp Mother''s Tome accepted, leaving'),
(99045, 1, 0, 'Whatever you choose, it will feel good to use more of the Legion''s power against them.', 12, 0, 100, 0, 0, 0, 0, 98849, 0, 'Kor''vas Bloodthorn - Fel Secrets accepted'),
(93127, 4, 0, 'Come on, let''s get up there!', 12, 0, 100, 0, 0, 0, 0, 98957, 0, 'Kayn Sunfury - On Felbat Wings accepted'),
(96653, 0, 0, 'Good luck to all of you. I will get the rest of us up there, $n.', 12, 0, 100, 0, 0, 0, 0, 99837, 0, 'Izal Whitemoon - flight to the Fel Hammer'),
(97057, 0, 0, 'I''ll hammer you into shape.', 14, 0, 100, 0, 0, 0, 0, 99170, 0, 'Overseer Brutarg - aggro'),
(97057, 1, 0, 'Stupid, tiny things...', 14, 0, 100, 0, 0, 0, 0, 99167, 0, 'Overseer Brutarg - death'),
(97303, 0, 0, 'Hurry, $n. Use the keystone to activate the portal. We must rejoin the fight at the Black Temple.', 12, 0, 100, 0, 0, 0, 0, 99013, 0, 'Kayn Sunfury - Return to the Black Temple accepted'),
(93221, 0, 0, 'They will die.', 14, 0, 100, 0, 0, 0, 0, 94990, 0, 'Doom Commander Beliash - aggro'),
(93221, 1, 0, 'Get away from that spire!', 14, 0, 100, 0, 0, 0, 0, 103466, 0, 'Doom Commander Beliash - aggro, after'),
(93221, 2, 0, 'You won''t survive Inferno Peak...', 12, 0, 100, 0, 0, 0, 0, 94991, 0, 'Doom Commander Beliash - death'),
(96441, 0, 0, 'Damn your spectral sight!', 14, 0, 100, 0, 0, 0, 0, 98023, 0, 'Fel Lord Caza - aggro'),
(96441, 1, 0, 'My axe never misses its mark.', 14, 0, 100, 0, 0, 0, 0, 103483, 0, 'Fel Lord Caza - first Fel Infusion'),
(96441, 2, 0, 'I would have sundered your forces...', 12, 0, 100, 0, 0, 0, 0, 98274, 0, 'Fel Lord Caza - death'),
(98986, 2, 0, 'They''re stealing our secrets, my queen...', 14, 0, 100, 0, 0, 0, 0, 100841, 0, 'Prolifica - death'),
(93802, 5, 0, '|TInterface\\Icons\\inv_misc_monsterspidercarapace_01:20|t%s disappears |cFFFF0000|Hspell:197414|h[Into the Shadows]|h|r!', 41, 0, 100, 0, 0, 0, 0, 102140, 0, 'Brood Queen Tyranna - Into the Shadows');

UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` IN (93112, 93127, 93716, 93759, 94410, 94654, 95046, 95226, 96277, 96280, 96400, 96402, 96653, 96877, 96884, 96888, 97014, 97034, 97057, 97303, 97706, 98483, 98486, 98497, 98711, 99045) AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND ((`entryorguid` = 98483 AND `id` = 0)
    OR (`entryorguid` = 98486 AND `id` = 0)
    OR (`entryorguid` = 95226 AND `id` = 0)
    OR (`entryorguid` = 93112 AND `id` = 0)
    OR (`entryorguid` = 96400 AND `id` = 0)
    OR (`entryorguid` = 94654 AND `id` = 0)
    OR (`entryorguid` = 95046 AND `id` = 0)
    OR (`entryorguid` = 93716 AND `id` = 0)
    OR (`entryorguid` = 97034 AND `id` = 0)
    OR (`entryorguid` = 97706 AND `id` = 0)
    OR (`entryorguid` = 96277 AND `id` = 0)
    OR (`entryorguid` = 96402 AND `id` = 0)
    OR (`entryorguid` = 96280 AND `id` = 0)
    OR (`entryorguid` = 97014 AND `id` = 0)
    OR (`entryorguid` = 98497 AND `id` = 1)
    OR (`entryorguid` = 96877 AND `id` = 0)
    OR (`entryorguid` = 96884 AND `id` = 0)
    OR (`entryorguid` = 96888 AND `id` = 0)
    OR (`entryorguid` = 96877 AND `id` = 1)
    OR (`entryorguid` = 96884 AND `id` = 1)
    OR (`entryorguid` = 94410 AND `id` = 2)
    OR (`entryorguid` = 93759 AND `id` = 0)
    OR (`entryorguid` = 93759 AND `id` = 1)
    OR (`entryorguid` = 98711 AND `id` = 0)
    OR (`entryorguid` = 98711 AND `id` = 1)
    OR (`entryorguid` = 99045 AND `id` = 3)
    OR (`entryorguid` = 93127 AND `id` = 10)
    OR (`entryorguid` = 96653 AND `id` = 2)
    OR (`entryorguid` = 97057 AND `id` = 0)
    OR (`entryorguid` = 97057 AND `id` = 1)
    OR (`entryorguid` = 97303 AND `id` = 0));
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`, `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_param_string`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(98483, 0, 0, 0, '', 4, 0, 30, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'On aggro - Talk 0'),
(98486, 0, 0, 0, '', 4, 0, 30, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'On aggro - Talk 0'),
(95226, 0, 0, 0, '', 4, 0, 30, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'On aggro - Talk 0'),
(93112, 0, 0, 0, '', 4, 0, 30, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'On aggro - Talk 0'),
(96400, 0, 0, 0, '', 4, 0, 30, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'On aggro - Talk 0'),
(94654, 0, 0, 0, '', 4, 0, 30, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'On aggro - Talk 0'),
(95046, 0, 0, 0, '', 4, 0, 30, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'On aggro - Talk 0'),
(93716, 0, 0, 0, '', 4, 0, 30, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'On aggro - Talk 0'),
(97034, 0, 0, 0, '', 4, 0, 30, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'On aggro - Talk 0'),
(97706, 0, 0, 0, '', 4, 0, 30, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'On aggro - Talk 0'),
(96277, 0, 0, 0, '', 4, 0, 30, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'On aggro - Talk 0'),
(96402, 0, 0, 0, '', 4, 0, 30, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'On aggro - Talk 0'),
(96280, 0, 0, 0, '', 4, 0, 30, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'On aggro - Talk 0'),
(97014, 0, 0, 0, '', 4, 0, 30, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'On aggro - Talk 0'),
(98497, 0, 1, 0, '', 4, 0, 30, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Imp Mother - On aggro - Talk 0'),
(96877, 0, 0, 0, '', 54, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 7, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'On just summoned - Talk 0 to summoner'),
(96884, 0, 0, 0, '', 54, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 7, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'On just summoned - Talk 0 to summoner'),
(96888, 0, 0, 0, '', 54, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 7, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'On just summoned - Talk 0 to summoner'),
(96877, 0, 1, 0, '', 4, 0, 30, 0, 0, 0, 0, 0, 0, '', 1, 1, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'On aggro - Talk 1'),
(96884, 0, 1, 0, '', 4, 0, 30, 0, 0, 0, 0, 0, 0, '', 1, 1, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'On aggro - Talk 1'),
(94410, 0, 2, 0, '', 10, 0, 100, 0, 1, 20, 60000, 60000, 0, '', 1, 1, 0, 0, 0, 0, 0, 0, NULL, 7, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Allari the Souleater - On player in sight (Set Them Free not taken) - Talk 1'),
(93759, 0, 0, 0, '', 20, 0, 100, 0, 39049, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 7, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Jace Darkweaver - On Eye On the Prize turned in - Talk 0'),
(93759, 0, 1, 0, '', 19, 0, 100, 0, 39050, 0, 0, 0, 0, '', 1, 1, 0, 0, 0, 0, 0, 0, NULL, 7, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Jace Darkweaver - On Meeting With the Queen accepted - Talk 1'),
(98711, 0, 0, 0, '', 19, 0, 100, 0, 40222, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 7, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Kor''vas Bloodthorn - On The Imp Mother''s Tome accepted - Talk 0'),
(98711, 0, 1, 0, '', 52, 0, 100, 0, 0, 98711, 0, 0, 0, '', 1, 1, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Kor''vas Bloodthorn - On text 0 over - Talk 1'),
(99045, 0, 3, 0, '', 19, 0, 100, 0, 40051, 0, 0, 0, 0, '', 1, 1, 0, 0, 0, 0, 0, 0, NULL, 7, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Kor''vas Bloodthorn - On Fel Secrets accepted - Talk 1'),
(93127, 0, 10, 0, '', 19, 0, 100, 0, 39663, 0, 0, 0, 0, '', 1, 4, 0, 0, 0, 0, 0, 0, NULL, 7, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Kayn Sunfury - On On Felbat Wings accepted - Talk 4'),
(96653, 0, 2, 0, '', 62, 0, 100, 0, 18776, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 7, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Izal Whitemoon - On gossip option 0 selected - Talk 0 to invoker'),
(97057, 0, 0, 0, '', 4, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Overseer Brutarg - On aggro - Talk 0'),
(97057, 0, 1, 0, '', 6, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 1, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Overseer Brutarg - On death - Talk 1'),
(97303, 0, 0, 0, '', 19, 0, 100, 0, 38729, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, NULL, 7, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 'Kayn Sunfury - On Return to the Black Temple accepted - Talk 0');

-- Allari calls the player over until Set Them Free is taken
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 22 AND `SourceGroup` = 3 AND `SourceEntry` = 94410 AND `SourceId` = 0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(22, 3, 94410, 0, 0, 47, 0, 38759, 1, 0, '', 0, 0, 0, '', 'Allari the Souleater: calls the player over while Set Them Free is not taken');
