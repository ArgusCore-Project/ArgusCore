-- Master Shang Xi (54786) at the Temple of Five Dawns: he did not greet Huo.
-- Retail sniff 15:17:24: when the player brings Huo through area trigger 7835 (The Passion of Shen-zin Su, 29423, in
-- progress) he says "Welcome, Huo. The people have missed your warmth." (broadcast text 60608, sound 27788, emote 2).
-- The trigger already makes the player cast 105090; the line is linked behind it and shares its quest condition.
DELETE FROM `creature_text` WHERE `CreatureID`=54786 AND `GroupID`=0;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(54786,0,0,'Welcome, Huo. The people have missed your warmth.',12,0,100,2,0,27788,0,60608,0,'Master Shang Xi');

UPDATE `smart_scripts` SET `link`=1 WHERE `entryorguid`=7835 AND `source_type`=2 AND `id`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=7835 AND `source_type`=2 AND `id`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(7835,2,1,0,61,0,100,0,0,0,0,0,0,1,0,0,1,19,54786,60,0,'Areatrigger (Temple of Five Dawns) - Linked - Master Shang Xi Talk 0');
