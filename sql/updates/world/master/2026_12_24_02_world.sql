-- Quest stage phases: each stage replaces the one before, on the quest event that switches it on retail.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=26 AND `SourceEntry`=4720 AND `SourceGroup` IN (170,171,172,179,180,181,182,183,184,185);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(26,170,4720,0,0,47,0,14237,74,0,1,0,0,'','Lost Isles phase 170: until Forward Movement (14237) is taken'),
(26,170,4720,0,0,47,0,14303,64,0,1,0,0,'','Lost Isles phase 170: and Back to Aggra (14303) is not rewarded'),
(26,171,4720,0,0,47,0,14237,74,0,0,0,0,'','Lost Isles phase 171: Forward Movement (14237) taken (retail switches on accept), To the Cliffs (14240) not rewarded'),
(26,171,4720,0,0,47,0,14240,64,0,1,0,0,'','Lost Isles phase 171: Forward Movement (14237) taken (retail switches on accept), To the Cliffs (14240) not rewarded'),
(26,171,4720,0,1,47,0,14303,64,0,0,0,0,'','Lost Isles phase 171: or Back to Aggra rewarded, To the Cliffs (14240) not'),
(26,171,4720,0,1,47,0,14240,64,0,1,0,0,'','Lost Isles phase 171: or Back to Aggra rewarded, To the Cliffs (14240) not'),
(26,172,4720,0,0,47,0,14240,64,0,0,0,0,'','Lost Isles phase 172: To the Cliffs rewarded, Meet Me Up Top (14326) not taken'),
(26,172,4720,0,0,47,0,14326,74,0,1,0,0,'','Lost Isles phase 172: To the Cliffs rewarded, Meet Me Up Top (14326) not taken'),
(26,179,4720,0,0,47,0,14326,74,0,0,0,0,'','Lost Isles phase 179: Meet Me Up Top taken, It''s a Town-In-A-Box (14245) not complete'),
(26,179,4720,0,0,47,0,14245,66,0,1,0,0,'','Lost Isles phase 179: Precious Cargo rewarded, It''s a Town-In-A-Box (14245) not complete'),
(26,180,4720,0,0,47,0,14245,66,0,0,0,0,'','Lost Isles phase 180: Town-In-A-Box complete, Surrender or Else! (24868) not rewarded'),
(26,180,4720,0,0,47,0,24868,64,0,1,0,0,'','Lost Isles phase 180: Town-In-A-Box complete, Surrender or Else! (24868) not rewarded'),
(26,181,4720,0,0,47,0,24868,64,0,0,0,0,'','Lost Isles phase 181: Surrender or Else! rewarded, Free the Captives (24925) not'),
(26,181,4720,0,0,47,0,24925,64,0,1,0,0,'','Lost Isles phase 181: Surrender or Else! rewarded, Free the Captives (24925) not'),
(26,182,4720,0,0,47,0,24925,64,0,0,0,0,'','Lost Isles phase 182: Free the Captives rewarded, Volcanoth! (24958) not complete'),
(26,182,4720,0,0,47,0,24958,66,0,1,0,0,'','Lost Isles phase 182: Free the Captives rewarded, Volcanoth! (24958) not complete'),
(26,183,4720,0,0,47,0,24958,66,0,0,0,0,'','Lost Isles phase 183: Volcanoth! complete, Wild Mine Cart Ride (25184) not complete'),
(26,183,4720,0,0,47,0,25184,66,0,1,0,0,'','Lost Isles phase 183: Volcanoth! complete, Wild Mine Cart Ride (25184) not complete'),
(26,184,4720,0,0,47,0,25184,66,0,0,0,0,'','Lost Isles phase 184: Wild Mine Cart Ride complete, Final Confrontation (25251) not rewarded'),
(26,184,4720,0,0,47,0,25251,64,0,1,0,0,'','Lost Isles phase 184: Wild Mine Cart Ride complete, Final Confrontation (25251) not rewarded'),
(26,185,4720,0,0,47,0,25251,64,0,0,0,0,'','Lost Isles phase 185: Final Confrontation rewarded');
