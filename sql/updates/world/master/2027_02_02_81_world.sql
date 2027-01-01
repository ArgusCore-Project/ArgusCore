-- Four riding trainers carry the trainer flag and are spawned, but had no trainer list, so
-- talking to them taught nothing: Jartsam in Darnassus and Velma Warnam in Brill (the riding
-- ranks every other racial riding trainer teaches, list 46), Olrokk in Shattrath and Wind
-- Rider Jahubo in Thrallmar (list 386, the one their Alliance counterparts Ilsa Blusterbrew
-- and Hargen Bronzewing use).
DELETE FROM `creature_trainer` WHERE `CreatureID` IN (4753, 4773, 20500, 35093);
INSERT INTO `creature_trainer` (`CreatureID`, `TrainerID`, `MenuID`, `OptionID`) VALUES
(4753, 46, 0, 0),
(4773, 46, 0, 0),
(20500, 386, 0, 0),
(35093, 386, 0, 0);
