-- Lost Isles Alliance forces at Thrall's cage: abilities from a user-supplied list of the zone (timers our choice; the sniff has
-- none of these casts).
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (36149,36153) AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=36149 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=36153 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(36149,0,0,0,0,0,100,0,3000,6000,8000,12000,11,11976,0,0,0,2,0,0,0,'Alliance Sailor - In Combat - Cast Strike'),
(36153,0,0,0,0,0,100,0,2000,4000,25000,30000,11,13730,0,0,0,1,0,0,0,'Alliance Captain - In Combat - Cast Demoralizing Shout');
