-- Weed Whacker (14236): the Weed Whacker Channel Bunny is the whirling blades. Summoned by the item, it climbs onto the player
-- (who is its vehicle while the Weed Whacker runs) and beams at the player, as on retail; it goes when the Weed Whacker stops.
DELETE FROM `spell_script_names` WHERE `spell_id`=68212 AND `ScriptName`='spell_lost_isles_weed_whacker_aura';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES (68212,'spell_lost_isles_weed_whacker_aura');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=35903 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=35903 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`comment`) VALUES
(35903,0,0,1,1,0,100,1,1200,1200,0,0,11,68217,2,0,0,23,0,0,0,'Weed Whacker Channel Bunny - After 1.2 s (the client knows the player is a vehicle by then) - Cast Ride Character on the player'),
(35903,0,1,0,61,0,100,0,0,0,0,0,11,68214,2,0,0,23,0,0,0,'Weed Whacker Channel Bunny - Linked - Cast Channel Beam on the player');
-- Its flags and faction as retail sends them (unit_flags 33555208 without 8, which the core sets itself)
UPDATE `creature_template` SET `faction`=2204, `unit_flags`=33555200 WHERE `entry`=35903;

-- Weed Whacker (14236): the orc scouts, Kilag Gorefang and the plants keep fighting each other without anyone dying: NPC
-- damage stops at a fifth of their health (our choice; players still kill the plants as usual).
DELETE FROM `creature_template_sparring` WHERE `Entry` IN (35893,35894,35896,35897,35995);
INSERT INTO `creature_template_sparring` (`Entry`,`NoNPCDamageBelowHealthPct`) VALUES (35893,20),(35894,20),(35896,20),(35897,20),(35995,20);

-- Weed Whacker (14236): Poison Spitters, Freezyas and Strangle Vines never melee; retail shows no melee swing from them at a
-- player in the whole sniff, only Shoot Thorns, Poison Spit and Frostbolt (CREATURE_STATIC_FLAG_4_NO_MELEE_APPROACH).
UPDATE `creature_template_difficulty` SET `StaticFlags4`=`StaticFlags4`|0x00000200 WHERE `Entry` IN (35896,35897,35995) AND `DifficultyID`=0;

-- Weed Whacker (14236): Kilag Gorefang and the Orc Scouts only shoot; retail sends no melee start from them, so they keep the
-- gun in hand (CREATURE_STATIC_FLAG_4_NO_MELEE_APPROACH).
UPDATE `creature_template_difficulty` SET `StaticFlags4`=`StaticFlags4`|0x00000200 WHERE `Entry` IN (35893,35894) AND `DifficultyID`=0;

-- Strangle Vine (35995): the Orc Scout it holds (36042) falls out when the vine is attacked, then runs to Kilag Gorefang's
-- camp or lies dead, as on retail.
UPDATE `creature_template` SET `ScriptName`='npc_lost_isles_vine_orc', `AIName`='' WHERE `entry`=36042;

-- Poison Spitters and Freezyas are permanently rooted, as retail sends them (MovementFlags Root), so the Weed Whacker's knock
-- back does not throw them around (CREATURE_STATIC_FLAG_SESSILE).
UPDATE `creature_template_difficulty` SET `StaticFlags1`=`StaticFlags1`|0x00000100 WHERE `Entry` IN (35896,35897) AND `DifficultyID`=0;
