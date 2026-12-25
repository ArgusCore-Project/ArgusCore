-- The Biggest Egg Ever (24744): when the Mechachicken (38224) dies it summons The Biggest Egg Ever Spell Visual (38227) on the spot
-- (71422, retail sniff); that bunny brings out the egg for the killer
DELETE FROM `smart_scripts` WHERE `entryorguid`=38224 AND `source_type`=0 AND `id`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(38224,0,1,0,6,0,100,0,0,0,0,0,11,71422,2,0,1,0,0,0,'Mechachicken - On Death - Cast ''Summon The Biggest Egg Ever Visual Bunny'' on Self');

UPDATE `creature_template` SET `ScriptName`='npc_lost_isles_biggest_egg_visual' WHERE `entry`=38227;
