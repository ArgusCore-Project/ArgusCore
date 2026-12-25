-- Thrall's Arcane Cage stands closed while he is held (195704, phase 172, retail State 1) and open once he is free
-- (195707, phase 179, retail State 0).
UPDATE `gameobject` SET `state`=1 WHERE `id`=195704 AND `map`=648;
UPDATE `gameobject` SET `state`=0 WHERE `id`=195707 AND `map`=648;
-- Alliance Wizard (36621) guarding the cage: hostile and attackable as retail (no unit flags), channels Arcane
-- Channeling out of combat (addon aura) and casts Fireball in combat (retail shows one Fireball; timer our choice).
UPDATE `creature_template` SET `unit_flags`=0, `AIName`='SmartAI' WHERE `entry`=36621;
DELETE FROM `smart_scripts` WHERE `entryorguid`=36621 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(36621,0,0,0,0,0,100,0,0,0,3400,4800,11,9053,64,0,0,2,0,0,0,'Alliance Wizard - In Combat - Cast Fireball'),
(36621,0,1,0,1,0,100,0,1000,1000,5000,5000,11,54219,32,0,0,1,0,0,0,'Alliance Wizard - Out of Combat - Channel Arcane Channeling'),
(36621,0,2,0,9,0,100,0,0,8,8000,12000,11,11975,0,0,0,1,0,0,0,'Alliance Wizard - Within 0-8 Range - Cast Arcane Explosion (user-supplied list; timer our choice)');
-- Arcane Channeling is a channeled spell: it shows on the wizard only when he casts it, so it comes from SmartAI, not the
-- addon aura. The wizard in phase 179 lies dead (Permanent Feign Death) and does not channel.
UPDATE `creature_addon` SET `auras`='' WHERE `guid`=391020 AND `auras`='54219';
DELETE FROM `smart_scripts` WHERE `entryorguid`=-391061 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(-391061,0,0,0,25,0,100,0,0,0,0,0,11,31261,34,0,0,1,0,0,0,'Alliance Wizard (dead) - On Reset - Permanent Feign Death');
