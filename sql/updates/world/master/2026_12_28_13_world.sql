-- Vision of Zhao-Ren (65559), spawn 451589: hung still in the air instead of chasing the Vision of Dafeng.
-- Retail sniff 16:15:11-16:16:54: the serpent flies (DisableGravity, anim tier 3) and gets a new move every 1.2 s whose
-- end point lies 3.3 yd (median) from Dafeng's flight loop, at 6.0 yd/s; its run speed in the create packet is 6.0, so
-- speed_run becomes 6 / 7. Dafeng flies 8.3 yd/s, so the serpent keeps cutting corners and never catches it.
-- Reconstructed: follow Vision of Dafeng (spawn 451588) at 3 yd, re-issued every 5 s.
UPDATE `creature_template` SET `AIName`='SmartAI', `speed_run`=0.857143 WHERE `entry`=65559 AND `ScriptName`='';

UPDATE `creature_addon` SET `PathId`=0, `AnimTier`=3 WHERE `guid`=451589;
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`)
SELECT 451589,0,IFNULL(t.`mount`,0),IFNULL(t.`MountCreatureID`,0),IFNULL(t.`StandState`,0),3,IFNULL(t.`VisFlags`,0),IFNULL(t.`SheathState`,1),IFNULL(t.`PvPFlags`,0),IFNULL(t.`emote`,0),IFNULL(t.`aiAnimKit`,0),IFNULL(t.`movementAnimKit`,0),IFNULL(t.`meleeAnimKit`,0),IFNULL(t.`visibilityDistanceType`,0),IFNULL(t.`auras`,'')
FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=65559
WHERE NOT EXISTS (SELECT 1 FROM `creature_addon` WHERE `guid`=451589);

DELETE FROM `smart_scripts` WHERE `entryorguid`=65559 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(65559,0,0,0,11,0,100,0,0,0,0,0,0,60,1,0,0,1,0,0,0,'Vision of Zhao-Ren - On Respawn - Set Disable Gravity On'),
(65559,0,1,0,25,0,100,0,0,0,0,0,0,60,1,0,0,1,0,0,0,'Vision of Zhao-Ren - On Reset - Set Disable Gravity On'),
(65559,0,2,0,1,0,100,0,1000,1000,5000,5000,0,29,3,0,0,10,451588,65560,0,'Vision of Zhao-Ren - Out of Combat - Follow Vision of Dafeng');
