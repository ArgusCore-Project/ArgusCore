-- Dead Orc Scout: scales with content tuning 79 (levels 1-20), as retail sends it. It keeps Permanent Feign Death (29266):
-- retail lies it dead by unit flags alone, but the 7.3.5 client stands it up without the aura.
UPDATE `creature_addon` SET `auras`='29266' WHERE `guid`=390038;
UPDATE `creature_template_difficulty` SET `ContentTuningID`=79 WHERE `Entry`=35837 AND `DifficultyID`=0;
