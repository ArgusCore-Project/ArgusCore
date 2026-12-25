-- Bilgewater Cartel Represent (24858): a used Naga Banner (202133) disappears right away and comes back with its 2 minute spawn
-- timer, so one banner cannot be used over and over (retail sniff)
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=202133;
DELETE FROM `smart_scripts` WHERE `entryorguid`=202133 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(202133,1,0,0,64,0,100,0,0,0,0,0,41,500,0,0,1,0,0,0,'Naga Banner - On Use - Despawn after 500 ms (respawns on its spawn timer)');
