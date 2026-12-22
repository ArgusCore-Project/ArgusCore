-- Map 648 (Kezan and the Lost Isles): spawns that stay when the chapter phase changes.
-- On a retail sniff of the whole map (12.1.7.71586) the client keeps these objects through a phase change: they are
-- not removed and not created again, so they are in both phases. Here each sat in the first phase only and vanished.
-- They take the phase group of the phases they were seen in (PhaseXPhaseGroup). The 20 Fiery Boulder bunnies of
-- chapter 3 keep casting Fiery Boulder through chapters 4 and 5 on retail: phase group 563 (382-384).

-- ELM General Purpose Bunny at the mailbox (24021): phases 179, 180
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=476 WHERE `id`=24021 AND `guid` IN (391489);
-- Foreman Dampwick (34872): phases 383, 384
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=571 WHERE `id`=34872 AND `guid` IN (252826);
-- Kezan Partygoers (35235): phases 381-384
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=570 WHERE `id`=35235 AND `guid` IN (
252671, 252672, 252673, 252674, 252677, 252679, 252684, 252692, 252694, 252698, 252701, 252706, 252708, 252716, 252719, 252720,
252723, 252724, 252725, 252729, 252730, 252732, 252736, 252738, 252742, 252743, 252744, 252746, 252747, 252750, 252753, 252755,
252756, 252759, 252761, 252762);
-- Kezan Partygoers (35235): phases 381-383
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=569 WHERE `id`=35235 AND `guid` IN (252680);
-- Kezan Partygoers (35236): phases 382, 383
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=564 WHERE `id`=35236 AND `guid` IN (252773, 252774, 252776, 252779, 252787, 252792, 252802, 252807);
-- Kezan Partygoers (35238): phases 381-383
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=569 WHERE `id`=35238 AND `guid` IN (
252690, 252717, 252727, 252737, 252740, 252741, 252745, 252752, 252754, 252763);
-- Brute Enforcers (35304): phases 383, 384
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=571 WHERE `id`=35304 AND `guid` IN (252839, 252840);
-- Scout Brax (36112): phases 171, 172
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=367 WHERE `id`=36112 AND `guid` IN (390895);
-- Jumping Monkey (36383): phases 171, 172
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=367 WHERE `id`=36383 AND `guid` IN (44000289);
-- ELM General Purpose Bunny Infinite (37490): phases 382, 383
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=564 WHERE `id`=37490 AND `guid` IN (252796);
-- KTC Waitress (49338): phases 382, 383
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=564 WHERE `id`=49338 AND `guid` IN (44000363);
-- ELM General Purpose Bunny Infinite Hide Body (43359), Fiery Boulder: phases 382-384
UPDATE `creature` SET `PhaseId`=0, `PhaseGroup`=563 WHERE `id`=43359 AND `guid` IN (
252784, 252785, 252786, 252789, 252791, 252801, 252808, 252809, 252811, 252812, 252813, 252814, 252815, 252816, 252817, 252818,
252819, 252820, 252821, 252822);
-- Collision PC Size (188215): phases 378, 379
UPDATE `gameobject` SET `PhaseId`=0, `PhaseGroup`=562 WHERE `id`=188215 AND `guid` IN (222445, 222495, 222498, 222499);
-- Collision PC Size (188215): phases 382, 383
UPDATE `gameobject` SET `PhaseId`=0, `PhaseGroup`=564 WHERE `id`=188215 AND `guid` IN (222669);
-- Bonfire (196386): phases 170, 171
UPDATE `gameobject` SET `PhaseId`=0, `PhaseGroup`=407 WHERE `id`=196386 AND `guid` IN (238603);
-- Kezan Medium Fire (201719): phases 382, 383
UPDATE `gameobject` SET `PhaseId`=0, `PhaseGroup`=564 WHERE `id`=201719 AND `guid` IN (222711);
-- Kezan Large Fire (201720): phases 382, 383
UPDATE `gameobject` SET `PhaseId`=0, `PhaseGroup`=564 WHERE `id`=201720 AND `guid` IN (222694);
-- Kezan Small Fire (201721): phases 382, 383
UPDATE `gameobject` SET `PhaseId`=0, `PhaseGroup`=564 WHERE `id`=201721 AND `guid` IN (222702);
-- Bonfire (201962): phases 179, 180
UPDATE `gameobject` SET `PhaseId`=0, `PhaseGroup`=476 WHERE `id`=201962 AND `guid` IN (238712);
-- Mailbox (202594): phases 378-384
UPDATE `gameobject` SET `PhaseId`=0, `PhaseGroup`=558 WHERE `id`=202594 AND `guid` IN (222439);
-- Platform Control Panel (205064): phases 179, 180
UPDATE `gameobject` SET `PhaseId`=0, `PhaseGroup`=476 WHERE `id`=205064 AND `guid` IN (238830);
