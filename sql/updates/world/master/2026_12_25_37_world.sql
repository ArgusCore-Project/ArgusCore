-- Zul'Aman: combat abilities for 15 trash creatures that had no AI and never cast their spells.
-- Only creatures without an AIName or ScriptName are touched; every spell exists in 7.3.5.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (23542,23581,23584,23596,23834,23889,24047,24059,24065,24138,24179,24180,24246,24374,24549);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (23542,23581,23584,23596,23834,23889,24047,24059,24065,24138,24179,24180,24246,24374,24549);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(23542,0,0,0,'',0,0,100,0,0,0,12000,12000,11,31566,0,0,2,0,0,0,'Amani''shi Axe Thrower - In Combat - Cast ''Raptor Strike'' on Victim'),
(23542,0,1,0,'',0,0,100,0,0,0,7400,7400,11,35011,0,0,2,0,0,0,'Amani''shi Axe Thrower - In Combat - Cast ''Knockdown'' on Victim'),
(23542,0,2,0,'',0,0,100,0,0,0,27000,27000,11,42359,0,0,5,0,0,0,'Amani''shi Axe Thrower - In Combat - Cast ''Axe Volley'' on Random Hostile'),
(23542,0,3,0,'',0,0,100,0,0,0,18000,18000,11,42332,0,0,2,0,0,0,'Amani''shi Axe Thrower - In Combat - Cast ''Throw'' on Victim'),
(23581,0,0,0,'',2,0,100,0,0,30,30000,30000,11,42477,0,0,1,0,0,0,'Amani''shi Medicine Man - Between 0-30% Health - Cast ''Chain Heal'' on Self'),
(23581,0,1,0,'',2,0,100,0,0,40,50000,50000,11,42478,1,0,1,0,0,0,'Amani''shi Medicine Man - Between 0-40% Health - Cast ''Protective Ward'' on Self'),
(23581,0,2,0,'',0,0,100,0,7000,7000,25000,25000,11,42376,0,0,1,0,0,0,'Amani''shi Medicine Man - In Combat - Cast ''Healing Ward'' on Self'),
(23581,0,3,0,'',0,0,100,0,1000,1000,16000,16000,11,45075,0,0,2,0,0,0,'Amani''shi Medicine Man - In Combat - Cast ''Lightning Bolt'' on Victim'),
(23584,0,0,0,'',0,0,100,0,1000,1000,28000,28000,11,42745,0,0,1,0,0,0,'Amani Bear - In Combat - Cast ''Enrage'' on Self'),
(23584,0,1,0,'',0,0,100,0,5000,5000,20000,20000,11,42747,0,0,2,0,0,0,'Amani Bear - In Combat - Cast ''Crunch Armor'' on Victim'),
(23596,0,0,0,'',0,0,100,0,2000,2000,30000,30000,11,43242,0,0,1,0,0,0,'Amani''shi Flame Caster - In Combat - Cast ''Blazing Haste'' on Self'),
(23596,0,1,0,'',0,0,100,0,0,0,18000,18000,11,43240,0,0,2,0,0,0,'Amani''shi Flame Caster - In Combat - Cast ''Fireball Volley'' on Victim'),
(23596,0,2,0,'',0,0,100,0,0,0,9700,9700,11,43245,0,0,2,0,0,0,'Amani''shi Flame Caster - In Combat - Cast ''Fire Blast'' on Victim'),
(23834,0,0,0,'',0,0,100,0,9000,9000,27500,27500,11,43294,0,0,2,0,0,0,'Amani Dragonhawk - In Combat - Cast ''Flame Breath'' on Victim'),
(23889,0,0,0,'',0,0,100,0,2000,2000,10000,10000,11,9080,0,0,2,0,0,0,'Amani''shi Savage - In Combat - Cast ''Hamstring'' on Victim'),
(23889,0,1,0,'',0,0,100,0,6000,6000,25000,30000,11,12054,0,0,2,0,0,0,'Amani''shi Savage - In Combat - Cast ''Rend'' on Victim'),
(23889,0,2,0,'',0,0,100,0,8000,8000,6000,9000,11,11971,0,0,2,0,0,0,'Amani''shi Savage - In Combat - Cast ''Sunder Armor'' on Victim'),
(24047,0,0,0,'',0,0,100,0,5000,5000,13000,13000,11,43352,0,0,2,0,0,0,'Amani Crocolisk - In Combat - Cast ''Tail Swipe'' on Victim'),
(24047,0,1,0,'',0,0,100,0,1000,1000,24000,24000,11,43353,0,0,2,0,0,0,'Amani Crocolisk - In Combat - Cast ''Infected Bite'' on Victim'),
(24059,0,0,0,'',0,0,100,0,8000,12000,10000,15000,11,43359,0,0,5,100,1,0,'Amani''shi Beast Tamer - In Combat - Cast ''Call of the Beast'' on Random Hostile'),
(24059,0,1,0,'',0,0,100,0,6000,12000,9000,18000,11,43361,0,0,5,100,1,0,'Amani''shi Beast Tamer - In Combat - Cast ''Domesticate'' on Random Hostile'),
(24065,0,0,0,'',0,0,100,0,3000,3000,23200,23200,11,43364,0,0,5,0,0,0,'Amani''shi Handler - In Combat - Cast ''Tranquilizing Poison'' on Random Hostile'),
(24065,0,1,0,'',0,0,100,0,0,0,9000,9000,11,43362,0,0,5,0,0,0,'Amani''shi Handler - In Combat - Cast ''Electrified Net'' on Random Hostile'),
(24138,0,0,0,'',0,0,100,0,4000,8000,8000,16000,11,43353,0,0,2,0,0,0,'Tamed Amani Crocolisk - In Combat - Cast ''Infected Bite'' on Victim'),
(24138,0,1,0,'',0,0,100,0,5000,10000,15000,30000,11,43352,0,0,2,0,0,0,'Tamed Amani Crocolisk - In Combat - Cast ''Tail Swipe'' on Victim'),
(24179,0,0,0,'',2,0,100,0,0,30,30000,30000,11,43527,1,0,1,0,0,0,'Amani''shi Wind Walker - Between 0-30% Health - Cast ''Chain Heal'' on Self'),
(24179,0,1,0,'',0,0,100,0,0,0,9000,9000,11,43524,0,0,2,0,0,0,'Amani''shi Wind Walker - In Combat - Cast ''Frost Shock'' on Victim'),
(24179,0,2,0,'',0,0,100,0,5000,5000,17500,17500,11,43526,0,0,2,0,0,0,'Amani''shi Wind Walker - In Combat - Cast ''Lightning Bolt'' on Victim'),
(24180,0,0,0,'',0,0,100,0,5000,8000,8000,15000,11,43529,0,0,2,0,0,0,'Amani''shi Protector - In Combat - Cast ''Mortal Strike'' on Victim'),
(24180,0,1,0,'',0,0,100,0,9000,15000,15000,18000,11,43530,0,0,1,0,0,0,'Amani''shi Protector - In Combat - Cast ''Piercing Howl'' on Self'),
(24180,0,2,0,'',0,0,100,0,3000,6000,7000,12000,11,15496,0,0,2,0,0,0,'Amani''shi Protector - In Combat - Cast ''Cleave'' on Victim'),
(24246,0,0,0,'',0,0,100,0,8000,8000,12000,12000,11,43590,0,0,2,0,0,0,'Darkheart - In Combat - Cast ''Psychic Wail'' on Victim'),
(24374,0,0,0,'',0,0,100,0,3000,6000,12000,24000,11,43673,0,0,2,0,0,0,'Amani''shi Berserker - In Combat - Cast ''Mighty Blow'' on Victim'),
(24374,0,1,0,'',2,0,100,1,0,20,1000,1000,11,28747,0,0,1,0,0,0,'Amani''shi Berserker - Between 0-20% Health - Cast ''Frenzy'' on Self'),
(24549,0,0,0,'',0,0,100,0,5000,15000,15000,30000,11,44033,0,0,2,0,0,0,'Amani''shi Tempest - In Combat - Cast ''Thunderclap'' on Victim');
-- Zul'Aman: combat abilities of Amani'shi Tribesman, Guardian and Trainer and the Amani lynxes.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (23582,23597,23774,24043,24064);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (23582,23597,23774,24043,24064);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(23582,0,0,0,0,0,70,0,0,0,13000,13000,11,42495,0,0,2,0,0,0,'Amani''shi Tribesman - In Combat - Cast ''Cyclone Strike'' on Victim'),
(23582,0,1,0,13,0,100,0,9000,12000,0,0,11,36033,0,0,2,0,0,0,'Amani''shi Tribesman - On Victim Casting - Cast ''Kick'' on Victim'),
(23597,0,0,0,4,0,100,0,0,0,0,0,11,43249,0,0,1,0,0,0,'Amani''shi Guardian - On Aggro - Cast ''Startling Roar'' on Self'),
(23597,0,1,0,0,0,100,0,5000,5000,12000,12000,11,43246,0,0,2,0,0,0,'Amani''shi Guardian - In Combat - Cast ''Rend'' on Victim'),
(23774,0,0,0,0,0,100,0,5000,8000,12000,15000,11,43292,0,0,19,23834,30,0,'Amani''shi Trainer - In Combat - Cast ''Incite Rage'' on Closest Amani Dragonhawk'),
(23774,0,1,0,0,0,100,0,10000,12000,20000,25000,11,20989,0,0,2,0,0,0,'Amani''shi Trainer - In Combat - Cast ''Sleep'' on Victim'),
(24043,0,0,0,1,0,100,0,0,0,1000,1000,11,42943,32,0,1,0,0,0,'Amani Lynx - Out of Combat - Cast ''Stealth'' on Self'),
(24043,0,1,0,4,0,100,0,0,0,0,0,28,42943,0,0,1,0,0,0,'Amani Lynx - On Aggro - Remove Aura ''Stealth'' from Self'),
(24043,0,2,0,0,0,100,0,5000,5000,35000,35000,11,43357,0,0,2,0,0,0,'Amani Lynx - In Combat - Cast ''Feral Swipe'' on Victim'),
(24064,0,0,0,4,0,100,0,0,0,0,0,28,42943,0,0,1,0,0,0,'Amani Lynx Cub - On Aggro - Remove Aura ''Stealth'' from Self'),
(24064,0,1,0,4,0,100,0,0,0,0,0,11,43317,0,0,1,0,0,0,'Amani Lynx Cub - On Aggro - Cast ''Dash'' on Self'),
(24064,0,2,0,0,0,100,0,5000,5000,35000,35000,11,43358,0,0,2,0,0,0,'Amani Lynx Cub - In Combat - Cast ''Gut Rip'' on Victim');
