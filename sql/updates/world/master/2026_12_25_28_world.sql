-- Northrend: loot for 34 creatures that had none; every item exists in 7.3.5.
DELETE FROM `creature_loot_template` WHERE `Entry` IN (24196,24954,25211,25284,25301,25802,26458,26811,26812,26852,26966,27463,27500,28018,28108,28170,28389,28752,29551,29639,30005,30008,30010,30011,30053,30154,30341,30353,30698,31554,31555,31812,32161,32664);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(24196,0,33487,100,1,1,0,1,1,'Trapped Animal - Trapped Prey'),
(24196,0,45912,0.1,0,1,0,1,1,'Trapped Animal - Book of Glyph Mastery'),
(24954,0,45912,0.1,0,1,0,1,1,'Aged Magnataur - Book of Glyph Mastery'),
(25211,1,26000,3,0,1,1,1,1,'Cleaver Bmurglbrm - world drops level 69'),
(25211,1,26001,3,0,1,1,1,1,'Cleaver Bmurglbrm - world drops level 69'),
(25211,1,26003,1,0,1,1,1,1,'Cleaver Bmurglbrm - world drops level 69'),
(25211,1,26004,1,0,1,1,1,1,'Cleaver Bmurglbrm - world drops level 69'),
(25211,0,31952,0.05,0,1,0,1,1,'Cleaver Bmurglbrm - Khorium Lockbox'),
(25211,0,34800,30,1,1,0,1,1,'Cleaver Bmurglbrm - Tempest Mote'),
(25211,0,36809,18.9,0,1,0,1,1,'Cleaver Bmurglbrm - Elemental Husk'),
(25211,0,36810,80.6,0,1,0,1,1,'Cleaver Bmurglbrm - Primordial Infusion'),
(25211,0,37700,15.9,0,1,0,1,2,'Cleaver Bmurglbrm - Crystallized Air'),
(25284,0,45912,0.1,0,1,0,1,1,'Nerub''ar Victim - Book of Glyph Mastery'),
(25301,1,26000,3,0,1,1,1,1,'Counselor Talbot - world drops level 72'),
(25301,1,26005,1,0,1,1,1,1,'Counselor Talbot - world drops level 72'),
(25301,1,26007,1,0,1,1,1,1,'Counselor Talbot - world drops level 72'),
(25301,1,26001,3,0,1,1,1,1,'Counselor Talbot - world drops level 72'),
(25301,1,26006,1,0,1,1,1,1,'Counselor Talbot - world drops level 72'),
(25301,1,26008,1,0,1,1,1,1,'Counselor Talbot - world drops level 72'),
(25301,0,33443,8.3,0,1,0,1,1,'Counselor Talbot - Sour Goat Cheese'),
(25301,0,33444,4.1,0,1,0,1,1,'Counselor Talbot - Pungent Seal Whey'),
(25301,1,26040,100,0,1,0,1,1,'Counselor Talbot - Frostweave Cloth'),
(25301,0,43852,16.6,0,1,0,1,1,'Counselor Talbot - Thick Fur Clothing Scraps'),
(25802,0,45912,0.1,0,1,0,1,1,'Kaw the Mammoth Destroyer - Book of Glyph Mastery'),
(26458,0,42108,33,1,1,0,1,1,'Drakkari Plaguebringer - Scourge Curio'),
(26811,1,26001,3,0,1,1,1,1,'Ancient Drakkari Warmonger - world drops level 73'),
(26811,1,26000,3,0,1,1,1,1,'Ancient Drakkari Warmonger - world drops level 73'),
(26811,1,26006,1,0,1,1,1,1,'Ancient Drakkari Warmonger - world drops level 73'),
(26811,1,26008,1,0,1,1,1,1,'Ancient Drakkari Warmonger - world drops level 73'),
(26811,1,26007,1,0,1,1,1,1,'Ancient Drakkari Warmonger - world drops level 73'),
(26811,0,33444,2.9,0,1,0,1,1,'Ancient Drakkari Warmonger - Pungent Seal Whey'),
(26811,0,33454,5,0,1,0,1,1,'Ancient Drakkari Warmonger - Salted Venison'),
(26811,0,33457,0.1,0,1,0,1,1,'Ancient Drakkari Warmonger - Scroll of Agility VI'),
(26811,0,33458,0.1,0,1,0,1,1,'Ancient Drakkari Warmonger - Scroll of Intellect VI'),
(26811,0,33459,0.1,0,1,0,1,1,'Ancient Drakkari Warmonger - Scroll of Protection VI'),
(26811,1,26040,100,0,1,0,1,1,'Ancient Drakkari Warmonger - Frostweave Cloth'),
(26811,0,36825,1,1,1,0,1,1,'Ancient Drakkari Warmonger - Drakkari Canopic Jar'),
(26811,0,43851,12.1,0,1,0,1,1,'Ancient Drakkari Warmonger - Fur Clothing Scraps'),
(26812,1,26001,3,0,1,1,1,1,'Ancient Drakkari Soothsayer - world drops level 73'),
(26812,1,26000,3,0,1,1,1,1,'Ancient Drakkari Soothsayer - world drops level 73'),
(26812,1,26006,1,0,1,1,1,1,'Ancient Drakkari Soothsayer - world drops level 73'),
(26812,1,26008,1,0,1,1,1,1,'Ancient Drakkari Soothsayer - world drops level 73'),
(26812,1,26007,1,0,1,1,1,1,'Ancient Drakkari Soothsayer - world drops level 73'),
(26812,0,31501,1.3,0,1,0,1,1,'Ancient Drakkari Soothsayer - Tome of Conjure Food'),
(26812,0,33454,3.1,0,1,0,1,1,'Ancient Drakkari Soothsayer - Salted Venison'),
(26812,0,33457,0.1,0,1,0,1,1,'Ancient Drakkari Soothsayer - Scroll of Agility VI'),
(26812,0,33460,0.1,0,1,0,1,1,'Ancient Drakkari Soothsayer - Scroll of Versatility VI'),
(26812,0,33461,0.1,0,1,0,1,1,'Ancient Drakkari Soothsayer - Scroll of Stamina VI'),
(26812,0,33462,0.1,0,1,0,1,1,'Ancient Drakkari Soothsayer - Scroll of Strength VI'),
(26812,1,26040,100,0,1,0,1,1,'Ancient Drakkari Soothsayer - Frostweave Cloth'),
(26812,0,36825,1,1,1,0,1,1,'Ancient Drakkari Soothsayer - Drakkari Canopic Jar'),
(26812,0,43851,9.8,0,1,0,1,1,'Ancient Drakkari Soothsayer - Fur Clothing Scraps'),
(26852,0,44921,37.5,1,1,0,1,1,'Kragh - Gundrak Raptor Egg'),
(26966,0,45912,0.1,0,1,0,1,1,'Shadowy Tormentor - Book of Glyph Mastery'),
(27463,0,37412,100,1,1,0,1,1,'Wounded Skirmisher - Grooved Cog'),
(27500,0,45912,0.1,0,1,0,1,1,'Conquest Hold Berserker - Book of Glyph Mastery'),
(28018,0,45912,0.1,0,1,0,1,1,'Thiassi the Lightning Bringer - Book of Glyph Mastery'),
(28108,1,26000,3,0,1,1,1,1,'Bonescythe Ravager - world drops level 75'),
(28108,1,26009,1,0,1,1,1,1,'Bonescythe Ravager - world drops level 75'),
(28108,1,26010,1,0,1,1,1,1,'Bonescythe Ravager - world drops level 75'),
(28108,1,26001,3,0,1,1,1,1,'Bonescythe Ravager - world drops level 75'),
(28108,1,26008,1,0,1,1,1,1,'Bonescythe Ravager - world drops level 75'),
(28108,0,33445,3.3,0,1,0,1,1,'Bonescythe Ravager - Honeymint Tea'),
(28108,0,33461,0.2,0,1,0,1,1,'Bonescythe Ravager - Scroll of Stamina VI'),
(28108,1,26040,100,0,1,0,1,1,'Bonescythe Ravager - Frostweave Cloth'),
(28108,0,35947,6.4,0,1,0,1,1,'Bonescythe Ravager - Sparkling Frostcap'),
(28108,0,38642,1,1,1,0,1,1,'Bonescythe Ravager - Golden Engagement Ring'),
(28108,0,42108,33,1,1,0,1,1,'Bonescythe Ravager - Scourge Curio'),
(28108,0,43851,21.8,0,1,0,1,1,'Bonescythe Ravager - Fur Clothing Scraps'),
(28108,0,43852,15.4,0,1,0,1,1,'Bonescythe Ravager - Thick Fur Clothing Scraps'),
(28170,0,42108,33,1,1,0,1,1,'Frosthowl Screecher - Scourge Curio'),
(28389,0,42106,33,1,1,0,1,1,'Primordial Hatchling - Proto Dragon Bone'),
(28752,0,45912,0.1,0,1,0,1,1,'High Priest Mu''funu - Book of Glyph Mastery'),
(29551,0,41989,33,1,1,0,1,1,'Brunnhildar Bearhandler - Vrykul Amulet'),
(29639,0,41989,33,1,1,0,1,1,'Brunnhildar Prisoner - Vrykul Amulet'),
(30005,0,41989,33,1,1,0,1,1,'Lodge-Matron Embla - Vrykul Amulet'),
(30008,0,41989,33,1,1,0,1,1,'Kari the Beastmaster - Vrykul Amulet'),
(30010,0,41989,33,1,1,0,1,1,'Fylla Ingadottir - Vrykul Amulet'),
(30011,0,41989,33,1,1,0,1,1,'Sigdis the Trader - Vrykul Amulet'),
(30053,0,42107,33,1,1,0,1,1,'Icebound Revenant - Elemental Armor Scrap'),
(30053,0,45912,0.1,0,1,0,1,1,'Icebound Revenant - Book of Glyph Mastery'),
(30154,0,45912,0.1,0,1,0,1,1,'Agnetta Tyrsdottar - Book of Glyph Mastery'),
(30341,0,37701,25,0,1,0,1,1,'Eisenfaust - Crystallized Earth'),
(30341,0,39220,100,0,1,0,1,1,'Eisenfaust - Geodesic Fragments'),
(30341,0,45912,0.1,0,1,0,1,1,'Eisenfaust - Book of Glyph Mastery'),
(30353,0,45912,0.1,0,1,0,1,1,'Duronn the Runewrought - Book of Glyph Mastery'),
(30698,0,45912,0.1,0,1,0,1,1,'Morbidus - Book of Glyph Mastery'),
(31554,1,26002,3,0,1,1,1,1,'Restless Lookout - world drops level 80'),
(31554,1,26013,1,0,1,1,1,1,'Restless Lookout - world drops level 80'),
(31554,1,26001,3,0,1,1,1,1,'Restless Lookout - world drops level 80'),
(31554,1,26014,1,0,1,1,1,1,'Restless Lookout - world drops level 80'),
(31554,1,26015,1,0,1,1,1,1,'Restless Lookout - world drops level 80'),
(31554,0,33445,7.5,0,1,0,1,1,'Restless Lookout - Honeymint Tea'),
(31554,1,26040,100,0,1,0,1,1,'Restless Lookout - Frostweave Cloth'),
(31554,0,35947,10,0,1,0,1,1,'Restless Lookout - Sparkling Frostcap'),
(31554,0,42108,33,1,1,0,1,1,'Restless Lookout - Scourge Curio'),
(31554,0,43851,17.5,0,1,0,1,1,'Restless Lookout - Fur Clothing Scraps'),
(31554,0,43852,22.5,0,1,0,1,1,'Restless Lookout - Thick Fur Clothing Scraps'),
(31555,1,26040,14.3,0,1,0,1,1,'Risen Laborer - reference 26040'),
(31555,0,35947,14.3,0,1,0,1,1,'Risen Laborer - Sparkling Frostcap'),
(31555,0,42108,33,1,1,0,1,1,'Risen Laborer - Scourge Curio'),
(31555,0,43851,50,0,1,0,1,1,'Risen Laborer - Fur Clothing Scraps'),
(31555,0,43852,21.4,0,1,0,1,1,'Risen Laborer - Thick Fur Clothing Scraps'),
(31555,0,45912,0.1,0,1,0,1,1,'Risen Laborer - Book of Glyph Mastery'),
(31812,0,45912,0.1,0,1,0,1,1,'Decomposed Ghoul - Book of Glyph Mastery'),
(32161,0,45912,0.1,0,1,0,1,1,'Scourge War Engineer - Book of Glyph Mastery'),
(32664,0,45912,0.1,0,1,0,1,1,'Segacedi - Book of Glyph Mastery');
UPDATE `creature_template_difficulty` SET `LootID`=24196 WHERE `Entry`=24196 AND `DifficultyID`=0 AND `LootID`=0; -- Trapped Animal
UPDATE `creature_template_difficulty` SET `LootID`=24954 WHERE `Entry`=24954 AND `DifficultyID`=0 AND `LootID`=0; -- Aged Magnataur
UPDATE `creature_template_difficulty` SET `LootID`=25211 WHERE `Entry`=25211 AND `DifficultyID`=0 AND `LootID`=0; -- Cleaver Bmurglbrm
UPDATE `creature_template_difficulty` SET `LootID`=25284 WHERE `Entry`=25284 AND `DifficultyID`=0 AND `LootID`=0; -- Nerub'ar Victim
UPDATE `creature_template_difficulty` SET `LootID`=25301 WHERE `Entry`=25301 AND `DifficultyID`=0 AND `LootID`=0; -- Counselor Talbot
UPDATE `creature_template_difficulty` SET `LootID`=25802 WHERE `Entry`=25802 AND `DifficultyID`=0 AND `LootID`=0; -- Kaw the Mammoth Destroyer
UPDATE `creature_template_difficulty` SET `LootID`=26458 WHERE `Entry`=26458 AND `DifficultyID`=0 AND `LootID`=0; -- Drakkari Plaguebringer
UPDATE `creature_template_difficulty` SET `LootID`=26811 WHERE `Entry`=26811 AND `DifficultyID`=0 AND `LootID`=0; -- Ancient Drakkari Warmonger
UPDATE `creature_template_difficulty` SET `LootID`=26812 WHERE `Entry`=26812 AND `DifficultyID`=0 AND `LootID`=0; -- Ancient Drakkari Soothsayer
UPDATE `creature_template_difficulty` SET `LootID`=26852 WHERE `Entry`=26852 AND `DifficultyID`=0 AND `LootID`=0; -- Kragh
UPDATE `creature_template_difficulty` SET `LootID`=26966 WHERE `Entry`=26966 AND `DifficultyID`=0 AND `LootID`=0; -- Shadowy Tormentor
UPDATE `creature_template_difficulty` SET `LootID`=27463 WHERE `Entry`=27463 AND `DifficultyID`=0 AND `LootID`=0; -- Wounded Skirmisher
UPDATE `creature_template_difficulty` SET `LootID`=27500 WHERE `Entry`=27500 AND `DifficultyID`=0 AND `LootID`=0; -- Conquest Hold Berserker
UPDATE `creature_template_difficulty` SET `LootID`=28018 WHERE `Entry`=28018 AND `DifficultyID`=0 AND `LootID`=0; -- Thiassi the Lightning Bringer
UPDATE `creature_template_difficulty` SET `LootID`=28108 WHERE `Entry`=28108 AND `DifficultyID`=0 AND `LootID`=0; -- Bonescythe Ravager
UPDATE `creature_template_difficulty` SET `LootID`=28170 WHERE `Entry`=28170 AND `DifficultyID`=0 AND `LootID`=0; -- Frosthowl Screecher
UPDATE `creature_template_difficulty` SET `LootID`=28389 WHERE `Entry`=28389 AND `DifficultyID`=0 AND `LootID`=0; -- Primordial Hatchling
UPDATE `creature_template_difficulty` SET `LootID`=28752 WHERE `Entry`=28752 AND `DifficultyID`=0 AND `LootID`=0; -- High Priest Mu'funu
UPDATE `creature_template_difficulty` SET `LootID`=29551 WHERE `Entry`=29551 AND `DifficultyID`=0 AND `LootID`=0; -- Brunnhildar Bearhandler
UPDATE `creature_template_difficulty` SET `LootID`=29639 WHERE `Entry`=29639 AND `DifficultyID`=0 AND `LootID`=0; -- Brunnhildar Prisoner
UPDATE `creature_template_difficulty` SET `LootID`=30005 WHERE `Entry`=30005 AND `DifficultyID`=0 AND `LootID`=0; -- Lodge-Matron Embla
UPDATE `creature_template_difficulty` SET `LootID`=30008 WHERE `Entry`=30008 AND `DifficultyID`=0 AND `LootID`=0; -- Kari the Beastmaster
UPDATE `creature_template_difficulty` SET `LootID`=30010 WHERE `Entry`=30010 AND `DifficultyID`=0 AND `LootID`=0; -- Fylla Ingadottir
UPDATE `creature_template_difficulty` SET `LootID`=30011 WHERE `Entry`=30011 AND `DifficultyID`=0 AND `LootID`=0; -- Sigdis the Trader
UPDATE `creature_template_difficulty` SET `LootID`=30053 WHERE `Entry`=30053 AND `DifficultyID`=0 AND `LootID`=0; -- Icebound Revenant
UPDATE `creature_template_difficulty` SET `LootID`=30154 WHERE `Entry`=30154 AND `DifficultyID`=0 AND `LootID`=0; -- Agnetta Tyrsdottar
UPDATE `creature_template_difficulty` SET `LootID`=30341 WHERE `Entry`=30341 AND `DifficultyID`=0 AND `LootID`=0; -- Eisenfaust
UPDATE `creature_template_difficulty` SET `LootID`=30353 WHERE `Entry`=30353 AND `DifficultyID`=0 AND `LootID`=0; -- Duronn the Runewrought
UPDATE `creature_template_difficulty` SET `LootID`=30698 WHERE `Entry`=30698 AND `DifficultyID`=0 AND `LootID`=0; -- Morbidus
UPDATE `creature_template_difficulty` SET `LootID`=31554 WHERE `Entry`=31554 AND `DifficultyID`=0 AND `LootID`=0; -- Restless Lookout
UPDATE `creature_template_difficulty` SET `LootID`=31555 WHERE `Entry`=31555 AND `DifficultyID`=0 AND `LootID`=0; -- Risen Laborer
UPDATE `creature_template_difficulty` SET `LootID`=31812 WHERE `Entry`=31812 AND `DifficultyID`=0 AND `LootID`=0; -- Decomposed Ghoul
UPDATE `creature_template_difficulty` SET `LootID`=32161 WHERE `Entry`=32161 AND `DifficultyID`=0 AND `LootID`=0; -- Scourge War Engineer
UPDATE `creature_template_difficulty` SET `LootID`=32664 WHERE `Entry`=32664 AND `DifficultyID`=0 AND `LootID`=0; -- Segacedi
