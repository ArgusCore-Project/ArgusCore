-- Camp below the cliffs (phase 172): the SI:7 Operatives attack the camp and die to the defenders, who never fall to them
-- (NPC damage stops at half health on the Orc Battlesworn, Aggra, Kilag Gorefang and Bastia, our choice of threshold).
DELETE FROM `creature_template_sparring` WHERE `Entry` IN (36104,36115,36117,36578);
INSERT INTO `creature_template_sparring` (`Entry`,`NoNPCDamageBelowHealthPct`) VALUES (36104,50),(36115,50),(36117,50),(36578,50);

-- SI:7 Operatives (36103) keep the camp's orcs busy: out of combat each one goes for the nearest Orc Battlesworn; one that is
-- free attacks a player who comes close, one already fighting an orc keeps to it unless the player hits it. Neither side
-- kills the other: NPC damage stops at half health on the Operatives too (our choice, so the fights go on).
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=36103 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=36103 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(36103,0,1,0,1,0,100,0,1000,3000,3000,5000,49,0,0,0,0,19,36104,40,0,'SI:7 Operative - Out of Combat - Attack the nearest Orc Battlesworn');
DELETE FROM `creature_template_sparring` WHERE `Entry`=36103;
INSERT INTO `creature_template_sparring` (`Entry`,`NoNPCDamageBelowHealthPct`) VALUES (36103,50);
