-- Lost Isles raptors: abilities from a user-supplied list of the zone (timers our choice; the sniff has none of these casts).
-- Tear Armor (50498) is left out: the 7.3.5 client has no such spell.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (38187) AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=36735 AND `source_type`=0 AND `id` IN (1,2);
DELETE FROM `smart_scripts` WHERE `entryorguid`=38187 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(36735,0,1,0,0,0,100,0,3000,6000,12000,16000,11,35321,0,0,0,2,0,0,0,'Teraptor Matriarch - In Combat - Cast Gushing Wound'),
(36735,0,2,0,0,0,100,0,8000,12000,20000,25000,11,36629,0,0,0,1,0,0,0,'Teraptor Matriarch - In Combat - Cast Terrifying Roar'),
(38187,0,0,0,4,0,100,0,0,0,0,0,11,2649,0,0,0,2,0,0,0,'Spiny Raptor - On Aggro - Cast Growl'),
(38187,0,1,0,0,0,100,0,2000,4000,6000,9000,11,16827,0,0,0,2,0,0,0,'Spiny Raptor - In Combat - Cast Claw');
