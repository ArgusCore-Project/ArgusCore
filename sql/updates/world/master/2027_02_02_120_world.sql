-- Lost Isles: soldiers, guards and natives stand ready.
-- Animation and stand state of each spawn from a retail sniff (12.1.7.71586), taken
-- only where the spawn stands on the sniffed spot and kept that state while in view.
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 375 WHERE `guid` IN (390926); -- SI:7 Operative
UPDATE `creature_addon` SET `StandState` = 1, `emote` = 0 WHERE `guid` IN (391201, 391214, 391226, 391227, 391228, 391229, 391232, 391233, 391245, 391250, 391253, 391254, 391256, 391257); -- Alliance Sailor
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 29 WHERE `guid` IN (391243); -- Alliance Sailor
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 214 WHERE `guid` IN (394404); -- Bamm Megabomb
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 333 WHERE `guid` IN (394557); -- Assistant Greely
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 375 WHERE `guid` IN (391565, 391567, 391707, 391737, 391738, 391740, 391741, 391753); -- Vashj'elan Warrior
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 333 WHERE `guid` IN (392611); -- Brett "Coins" McQuid
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 333 WHERE `guid` IN (394980); -- Sassy Hardwrench
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 333 WHERE `guid` IN (392679); -- Ace
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 333 WHERE `guid` IN (394396); -- Maxx Avalanche
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 375 WHERE `guid` IN (394402); -- Sister Goldskimmer
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 333 WHERE `guid` IN (394400); -- Slinky Sharpshiv
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 333 WHERE `guid` IN (391595, 391606, 393387, 393389, 393432); -- Oomlot Tribesman
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 333 WHERE `guid` IN (393079); -- Izzy
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 333 WHERE `guid` IN (394554); -- Coach Crosscheck
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 376 WHERE `guid` IN (391841, 391847, 391849, 391864, 391865, 391867, 391868, 391916, 391933, 391935, 391937, 391938); -- Oostan Headhunter
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 375 WHERE `guid` IN (392458, 392461, 392462, 392467, 392469, 392470, 392473, 392480); -- Orc Battlesworn
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 333 WHERE `guid` IN (394983); -- Chawg
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 333 WHERE `guid` IN (394867, 394868, 394869, 394974, 394975, 394977, 394978, 394981, 394985); -- Orc Survivor
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 214 WHERE `guid` IN (392459, 392460, 392464, 392468, 392478, 392479, 394785, 394787, 394788, 394790, 394791, 395025, 395026, 395027, 395029); -- Orc Scout
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 333 WHERE `guid` IN (394299); -- Commander Arrington
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 375 WHERE `guid` IN (394405, 394409, 394416, 394419, 394427, 394429, 394438, 394444, 394460, 394522); -- Brute Overseer
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 333 WHERE `guid` IN (394752, 394754, 394755, 394769, 394772, 394781, 394797, 394805, 394809, 394814, 394819, 394828, 394855, 394860); -- Southsea Mercenary
UPDATE `creature_addon` SET `StandState` = 0, `emote` = 375 WHERE `guid` IN (395030, 395031, 395032, 395033, 395034, 395039, 395068, 395087); -- Orc Battlesworn
