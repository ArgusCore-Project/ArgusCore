-- Kezan, Fourth and Goal: texts as on retail (gameplay video of the quest; the sniff has no chat)
-- 37213 Bilgewater Buccaneer: the order when the field-goal shredder is boarded
-- 48572 Deathwing: his yell as he turns over the pitch, and the line shown as he comes back
DELETE FROM `creature_text` WHERE `CreatureID` IN (37213,48572);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(37213,0,0,'Kick the Footbomb between the smokestacks up and behind the opposing goal!',42,0,100,0,0,0,0,37050,0,'Bilgewater Buccaneer to Player'),
(48572,0,0,'The sun has set on this mortal world, fools. Make peace with your end, for the hour of twilight falls!',14,0,100,0,0,0,0,48816,0,'Deathwing'),
(48572,1,0,'What did that dragon do to Mount Kajaro?!!!',42,0,100,0,0,0,0,37041,0,'Deathwing to Player');
