-- Lost Isles naga: abilities from a user-supplied list of the zone. Heroic Strike repeats every 8.5 s and each naga casts Enrage,
-- Frostbolt and Frost Nova about once per fight, as the retail sniff shows; the moments are our choice.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (38359,38360,38448) AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=38359 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=38360 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=38448 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(38359,0,0,0,2,0,100,1,0,30,0,0,11,8599,0,0,0,1,0,0,0,'Vashj''elan Warrior - Between 0-30% Health - Cast Enrage'),
(38359,0,1,0,0,0,100,0,4000,7000,8500,8500,11,57846,0,0,0,2,0,0,0,'Vashj''elan Warrior - In Combat - Cast Heroic Strike'),
(38360,0,0,0,0,0,100,0,0,1000,8000,12000,11,9672,0,0,0,2,0,0,0,'Vashj''elan Siren - In Combat - Cast Frostbolt'),
(38360,0,1,0,9,0,100,0,0,8,20000,25000,11,11831,0,0,0,1,0,0,0,'Vashj''elan Siren - Within 0-8 Range - Cast Frost Nova'),
(38448,0,0,0,4,0,100,0,0,0,0,0,11,72055,0,0,0,1,0,0,0,'Faceless of the Deep - On Aggro - Cast Absorption Shield'),
(38448,0,1,0,0,0,100,0,5000,8000,12000,16000,11,75903,0,0,0,2,0,0,0,'Faceless of the Deep - In Combat - Cast Shadow Crash');
