-- Kezan: 18 spawns were in phase 169, which no player in Kezan has (the zone runs on its chapter phases 378 to 384 from
-- phase_area), so nobody could see them: Troll Slaves and Brute Enforcers in the Kaja'mine, three Defiant Trolls of
-- Good Help is Hard to Find, Kezan Citizens and a Rabid Nut Varmint 5000.
-- A retail sniff (12.1.7.71586, 2026-12-21, the whole session in phase 378, up to Fourth and Goal) shows each of them at
-- the same position (within 0.3 yards; the wandering varmint 5.5 yards), so they are put in phase 378.
-- Phase 169 spawns in Kezan without a sniffed match are left as they are: which chapter shows them is not known.
UPDATE `creature` SET `PhaseId` = 378 WHERE `PhaseId` = 169 AND `PhaseGroup` = 0 AND `guid` IN
(251579, 251580,                                                 -- 35304 Brute Enforcer
 251581, 251582, 251583, 251585, 251587, 251588, 251590,         -- 35239 Troll Slave
 251584, 251586, 251589,                                         -- 34830 Defiant Troll
 251593, 251598, 251599, 251594, 251596,                         -- 35063 / 35075 Kezan Citizen
 251592);                                                        -- 49774 Rabid Nut Varmint 5000
