# Missing data to look up (ArgusCore, Legion 7.3.5)

Written 2026-12-01, updated the same day after the owner's answers. Everything here was **left out or is still broken because no source could confirm it**. Wowhead cannot be read by a script (it serves an empty page to automated requests), so these need a person with a browser.

**How to use this file**

- Each row has a Wowhead link. Open it and fill in the `Answer` column (or write notes under the table).
- On an NPC page the useful tabs are: *Drops*, *Sells*, *Starts*, *Ends*, *Teaches*, and the map with coordinates.
- On a quest page: the *Start* and *End* lines in the box on the right.
- **Check the 'Added in patch' line** in the quick-facts box. Anything added in 8.0 or later is not Legion: write `not Legion`.
- Wowhead shows today's game. If a page says the thing was changed or removed after Legion, note that too.
- If Wowhead has nothing, write `nothing`. That is useful too: it closes the row.
- You don't have to do all of it. The sections are ordered by how much they matter to a player.

Sections: 1 quest givers, 2 vendors, 3 trainers and flight masters, 4 creature loot (sample), 5 chests and nodes, 6 quest objects that don't exist, 7 quest items that don't exist, 8 creatures left out of the world, 9 gossip, 10 battlegrounds and instances, 11 things no website has.

## Status on 2026-12-01 (after four answer rounds)

**Done and removed from this file**
- Section 1: 59 quests checked on Wowhead and imported (58 of 59 agreed with the reference); the remaining 82 relations imported as reference data on that sample.
- Section 2: 19 vendors imported; 11 Artifact Research Compendium sellers closed (that selling was removed in 7.3.0); 7 test NPCs closed.
- Section 3: mining, engineering, archaeology, fishing and the Dalaran portal trainer imported; Duskclaw and the five Lightforged Beacons closed (not flight masters).
- Section 8: the world-quest rares and the eight world bosses are answered. They only exist while their world quest is up, so they stay unspawned until world quests are built. Their locations are kept at the end of section 8.

**Still open (what is left in this file)**

| Section | Open | Best next step |
|---|---|---|
| 1. Quest givers and turn-ins | 2 questions | Closed otherwise: everything imported |
| 2. Vendors | 16 | 9 where reference and wiki disagree (notes in the table), 7 without a second source |
| 3. Trainers | 2 + 6 battlemasters | Ashran portal trainers; pandaren battlemasters |
| 4. Creature loot sample | 50 | Needs Wowhead drop percentages. 10 to 15 creatures would already help. Highest value |
| 5. Empty chests / nodes, fishing | 456 objects, 10 zones | Check about ten Legion treasure chests to see whether they share a pattern |
| 6. Quest objects with no data | 119 | 65 are hidden Highmountain "Treasure found" trackers: check five |
| 7. Quest items with no data | 146 | Check five; if all are removed / unavailable, the rest is dead content |
| 8. Creatures left out | about 20 | Story placements, Argus mobs, 11 creature ids with no data |
| 10. Battlegrounds and instances | 4 | Trial of Valor portal coordinates, Antorus exit, Valiance Keep trigger id, one candy bucket |

Wowhead blocks a browser after about 30 pages, so plan rounds of 25 to 30 lookups.

## 1. Quest givers and turn-ins

**Closed.** 59 quests were checked by hand and imported. The remaining 71 starters and 11 turn-ins of the reference were
imported on 2026-12-01 as reference data, on the strength of that sample (58 of 59 right). They are not individually
confirmed; if a quest giver looks wrong in game, report the quest id.

Still open here:

| Quest | Question | Answer |
|---|---|---|
| 41739 Champion: Aegira | Wowhead says Aegira 105226 starts it (the reference had 102855, which Wowhead lists only as turn-in). One source. Check in game which copy offers the quest. | |
| 41033 / 41221 Return to Mardum | Wowhead: Matron Mother Malevolence 109295 starts, Altruis 95237 / Kayn 95240 end. Added next to the hand-written rows (109240, 108571, 108572). 109295 is not spawned anywhere: where does she stand? | |

36 more quests are named as 'next quest in chain' by other quests but do not exist in our database at all, and 1,630 quest
ids of the client have no row (most are hidden tracking quests). Those are listed in the journal, not here.

## 2. Vendors

### Vendors that still sell nothing (17 open)

The references have a stock list for them, but nothing confirmed it. **Open the NPC page, tab 'Sells': is the list below right? Write `ok`, or list what is wrong / missing. If the NPC is not a vendor, write `no vendor`.**

| NPC | Reference stock (item ids) | Answer |
|---|---|---|
| 96980 [Matilda Brightlink](https://www.wowhead.com/npc=96980) <Mail Armor Merchant> | 2320 Coarse Thread, 2321 Fine Thread, 2325 Black Dye, 2604 Red Dye, 2605 Green Dye, 4291 Silken Thread, 4340 Gray Dye, 4341 Yellow Dye, 4342 Purple Dye, 6260 Blue Dye, 6261 Orange Dye, 7005 Skinning Knife ... (+103 more) | OPEN - wiki shows 92 WotLK mail armor pieces instead - lists do not overlap. Check in game / Wowhead Sells tab |
| 97862 [Parek Splitfeather](https://www.wowhead.com/npc=97862) <Stable Master> | 37460 Rope Pet Leash, 46545 Curious Oracle Hatchling, 72042 Alliance Balloon | OPEN - wiki: Rope Pet Leash only |
| 98685 [Cupri](https://www.wowhead.com/npc=98685) <Timewalking Vendor> | 33844 Barrel of Fish, 33857 Crate of Meat, 35348 Bag of Fishing Treasures, 122338 Ancient Heirloom Armor Casing, 122339 Ancient Heirloom Scabbard, 122340 Timeworn Heirloom Armor Casing, 122341 Timeworn Heirloom Scabbard, 129827 The Blade of Harbingers, 129828 Staff of the Soul-Eater, 129829 Staff of the Forest Lord, 129830 Farstrider Defender's Cloak, 129831 Dory's Embrace ... (+43 more) | OPEN - wiki has 52 items; the 3 bags (Barrel of Fish, Crate of Meat, Bag of Fishing Treasures) are not on it |
| 98969 [Stalriss Dawnrunner](https://www.wowhead.com/npc=98969) <Leatherworking Trainer> | 2320 Coarse Thread, 2321 Fine Thread, 2325 Black Dye, 2604 Red Dye, 2605 Green Dye, 4291 Silken Thread, 4340 Gray Dye, 4341 Yellow Dye, 4342 Purple Dye, 6260 Blue Dye, 6261 Orange Dye, 7005 Skinning Knife ... (+17 more) | OPEN - wiki page lists no stock |
| 100017 [Stokalfr](https://www.wowhead.com/npc=100017) | 2880 Weak Flux, 2901 Mining Pick, 3466 Strong Flux, 3857 Coal, 5956 Blacksmith Hammer, 18567 Elemental Flux | OPEN - wiki page lists no stock |
| 113076 [Pleasure Palace Waitress](https://www.wowhead.com/npc=113076) | 61982 Fizzy Fruit Wine, 61983 Imported E.K. Ale, 61984 Potent Pineapple Punch, 61985 Banana Cocktail, 61986 Tol Barad Coconut Rum | OPEN - no wiki page |
| 115797 [Tiana Nevermorn](https://www.wowhead.com/npc=115797) <Gold Exchange> | 142288 Rumble Card: Grief Warden, 142289 Rumble Card: Penguin Stampede, 142290 Rumble Card: Battle of the Brew, 142291 Rumble Card: Senya, 142292 Rumble Card: Stranglethorn Streak, 142293 Rumble Card: Mindbreaker Gzzaj, 142294 Rumble Card: Mazhareen, 142311 Free Drinks Voucher, 142313 Zeppelin Rental Form, 142314 Brawler's Potion Dispenser, 142317 Blood-Soaked Angel Figurine, 142318 High Roller's Contract ... (+1 more) | OPEN - wiki shows only 4 items (probably today's game); reference may be the Legion list |
| 115887 [Trinket](https://www.wowhead.com/npc=115887) | 142361 Ivory Talon, 142364 Bag of Twigs, 142366 Regurgitated Leaf, 142367 Ivory Feather, 142368 Cracked Falcosaur Beak, 142369 Ivory Hawkstrider | OPEN - no wiki page |
| 117813 [Pan the Kind Hand](https://www.wowhead.com/npc=117813) <Stable Master> | 31760 Miniwing, 37460 Rope Pet Leash, 72042 Alliance Balloon | OPEN - wiki: Rope Pet Leash (Jade Forest copy) / Tome of the Hybrid Beast + 2 Wolfhawk trusts (Trueshot Lodge copy) |
| 118261 [Master Smith Helgar](https://www.wowhead.com/npc=118261) | 2320 Coarse Thread, 2321 Fine Thread, 2325 Black Dye, 2604 Red Dye, 2678 Mild Spices, 2880 Weak Flux, 2901 Mining Pick, 3371 Crystal Vial, 3466 Strong Flux, 3857 Coal, 4289 Salt, 4291 Silken Thread ... (+17 more) | OPEN - wiki page lists no stock |
| 118828 [Mistweaver Xia](https://www.wowhead.com/npc=118828) <Timewalking Vendor> | 79264 Ruby Shard, 79265 Blue Feather, 79266 Jade Cat, 79267 Lovely Apple, 79268 Marsh Lily, 87775 Yu'lei, Daughter of Jade, 122338 Ancient Heirloom Armor Casing, 122339 Ancient Heirloom Scabbard, 122340 Timeworn Heirloom Armor Casing, 122341 Timeworn Heirloom Scabbard, 143935 Commendation of The Klaxxi, 143936 Commendation of the Shado-Pan ... (+39 more) | OPEN - wiki has 49 items, reference 51 |
| 118882 [Eitrigg](https://www.wowhead.com/npc=118882) | 144396 Valorous Healing Potion, 144397 Valorous Potion of Armor, 144398 Valorous Rage Potion | OPEN - wiki shows no Legion selling |
| 118898 [Ulaani](https://www.wowhead.com/npc=118898) <Gold Exchange> | 142288 Rumble Card: Grief Warden, 142289 Rumble Card: Penguin Stampede, 142290 Rumble Card: Battle of the Brew, 142291 Rumble Card: Senya, 142292 Rumble Card: Stranglethorn Streak, 142293 Rumble Card: Mindbreaker Gzzaj, 142294 Rumble Card: Mazhareen, 143758 Free Drinks Voucher, 143759 VIP Room Rental Form, 143760 Brawler's Potion Dispenser, 143761 Blood-Soaked Angel Figurine, 143762 High Roller's Contract ... (+1 more) | OPEN - same as 115797 |
| 120687 [Violet Shadowmend](https://www.wowhead.com/npc=120687) <Gladiator Quartermaster> | 146804 Helm of the Cruel Gladiator, 146809 Chest of the Cruel Gladiator, 146810 Leggings of the Cruel Gladiator, 146811 Pauldrons of the Cruel Gladiator, 146812 Gloves of the Cruel Gladiator, 146813 Cinch of the Cruel Gladiator, 146814 Treads of the Cruel Gladiator, 146815 Bracers of the Cruel Gladiator, 146816 Cloak of the Cruel Gladiator, 146817 Helm of the Cruel Gladiator, 146818 Chest of the Cruel Gladiator, 146819 Leggings of the Cruel Gladiator ... (+42 more) | OPEN - reference: Cruel Gladiator set, wiki: Demonic Gladiator - which PvP season should 7.3.5 sell? |
| 121589 [Thaumaturge Vashreen](https://www.wowhead.com/npc=121589) <Purveyor of Exquisite Furnishings> | 147786 Relinquished Bracers, 147791 Relinquished Girdle, 147792 Relinquished Treads, 147793 Relinquished Chestguard, 147794 Relinquished Cloak, 147795 Relinquished Gauntlets, 147796 Relinquished Hood, 147797 Relinquished Leggings, 147798 Relinquished Necklace, 147799 Relinquished Ring, 147800 Relinquished Spaulders, 147801 Relinquished Trinket ... (+23 more) | OPEN - reference mixes the Broken Shore set (removed 7.3.0) with the Argus set (22 items for Veiled Argunite) |
| 126160 [Lead Rider Jerek](https://www.wowhead.com/npc=126160) <Stable Master> | 31760 Miniwing, 37460 Rope Pet Leash, 44998 Argent Squire, 45022 Argent Gruntling, 46325 Withers, 65661 Blue Mini Jouster, 65662 Gold Mini Jouster, 66080 Tiny Flamefly, 68833 Panther Cub, 71076 Creepy Crate, 72042 Alliance Balloon, 72045 Horde Balloon | OPEN - wiki: Rope Pet Leash only |
| 127752 [Raelaara the Kind](https://www.wowhead.com/npc=127752) <Stable Master> | 37460 Rope Pet Leash | OPEN - wiki page lists no stock |

About 1,500 single items were also left out on vendors that do have stock now (the reference lists more items than the wiki confirmed). If a vendor you check in game is missing things, tell me the vendor and I'll list its left-out items.

## 3. Trainers and flight masters

| NPC | Question | Answer |
|---|---|---|
| 88254 [Julia Watkins](https://www.wowhead.com/npc=88254) <Portal Trainer> | Portal trainer (mage)? Teaches tab? | |
| 88255 [Samaeli Roseblade](https://www.wowhead.com/npc=88255) <Portal Trainer> | Portal trainer (mage)? Teaches tab? | |

Six battlemasters have the battlemaster flag but no battleground assigned: 62415, 62416, 62421, 62422, 62423, 62424 (Tushui / Huojin pandaren). **Which battleground queue do they open? (probably 'all battlegrounds')**

## 4. Creature loot - a sample to measure the reference data

No Legion creature drops anything but quest items yet. The references have loot for about 3,000 creature types, but nothing confirms it. Instead of checking all of them, check this sample. **For each creature open the Drops tab and write the 5 to 8 items with the highest drop chance, with the percentage.** I compare that with the reference list; if the sample matches well, the rest can be imported with a known error rate.

### Common open-world creatures (30 open)

| NPC | Top drops with % | Gold? |
|---|---|---|
| 108927 [Gluttonous Raven](https://www.wowhead.com/npc=108927) | | |
| 127280 [Antoran Bile Larva](https://www.wowhead.com/npc=127280) | | |
| 117502 [Resilient Roach](https://www.wowhead.com/npc=117502) | | |
| 106873 [Font of Arcane Energy](https://www.wowhead.com/npc=106873) | | |
| 93725 [Slithering Brownscale](https://www.wowhead.com/npc=93725) | | |
| 89829 [Highcrag Eagle](https://www.wowhead.com/npc=89829) | | |
| 125855 [Argus Moth](https://www.wowhead.com/npc=125855) | | |
| 117793 [Fledgling Fel Bat](https://www.wowhead.com/npc=117793) | | |
| 94193 [Terror Larva](https://www.wowhead.com/npc=94193) | | |
| 120693 [FX STalker](https://www.wowhead.com/npc=120693) | | |
| 107451 [Shal'dorei Civilian](https://www.wowhead.com/npc=107451) | | |
| 124046 [Bile Larva](https://www.wowhead.com/npc=124046) | | |
| 113752 [Shal'dorei Civilian](https://www.wowhead.com/npc=113752) | | |
| 111641 [Saltsea Droplet](https://www.wowhead.com/npc=111641) | | |
| 88989 [Violet Firefly](https://www.wowhead.com/npc=88989) | | |
| 101436 [Wormhole](https://www.wowhead.com/npc=101436) | | |
| 91824 [Bluffwalker Goat](https://www.wowhead.com/npc=91824) | | |
| 97735 [Long-Eared Owl](https://www.wowhead.com/npc=97735) | | |
| 97730 [Black-Footed Fox Kit](https://www.wowhead.com/npc=97730) | | |
| 89380 [Coastal Sandpiper](https://www.wowhead.com/npc=89380) | | |
| 103518 [Barbed Puffer](https://www.wowhead.com/npc=103518) | | |
| 97289 [Juvenile Scuttleback](https://www.wowhead.com/npc=97289) | | |
| 96989 [Catacomb Rat](https://www.wowhead.com/npc=96989) | | |
| 127266 [Antoran Bilescourge](https://www.wowhead.com/npc=127266) | | |
| 107667 [Crimson Rockshell](https://www.wowhead.com/npc=107667) | | |
| 125387 [Unstable Felshard](https://www.wowhead.com/npc=125387) | | |
| 113420 [Writhing Egg Sac](https://www.wowhead.com/npc=113420) | | |
| 110846 [Cove Raven](https://www.wowhead.com/npc=110846) | | |
| 113345 [Felspider](https://www.wowhead.com/npc=113345) | | |
| 91975 [Grapple Point](https://www.wowhead.com/npc=91975) | | |

### Dungeon and raid bosses (20 open)

| NPC | Top drops with % (any difficulty; say which) |
|---|---|
| 91003 [Rokmora](https://www.wowhead.com/npc=91003) | |
| 91005 [Naraxas](https://www.wowhead.com/npc=91005) | |
| 94960 [Hymdall](https://www.wowhead.com/npc=94960) | |
| 95833 [Hyrja](https://www.wowhead.com/npc=95833) | |
| 99868 [Fenryr](https://www.wowhead.com/npc=99868) | |
| 95675 [God-King Skovald](https://www.wowhead.com/npc=95675) | |
| 95676 [Odyn](https://www.wowhead.com/npc=95676) | |
| 91784 [Warlord Parjesh](https://www.wowhead.com/npc=91784) | |
| 91789 [Lady Hatecoil](https://www.wowhead.com/npc=91789) | |
| 91797 [King Deepbeard](https://www.wowhead.com/npc=91797) | |
| 91808 [Serpentrix](https://www.wowhead.com/npc=91808) | |
| 96028 [Wrath of Azshara](https://www.wowhead.com/npc=96028) | |
| 95886 [Ash'Golm](https://www.wowhead.com/npc=95886) | |
| 95887 [Glazer](https://www.wowhead.com/npc=95887) | |
| 95888 [Cordana Felsong](https://www.wowhead.com/npc=95888) | |
| 96756 [Ymiron, the Fallen King](https://www.wowhead.com/npc=96756) | |
| 96754 [Harbaron](https://www.wowhead.com/npc=96754) | |
| 96759 [Helya](https://www.wowhead.com/npc=96759) | |
| 98205 [Corstilax](https://www.wowhead.com/npc=98205) | |
| 98207 [Nal'tira](https://www.wowhead.com/npc=98207) | |

## 5. Chests, nodes and fishing

### Spawned chests / nodes with no loot (456 open)

These stand in the world and are empty. **Object page, tab 'Contains': what is in it (items and %)?**

| Object | Answer |
|---|---|
| 103821 [?](https://www.wowhead.com/object=103821) | |
| 208045 [Cache of the Broodmother](https://www.wowhead.com/object=208045) | |
| 211277 [Coffer of Forgotten Souls](https://www.wowhead.com/object=211277) | |
| 212922 [Cache of Tsulong](https://www.wowhead.com/object=212922) | |
| 212968 [Ancient Tome](https://www.wowhead.com/object=212968) | |
| 213074 [Box of Fancy Stuff](https://www.wowhead.com/object=213074) | |
| 224785 [Demonic Cache](https://www.wowhead.com/object=224785) | |
| 225817 [Spoils of Blackfathom](https://www.wowhead.com/object=225817) | |
| 232248 [Pippers' Buried Supplies](https://www.wowhead.com/object=232248) | |
| 232250 [Pippers' Buried Supplies](https://www.wowhead.com/object=232250) | |
| 232251 [Pippers' Buried Supplies](https://www.wowhead.com/object=232251) | |
| 232252 [Pippers' Buried Supplies](https://www.wowhead.com/object=232252) | |
| 232507 [Lunarfall Egg](https://www.wowhead.com/object=232507) | |
| 233107 [Small Treasure Chest](https://www.wowhead.com/object=233107) | |
| 236931 [Giants' Stash of Weapons](https://www.wowhead.com/object=236931) | |
| 237462 [Horribly Acidic Solution](https://www.wowhead.com/object=237462) | |
| 237464 [Soulsever Blade](https://www.wowhead.com/object=237464) | |
| 238940 [Academy Bookshelf](https://www.wowhead.com/object=238940) | |
| 239341 [Tidestone Shard](https://www.wowhead.com/object=239341) | |
| 239692 [Arcane-infused Egg](https://www.wowhead.com/object=239692) | |
| 239744 [Nar'thalas Academy Hat](https://www.wowhead.com/object=239744) | |
| 239745 [Nar'thalas Academy Wand](https://www.wowhead.com/object=239745) | |
| 240033 [Dim Ley Crystal](https://www.wowhead.com/object=240033) | |
| 240267 [Cracked Ley Crystal](https://www.wowhead.com/object=240267) | |
| 240286 [Crystal Oscillator](https://www.wowhead.com/object=240286) | |
| 240346 [Olive Sprig](https://www.wowhead.com/object=240346) | |
| 240519 [Small Treasure Chest](https://www.wowhead.com/object=240519) | |
| 240605 [Small Treasure Chest](https://www.wowhead.com/object=240605) | |
| 240608 [Small Treasure Chest](https://www.wowhead.com/object=240608) | |
| 240612 [Small Treasure Chest](https://www.wowhead.com/object=240612) | |
| 240614 [Small Treasure Chest](https://www.wowhead.com/object=240614) | |
| 240629 [Treasure Chest](https://www.wowhead.com/object=240629) | |
| 240630 [Small Treasure Chest](https://www.wowhead.com/object=240630) | |
| 240631 [Treasure Chest](https://www.wowhead.com/object=240631) | |
| 240634 [Treasure Chest](https://www.wowhead.com/object=240634) | |
| 240635 [Treasure Chest](https://www.wowhead.com/object=240635) | |
| 240638 [Disputed Treasure](https://www.wowhead.com/object=240638) | |
| 240639 [Glimmering Treasure Chest](https://www.wowhead.com/object=240639) | |
| 240641 [Treasure Chest](https://www.wowhead.com/object=240641) | |
| 240643 [Treasure Chest](https://www.wowhead.com/object=240643) | |
| 240644 [Small Treasure Chest](https://www.wowhead.com/object=240644) | |
| 240645 [Glimmering Treasure Chest](https://www.wowhead.com/object=240645) | |
| 240646 [Treasure Chest](https://www.wowhead.com/object=240646) | |
| 240651 [Small Treasure Chest](https://www.wowhead.com/object=240651) | |
| 240652 [Treasure Chest](https://www.wowhead.com/object=240652) | |
| 240653 [Small Treasure Chest](https://www.wowhead.com/object=240653) | |
| 240677 [Climbing Treads](https://www.wowhead.com/object=240677) | |
| 240681 [Oiled Cloak](https://www.wowhead.com/object=240681) | |
| 240690 [Treasure Chest](https://www.wowhead.com/object=240690) | |
| 241128 [Unguarded Thistleleaf Treasure](https://www.wowhead.com/object=241128) | |
| 241146 [Treasure Chest](https://www.wowhead.com/object=241146) | |
| 241147 [Small Treasure Chest](https://www.wowhead.com/object=241147) | |
| 241148 [Small Treasure Chest](https://www.wowhead.com/object=241148) | |
| 241149 [Small Treasure Chest](https://www.wowhead.com/object=241149) | |
| 241152 [Treasure Chest](https://www.wowhead.com/object=241152) | |
| 241153 [Small Treasure Chest](https://www.wowhead.com/object=241153) | |
| 241154 [Small Treasure Chest](https://www.wowhead.com/object=241154) | |
| 241155 [Treasure Chest](https://www.wowhead.com/object=241155) | |
| 241180 [Treasure Chest](https://www.wowhead.com/object=241180) | |
| 241206 [Small Treasure Chest](https://www.wowhead.com/object=241206) | |
| 241207 [Small Treasure Chest](https://www.wowhead.com/object=241207) | |
| 241208 [Treasure Chest](https://www.wowhead.com/object=241208) | |
| 241212 [Treasure Chest](https://www.wowhead.com/object=241212) | |
| 241213 [Small Treasure Chest](https://www.wowhead.com/object=241213) | |
| 241275 [Skyfire Medical Supplies](https://www.wowhead.com/object=241275) | |
| 241279 [Intact Thorignir Egg](https://www.wowhead.com/object=241279) | |
| 241280 [Treasure Chest](https://www.wowhead.com/object=241280) | |
| 241518 [Small Treasure Chest](https://www.wowhead.com/object=241518) | |
| 241557 [Small Treasure Chest](https://www.wowhead.com/object=241557) | |
| 241558 [Treasure Chest](https://www.wowhead.com/object=241558) | |
| 241562 [Small Treasure Chest](https://www.wowhead.com/object=241562) | |
| 241564 [Small Treasure Chest](https://www.wowhead.com/object=241564) | |
| 241633 [Small Metal Scrap](https://www.wowhead.com/object=241633) | |
| 241634 [Medium Metal Scrap](https://www.wowhead.com/object=241634) | |
| 241635 [Large Metal Scrap](https://www.wowhead.com/object=241635) | |
| 241639 [Warden's Glaive](https://www.wowhead.com/object=241639) | |
| 241665 [Treasure Chest](https://www.wowhead.com/object=241665) | |
| 241680 [Small Treasure Chest](https://www.wowhead.com/object=241680) | |
| 241717 [Glimmering Treasure Chest](https://www.wowhead.com/object=241717) | |
| 241767 [Treasure Chest](https://www.wowhead.com/object=241767) | |
| 241772 [Treasure Chest](https://www.wowhead.com/object=241772) | |
| 241773 [Small Treasure Chest](https://www.wowhead.com/object=241773) | |
| 241866 [Soulthorn](https://www.wowhead.com/object=241866) | |
| 241870 [Ashildir's Bones](https://www.wowhead.com/object=241870) | |
| 241871 [Ashildir's Bones](https://www.wowhead.com/object=241871) | |
| 241872 [Ashildir's Bones](https://www.wowhead.com/object=241872) | |
| 241873 [Ashildir's Bones](https://www.wowhead.com/object=241873) | |
| 241874 [Ashildir's Bones](https://www.wowhead.com/object=241874) | |
| 242250 [Small Treasure Chest](https://www.wowhead.com/object=242250) | |
| 242328 [Small Treasure Chest](https://www.wowhead.com/object=242328) | |
| 242346 [Small Treasure Chest](https://www.wowhead.com/object=242346) | |
| 242350 [Treasure Chest](https://www.wowhead.com/object=242350) | |
| 242446 [Small Treasure Chest](https://www.wowhead.com/object=242446) | |
| 242449 [Barrel of Corn](https://www.wowhead.com/object=242449) | |
| 242633 [Tanithria's Silkweave](https://www.wowhead.com/object=242633) | |
| 242634 [Tanithria's Thread](https://www.wowhead.com/object=242634) | |
| 242636 [Tanithria's Purple Dye](https://www.wowhead.com/object=242636) | |
| 242637 [Tanithria's Blue Dye](https://www.wowhead.com/object=242637) | |
| 242638 [Tanithria's Red Dye](https://www.wowhead.com/object=242638) | |
| 242639 [Tanithria's Green Dye](https://www.wowhead.com/object=242639) | |
| 242642 [Small Treasure Chest](https://www.wowhead.com/object=242642) | |
| 242643 [Small Treasure Chest](https://www.wowhead.com/object=242643) | |
| 242644 [Treasure Chest](https://www.wowhead.com/object=242644) | |
| 242645 [Small Treasure Chest](https://www.wowhead.com/object=242645) | |
| 242646 [Small Treasure Chest](https://www.wowhead.com/object=242646) | |
| 242660 [Small Treasure Chest](https://www.wowhead.com/object=242660) | |
| 242662 [Small Treasure Chest](https://www.wowhead.com/object=242662) | |
| 242663 [Small Treasure Chest](https://www.wowhead.com/object=242663) | |
| 242664 [Treasure Chest](https://www.wowhead.com/object=242664) | |
| 242665 [Small Treasure Chest](https://www.wowhead.com/object=242665) | |
| 242666 [Treasure Chest](https://www.wowhead.com/object=242666) | |
| 242667 [Small Treasure Chest](https://www.wowhead.com/object=242667) | |
| 242668 [Glimmering Treasure Chest](https://www.wowhead.com/object=242668) | |
| 242669 [Small Treasure Chest](https://www.wowhead.com/object=242669) | |
| 242670 [Treasure Chest](https://www.wowhead.com/object=242670) | |
| 242671 [Glimmering Treasure Chest](https://www.wowhead.com/object=242671) | |
| 242675 [Small Treasure Chest](https://www.wowhead.com/object=242675) | |
| 242678 [Treasure Chest](https://www.wowhead.com/object=242678) | |
| 242683 [Treasure Chest](https://www.wowhead.com/object=242683) | |
| 242959 [Treasure Chest](https://www.wowhead.com/object=242959) | |
| 243048 [Leyweavers' Amber Dye](https://www.wowhead.com/object=243048) | |
| 243049 [Leyweavers' Silkweave](https://www.wowhead.com/object=243049) | |
| 243050 [Leyweavers' Sharpened Spritethorns](https://www.wowhead.com/object=243050) | |
| 243052 [Leyweavers' Runic Catgut](https://www.wowhead.com/object=243052) | |
| 243321 [Feral Stone](https://www.wowhead.com/object=243321) | |
| 243322 [Guardian Stone](https://www.wowhead.com/object=243322) | |
| 243323 [Balance Stone](https://www.wowhead.com/object=243323) | |
| 243562 [Crate of Khadgar's Whiskers](https://www.wowhead.com/object=243562) | |
| 243639 [Siphoning Crystal](https://www.wowhead.com/object=243639) | |
| 243688 [Treasure Chest](https://www.wowhead.com/object=243688) | |
| 243698 [Glimmering Treasure Chest](https://www.wowhead.com/object=243698) | |
| 243773 [Treasure Chest](https://www.wowhead.com/object=243773) | |
| 243798 [A Steamy Jewelry Box](https://www.wowhead.com/object=243798) | |
| 243819 [Yotnar's Left Arm](https://www.wowhead.com/object=243819) | |
| 243820 [Yotnar's Right Arm](https://www.wowhead.com/object=243820) | |
| 243822 [Yotnar's Right Foot](https://www.wowhead.com/object=243822) | |
| 243823 [Yotnar's  Left Foot](https://www.wowhead.com/object=243823) | |
| 243952 [Twisted Root](https://www.wowhead.com/object=243952) | |
| 243953 [Twisted Root](https://www.wowhead.com/object=243953) | |
| 243954 [Twisted Root](https://www.wowhead.com/object=243954) | |
| 243971 [Chains of Resistance](https://www.wowhead.com/object=243971) | |
| 243972 [Wheel of Fortitude](https://www.wowhead.com/object=243972) | |
| 243973 [Rod of Bearing](https://www.wowhead.com/object=243973) | |
| 244000 [Saris' Hammer](https://www.wowhead.com/object=244000) | |
| 244001 [Saris' Research](https://www.wowhead.com/object=244001) | |
| 244494 [Treasure Chest](https://www.wowhead.com/object=244494) | |
| 244779 [Ancient Vrykul Rune Tablet](https://www.wowhead.com/object=244779) | |
| 244786 [Felwort](https://www.wowhead.com/object=244786) | |
| 244824 [Leather Shipment](https://www.wowhead.com/object=244824) | |
| 244828 [The Fjarnskaggl Fjormula](https://www.wowhead.com/object=244828) | |
| 244829 [The Tangled Beard](https://www.wowhead.com/object=244829) | |
| 244830 [Herblore of the Ancients](https://www.wowhead.com/object=244830) | |
| 244841 [Eagle Egg](https://www.wowhead.com/object=244841) | |
| 244853 [Tharillon's Stash](https://www.wowhead.com/object=244853) | |
| 244887 [Small Treasure Chest](https://www.wowhead.com/object=244887) | |
| 244899 [Small Treasure Chest](https://www.wowhead.com/object=244899) | |
| 244901 [Treasure Chest](https://www.wowhead.com/object=244901) | |
| 244902 [Treasure Chest](https://www.wowhead.com/object=244902) | |
| 244903 [Treasure Chest](https://www.wowhead.com/object=244903) | |
| 244909 [Small Treasure Chest](https://www.wowhead.com/object=244909) | |
| 244912 [Small Treasure Chest](https://www.wowhead.com/object=244912) | |
| 244913 [Treasure Chest](https://www.wowhead.com/object=244913) | |
| 245171 [Agnes' Skinning Knife](https://www.wowhead.com/object=245171) | |
| 245186 [Clump of Cliffthorn Twigs](https://www.wowhead.com/object=245186) | |
| 245198 [Black Rook Armor](https://www.wowhead.com/object=245198) | |
| 245199 [Drogbar Stash](https://www.wowhead.com/object=245199) | |
| 245230 [Scale of Deathwing](https://www.wowhead.com/object=245230) | |
| 245236 [Encyclopedia Botanica](https://www.wowhead.com/object=245236) | |
| 245357 [Candleking's Special Candle](https://www.wowhead.com/object=245357) | |
| 245368 [Namha's Tanning Mixture](https://www.wowhead.com/object=245368) | |
| 245483 [Tidestone Shard](https://www.wowhead.com/object=245483) | |
| 245484 [Tidestone Shard](https://www.wowhead.com/object=245484) | |
| 245485 [Tidestone Shard](https://www.wowhead.com/object=245485) | |
| 245486 [Tidestone Shard](https://www.wowhead.com/object=245486) | |
| 245507 [Supply Cache](https://www.wowhead.com/object=245507) | |
| 245524 [Treasure Chest](https://www.wowhead.com/object=245524) | |
| 245525 [Small Treasure Chest](https://www.wowhead.com/object=245525) | |
| 245528 [Treasure Chest](https://www.wowhead.com/object=245528) | |
| 245529 [Small Treasure Chest](https://www.wowhead.com/object=245529) | |
| 245530 [Glimmering Treasure Chest](https://www.wowhead.com/object=245530) | |
| 245531 [Small Treasure Chest](https://www.wowhead.com/object=245531) | |
| 245532 [Treasure Chest](https://www.wowhead.com/object=245532) | |
| 245533 [Treasure Chest](https://www.wowhead.com/object=245533) | |
| 245534 [Small Treasure Chest](https://www.wowhead.com/object=245534) | |
| 245536 [Glimmering Treasure Chest](https://www.wowhead.com/object=245536) | |
| 245537 [Glimmering Treasure Chest](https://www.wowhead.com/object=245537) | |
| 245538 [Small Treasure Chest](https://www.wowhead.com/object=245538) | |
| 245541 [Small Treasure Chest](https://www.wowhead.com/object=245541) | |
| 245542 [Treasure Chest](https://www.wowhead.com/object=245542) | |
| 245543 [Treasure Chest](https://www.wowhead.com/object=245543) | |
| 245545 [Small Treasure Chest](https://www.wowhead.com/object=245545) | |
| 245547 [Small Treasure Chest](https://www.wowhead.com/object=245547) | |
| 245548 [Treasure Chest](https://www.wowhead.com/object=245548) | |
| 245550 [Treasure Chest](https://www.wowhead.com/object=245550) | |
| 245551 [Small Treasure Chest](https://www.wowhead.com/object=245551) | |
| 245553 [Treasure Chest](https://www.wowhead.com/object=245553) | |
| 245555 [Small Treasure Chest](https://www.wowhead.com/object=245555) | |
| 245579 [Treasure Chest](https://www.wowhead.com/object=245579) | |
| 245580 [Small Treasure Chest](https://www.wowhead.com/object=245580) | |
| 245581 [Small Treasure Chest](https://www.wowhead.com/object=245581) | |
| 245601 [Small Treasure Chest](https://www.wowhead.com/object=245601) | |
| 245602 [Treasure Chest](https://www.wowhead.com/object=245602) | |
| 245603 [Small Treasure Chest](https://www.wowhead.com/object=245603) | |
| 245620 [Mu'sha's Tears](https://www.wowhead.com/object=245620) | |
| 245681 [Sealed Jar](https://www.wowhead.com/object=245681) | |
| 245682 [Incense Bundle](https://www.wowhead.com/object=245682) | |
| 245791 [Ancient Chest](https://www.wowhead.com/object=245791) | |
| 245792 [Driftwood](https://www.wowhead.com/object=245792) | |
| 245843 [Jabrul's Bag of Jewels](https://www.wowhead.com/object=245843) | |
| 245887 [Driftwood](https://www.wowhead.com/object=245887) | |
| 245940 [Fel-Infused Plate](https://www.wowhead.com/object=245940) | |
| 246037 [Treasure Chest](https://www.wowhead.com/object=246037) | |
| 246125 [Musty Crate](https://www.wowhead.com/object=246125) | |
| 246126 [Ancient Chest](https://www.wowhead.com/object=246126) | |
| 246127 [Ancient Chest](https://www.wowhead.com/object=246127) | |
| 246205 [Small Treasure Chest](https://www.wowhead.com/object=246205) | |
| 246206 [Small Treasure Chest](https://www.wowhead.com/object=246206) | |
| 246229 [Cracked Warpsleeve](https://www.wowhead.com/object=246229) | |
| 246252 [Vrykul Crucible](https://www.wowhead.com/object=246252) | |
| 246254 [Dusty Coffer](https://www.wowhead.com/object=246254) | |
| 246266 [Custom Jewelry Order](https://www.wowhead.com/object=246266) | |
| 246488 [Cursed Queenfish School](https://www.wowhead.com/object=246488) | |
| 246489 [Mossgill Perch School](https://www.wowhead.com/object=246489) | |
| 246490 [Highmountain Salmon School](https://www.wowhead.com/object=246490) | |
| 246491 [Fever of Stormrays](https://www.wowhead.com/object=246491) | |
| 246492 [Runescale Koi School](https://www.wowhead.com/object=246492) | |
| 246493 [Black Barracuda School](https://www.wowhead.com/object=246493) | |
| 246522 [Fel Reaver Arm](https://www.wowhead.com/object=246522) | |
| 246523 [Fel Reaver Leg](https://www.wowhead.com/object=246523) | |
| 246524 [Small Treasure Chest](https://www.wowhead.com/object=246524) | |
| 246525 [Fel-Infused Plate](https://www.wowhead.com/object=246525) | |
| 246527 [Fel-Infused Plate](https://www.wowhead.com/object=246527) | |
| 246702 [Anthology of the Guard](https://www.wowhead.com/object=246702) | |
| 246703 [Magical Manifest of the Moon](https://www.wowhead.com/object=246703) | |
| 246710 [Nomi's Silver Mackerel](https://www.wowhead.com/object=246710) | |
| 246712 [Murloc Trinket](https://www.wowhead.com/object=246712) | |
| 246816 [Hippogryph Vial](https://www.wowhead.com/object=246816) | |
| 246915 [Mammoth Skin Bag](https://www.wowhead.com/object=246915) | |
| 246963 [Lunarwing Lily](https://www.wowhead.com/object=246963) | |
| 247023 [Shadowbloom](https://www.wowhead.com/object=247023) | |
| 247050 [Mornath's Curio Chest](https://www.wowhead.com/object=247050) | |
| 247063 [Demonwaste Pile](https://www.wowhead.com/object=247063) | |
| 247339 [Chest of Shrouds](https://www.wowhead.com/object=247339) | |
| 247398 [Felsoul Keyring](https://www.wowhead.com/object=247398) | |
| 247412 [Arcane Trap](https://www.wowhead.com/object=247412) | |
| 247497 [Wild Northern Barracuda School](https://www.wowhead.com/object=247497) | |
| 247500 [Ancient Highmountain Artifact](https://www.wowhead.com/object=247500) | |
| 247695 [Elementium Slats](https://www.wowhead.com/object=247695) | |
| 248080 [Needle Coral](https://www.wowhead.com/object=248080) | |
| 248093 [Box of Bear Fur](https://www.wowhead.com/object=248093) | |
| 248407 [Kel'danath's Manaflask](https://www.wowhead.com/object=248407) | |
| 248416 [Shadowfen Heirlooms](https://www.wowhead.com/object=248416) | |
| 248887 [Pile of Ancient Arkhana](https://www.wowhead.com/object=248887) | |
| 248930 [Crate of Corks](https://www.wowhead.com/object=248930) | |
| 248931 [Smolderhide Firewater](https://www.wowhead.com/object=248931) | |
| 249000 [Ripe Pumpkin](https://www.wowhead.com/object=249000) | |
| 249021 [Enchanted Party Mask](https://www.wowhead.com/object=249021) | |
| 249024 [Precipitating Powder](https://www.wowhead.com/object=249024) | |
| 249406 [The Master's Journal pt. 1](https://www.wowhead.com/object=249406) | |
| 249407 [The Master's Journal pt. 2](https://www.wowhead.com/object=249407) | |
| 249408 [The Master's Journal pt. 3](https://www.wowhead.com/object=249408) | |
| 249460 [Crate of Sabelite Sulfate](https://www.wowhead.com/object=249460) | |
| 249462 [Crate of Dragur Dust](https://www.wowhead.com/object=249462) | |
| 249729 [The Masterful Miller's Manual](https://www.wowhead.com/object=249729) | |
| 249997 [Small Treasure Chest](https://www.wowhead.com/object=249997) | |
| 250080 [Small Treasure Chest](https://www.wowhead.com/object=250080) | |
| 250081 [Small Treasure Chest](https://www.wowhead.com/object=250081) | |
| 250083 [Small Treasure Chest](https://www.wowhead.com/object=250083) | |
| 250084 [Small Treasure Chest](https://www.wowhead.com/object=250084) | |
| 250085 [Small Treasure Chest](https://www.wowhead.com/object=250085) | |
| 250087 [Small Treasure Chest](https://www.wowhead.com/object=250087) | |
| 250088 [Small Treasure Chest](https://www.wowhead.com/object=250088) | |
| 250090 [Small Treasure Chest](https://www.wowhead.com/object=250090) | |
| 250091 [Small Treasure Chest](https://www.wowhead.com/object=250091) | |
| 250092 [Treasure Chest](https://www.wowhead.com/object=250092) | |
| 250093 [Idol of the Claw](https://www.wowhead.com/object=250093) | |
| 250095 [Idol of the Paw](https://www.wowhead.com/object=250095) | |
| 250096 [Idol of the Moon](https://www.wowhead.com/object=250096) | |
| 250097 [Small Treasure Chest](https://www.wowhead.com/object=250097) | |
| 250098 [Small Treasure Chest](https://www.wowhead.com/object=250098) | |
| 250104 [Small Treasure Chest](https://www.wowhead.com/object=250104) | |
| 250239 [Bottle of Arcwine](https://www.wowhead.com/object=250239) | |
| 250240 [Bottle of Arcwine](https://www.wowhead.com/object=250240) | |
| 250267 [Felsurge Egg](https://www.wowhead.com/object=250267) | |
| 250372 [Courtship Rituals of the Skrog](https://www.wowhead.com/object=250372) | |
| 250373 [Encyclopedia Azsunica (K-M)](https://www.wowhead.com/object=250373) | |
| 250374 [Draconic Compendium, Volume III](https://www.wowhead.com/object=250374) | |
| 250413 [Oren's Prized Possessions](https://www.wowhead.com/object=250413) | |
| 250447 [Grimoire of Damnation](https://www.wowhead.com/object=250447) | |
| 250541 [Treasure Chest](https://www.wowhead.com/object=250541) | |
| 250903 [Large Ceremonial Drum](https://www.wowhead.com/object=250903) | |
| 250904 [Medium Ceremonial Drum](https://www.wowhead.com/object=250904) | |
| 250984 [Small Treasure Chest](https://www.wowhead.com/object=250984) | |
| 250985 [Treasure Chest](https://www.wowhead.com/object=250985) | |
| 250987 [Small Treasure Chest](https://www.wowhead.com/object=250987) | |
| 251007 [Crate of Ancient Relics](https://www.wowhead.com/object=251007) | |
| 251008 [Ancient Dreyrgrot Tablet](https://www.wowhead.com/object=251008) | |
| 251021 [Medical Supply Crate](https://www.wowhead.com/object=251021) | |
| 251022 [Medical Supply Crate](https://www.wowhead.com/object=251022) | |
| 251023 [Medical Supply Crate](https://www.wowhead.com/object=251023) | |
| 251052 [Protected Treasure Chest](https://www.wowhead.com/object=251052) | |
| 251482 [Remains of the Fallen](https://www.wowhead.com/object=251482) | |
| 251552 [Small Treasure Chest](https://www.wowhead.com/object=251552) | |
| 251563 [Small Ley Crystal](https://www.wowhead.com/object=251563) | |
| 251641 [Suramar Leyline Map](https://www.wowhead.com/object=251641) | |
| 251713 [Small Treasure Chest](https://www.wowhead.com/object=251713) | |
| 251714 [Small Treasure Chest](https://www.wowhead.com/object=251714) | |
| 251716 [Glimmering Treasure Chest](https://www.wowhead.com/object=251716) | |
| 251720 [Small Treasure Chest](https://www.wowhead.com/object=251720) | |
| 251723 [Small Treasure Chest](https://www.wowhead.com/object=251723) | |
| 251738 [Treasure Chest](https://www.wowhead.com/object=251738) | |
| 251761 [Small Treasure Chest](https://www.wowhead.com/object=251761) | |
| 251762 [Small Treasure Chest](https://www.wowhead.com/object=251762) | |
| 251764 [Small Treasure Chest](https://www.wowhead.com/object=251764) | |
| 251771 [Fel Engine Injector](https://www.wowhead.com/object=251771) | |
| 251772 [Small Treasure Chest](https://www.wowhead.com/object=251772) | |
| 251774 [Soul Configuration Matrix](https://www.wowhead.com/object=251774) | |
| 251776 [Small Treasure Chest](https://www.wowhead.com/object=251776) | |
| 251780 [Small Treasure Chest](https://www.wowhead.com/object=251780) | |
| 251782 [Small Treasure Chest](https://www.wowhead.com/object=251782) | |
| 251792 [Small Treasure Chest](https://www.wowhead.com/object=251792) | |
| 251820 [Treasure Chest](https://www.wowhead.com/object=251820) | |
| 251853 [Small Treasure Chest](https://www.wowhead.com/object=251853) | |
| 251854 [Small Treasure Chest](https://www.wowhead.com/object=251854) | |
| 251856 [Small Treasure Chest](https://www.wowhead.com/object=251856) | |
| 251959 [Ancient Elven Chest](https://www.wowhead.com/object=251959) | |
| 252064 [Grand Challenger's Bounty](https://www.wowhead.com/object=252064) | |
| 252239 [Shipwreck Debris](https://www.wowhead.com/object=252239) | |
| 252412 [Mound of Dirt](https://www.wowhead.com/object=252412) | |
| 252432 [Shimmering Ancient Mana Cluster](https://www.wowhead.com/object=252432) | |
| 252437 [The Fate of Aegwynn](https://www.wowhead.com/object=252437) | |
| 252446 [Shimmering Ancient Mana Cluster](https://www.wowhead.com/object=252446) | |
| 252447 [Shimmering Ancient Mana Cluster](https://www.wowhead.com/object=252447) | |
| 252448 [Shimmering Ancient Mana Cluster](https://www.wowhead.com/object=252448) | |
| 252449 [Shimmering Ancient Mana Cluster](https://www.wowhead.com/object=252449) | |
| 252450 [Shimmering Ancient Mana Cluster](https://www.wowhead.com/object=252450) | |
| 252692 [Nightborne Jewelry Case](https://www.wowhead.com/object=252692) | |
| 252803 [Small Treasure Chest](https://www.wowhead.com/object=252803) | |
| 252805 [Treasure Chest](https://www.wowhead.com/object=252805) | |
| 252808 [Small Treasure Chest](https://www.wowhead.com/object=252808) | |
| 252809 [Treasure Chest](https://www.wowhead.com/object=252809) | |
| 252810 [Small Treasure Chest](https://www.wowhead.com/object=252810) | |
| 252819 [Small Treasure Chest](https://www.wowhead.com/object=252819) | |
| 252820 [Small Treasure Chest](https://www.wowhead.com/object=252820) | |
| 252821 [Treasure Chest](https://www.wowhead.com/object=252821) | |
| 252822 [Glimmering Treasure Chest](https://www.wowhead.com/object=252822) | |
| 252824 [Treasure Chest](https://www.wowhead.com/object=252824) | |
| 252828 [Small Treasure Chest](https://www.wowhead.com/object=252828) | |
| 252829 [Small Treasure Chest](https://www.wowhead.com/object=252829) | |
| 252830 [Small Treasure Chest](https://www.wowhead.com/object=252830) | |
| 252831 [Glimmering Treasure Chest](https://www.wowhead.com/object=252831) | |
| 252832 [Small Treasure Chest](https://www.wowhead.com/object=252832) | |
| 252833 [Treasure Chest](https://www.wowhead.com/object=252833) | |
| 252834 [Small Treasure Chest](https://www.wowhead.com/object=252834) | |
| 252835 [Small Treasure Chest](https://www.wowhead.com/object=252835) | |
| 252836 [Small Treasure Chest](https://www.wowhead.com/object=252836) | |
| 252837 [Treasure Chest](https://www.wowhead.com/object=252837) | |
| 252838 [Treasure Chest](https://www.wowhead.com/object=252838) | |
| 252840 [Small Treasure Chest](https://www.wowhead.com/object=252840) | |
| 252842 [Treasure Chest](https://www.wowhead.com/object=252842) | |
| 252851 [Which Came First, the Tree or the Seed?](https://www.wowhead.com/object=252851) | |
| 252852 [Druids of the Pack](https://www.wowhead.com/object=252852) | |
| 252881 [Treasure Chest](https://www.wowhead.com/object=252881) | |
| 252882 [Treasure Chest](https://www.wowhead.com/object=252882) | |
| 252883 [Treasure Chest](https://www.wowhead.com/object=252883) | |
| 253999 [Stolen Skyhorn Goods](https://www.wowhead.com/object=253999) | |
| 254006 [Enchanted Burial Urn](https://www.wowhead.com/object=254006) | |
| 254008 [Kyrtos's Research Notes](https://www.wowhead.com/object=254008) | |
| 254023 [Arcane Power Unit](https://www.wowhead.com/object=254023) | |
| 254024 [Small Treasure Chest](https://www.wowhead.com/object=254024) | |
| 254025 [Small Treasure Chest](https://www.wowhead.com/object=254025) | |
| 254027 [Small Treasure Chest](https://www.wowhead.com/object=254027) | |
| 254126 [Small Treasure Chest](https://www.wowhead.com/object=254126) | |
| 254128 [Treasure Chest](https://www.wowhead.com/object=254128) | |
| 254141 [Small Treasure Chest](https://www.wowhead.com/object=254141) | |
| 255828 [Small Treasure Chest](https://www.wowhead.com/object=255828) | |
| 257290 [Highmountain Clan Chest](https://www.wowhead.com/object=257290) | |
| 257291 [Nightborne Treasure Chest](https://www.wowhead.com/object=257291) | |
| 257393 [Treasure Chest](https://www.wowhead.com/object=257393) | |
| 257545 [Treasure Chest](https://www.wowhead.com/object=257545) | |
| 257978 [Treasure Chest](https://www.wowhead.com/object=257978) | |
| 258034 [Protected Treasure Chest](https://www.wowhead.com/object=258034) | |
| 258849 [Ancient Dreyrgrot Tablet](https://www.wowhead.com/object=258849) | |
| 258850 [Ancient Dreyrgrot Tablet](https://www.wowhead.com/object=258850) | |
| 258851 [Ancient Dreyrgrot Tablet](https://www.wowhead.com/object=258851) | |
| 265474 [Fel Chest](https://www.wowhead.com/object=265474) | |
| 265526 [Treasure Chest](https://www.wowhead.com/object=265526) | |
| 265551 [Shipwrecked Supplies](https://www.wowhead.com/object=265551) | |
| 265552 [Shipwrecked Supplies](https://www.wowhead.com/object=265552) | |
| 265554 [Shipwrecked Supplies](https://www.wowhead.com/object=265554) | |
| 265597 [Sealed Tome](https://www.wowhead.com/object=265597) | |
| 265598 [Sealed Tome](https://www.wowhead.com/object=265598) | |
| 265599 [Sealed Tome](https://www.wowhead.com/object=265599) | |
| 265600 [Sealed Tome](https://www.wowhead.com/object=265600) | |
| 265602 [Sealed Tome](https://www.wowhead.com/object=265602) | |
| 265605 [Sealed Tome](https://www.wowhead.com/object=265605) | |
| 266592 [Medivh's Footlocker](https://www.wowhead.com/object=266592) | |
| 267190 [Tri-Disc of Fire](https://www.wowhead.com/object=267190) | |
| 268532 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268532) | |
| 268533 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268533) | |
| 268534 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268534) | |
| 268535 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268535) | |
| 268536 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268536) | |
| 268537 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268537) | |
| 268538 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268538) | |
| 268539 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268539) | |
| 268540 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268540) | |
| 268541 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268541) | |
| 268542 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268542) | |
| 268543 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268543) | |
| 268544 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268544) | |
| 268545 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268545) | |
| 268546 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268546) | |
| 268547 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268547) | |
| 268548 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268548) | |
| 268549 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268549) | |
| 268550 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268550) | |
| 268551 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268551) | |
| 268552 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268552) | |
| 268553 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268553) | |
| 268554 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268554) | |
| 268555 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268555) | |
| 268556 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268556) | |
| 268557 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268557) | |
| 268558 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268558) | |
| 268559 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268559) | |
| 268560 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268560) | |
| 268561 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268561) | |
| 268563 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268563) | |
| 268564 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268564) | |
| 268565 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268565) | |
| 268566 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268566) | |
| 268567 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268567) | |
| 268568 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268568) | |
| 268569 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268569) | |
| 268570 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268570) | |
| 268571 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268571) | |
| 268572 [Curious Wyrmtongue Cache](https://www.wowhead.com/object=268572) | |
| 271114 [Eredar Bones](https://www.wowhead.com/object=271114) | |
| 271689 [Fel Energy Shard](https://www.wowhead.com/object=271689) | |
| 272744 [Vorel's Chest](https://www.wowhead.com/object=272744) | |
| 272745 [Lightweave Loom](https://www.wowhead.com/object=272745) | |
| 272918 [Gilded Triumvirate Chest](https://www.wowhead.com/object=272918) | |
| 276224 [Chest of Ill-Gotten Gains](https://www.wowhead.com/object=276224) | |
| 276226 [Void-Tinged Chest](https://www.wowhead.com/object=276226) | |
| 276229 [Shattered House Chest](https://www.wowhead.com/object=276229) | |
| 276230 [Doomseeker's Treasure](https://www.wowhead.com/object=276230) | |
| 276489 [Legion Tower Chest](https://www.wowhead.com/object=276489) | |
| 277204 [Forgotten Legion Supplies](https://www.wowhead.com/object=277204) | |
| 277205 [Ancient Legion War Cache](https://www.wowhead.com/object=277205) | |
| 277208 [Timeworn Fel Chest](https://www.wowhead.com/object=277208) | |
| 277340 [Secret Augari Chest](https://www.wowhead.com/object=277340) | |
| 277342 [Augari Goods](https://www.wowhead.com/object=277342) | |
| 277343 [Long-Lost Augari Treasure](https://www.wowhead.com/object=277343) | |
| 277344 [Precious Augari Keepsakes](https://www.wowhead.com/object=277344) | |
| 278802 [Weathered Supply Crate](https://www.wowhead.com/object=278802) | |

Another 1360 chest / node types have no loot but are not spawned anywhere, so they don't matter yet.

### Fishing in Legion zones

No database has Legion fishing data. **For each zone, the zone page's 'Fishing' tab: which fish and what %?** Also the fishing skill needed, if shown.

| Zone | Answer |
|---|---|
| 7334 [Azsuna](https://www.wowhead.com/zone=7334) | |
| 7558 [Val'sharah](https://www.wowhead.com/zone=7558) | |
| 7503 [Highmountain](https://www.wowhead.com/zone=7503) | |
| 7541 [Stormheim](https://www.wowhead.com/zone=7541) | |
| 7637 [Suramar](https://www.wowhead.com/zone=7637) | |
| 7502 [Dalaran](https://www.wowhead.com/zone=7502) | |
| 7543 [Broken Shore](https://www.wowhead.com/zone=7543) | |
| 8574 [Krokuun](https://www.wowhead.com/zone=8574) | |
| 8701 [Mac'Aree](https://www.wowhead.com/zone=8701) | |
| 8899 [Antoran Wastes](https://www.wowhead.com/zone=8899) | |

Fishing schools (pools) also need loot: Black Barracuda School, Cursed Queenfish School, Fever of Stormrays, Highmountain Salmon School, Mossgill Perch School, Runescale Koi School, Rift/other Legion schools - search the school name on Wowhead, tab 'Contains'.

## 6. Quest objects that do not exist in our database

119 objects that a quest asks the player to use, but no database has the object's data. These quests cannot be completed. **Object page: name, and what kind of thing is it (chest you loot, thing you click, door)? Is it 'Added in patch' 7.x?**

| Object | Quest(s) | Answer: name / type / patch |
|---|---|---|
| 223138 [object](https://www.wowhead.com/object=223138) | 33155 [Task: Destroy Iron Horde Banners](https://www.wowhead.com/quest=33155) | |
| 223456 [object](https://www.wowhead.com/object=223456) | 33351 [Become Chief](https://www.wowhead.com/quest=33351) | |
| 223458 [object](https://www.wowhead.com/object=223458) | 30759 [Sotelo's Quest](https://www.wowhead.com/quest=30759) | |
| 223507 [object](https://www.wowhead.com/object=223507) | 33074 [The Memory of Fire](https://www.wowhead.com/quest=33074) | |
| 225671 [object](https://www.wowhead.com/object=225671) | 33516 [Un-Safety First](https://www.wowhead.com/quest=33516) | |
| 225672 [object](https://www.wowhead.com/object=225672) | 33516 [Un-Safety First](https://www.wowhead.com/quest=33516) | |
| 225673 [object](https://www.wowhead.com/object=225673) | 33516 [Un-Safety First](https://www.wowhead.com/quest=33516) | |
| 225674 [object](https://www.wowhead.com/object=225674) | 33516 [Un-Safety First](https://www.wowhead.com/quest=33516) | |
| 226469 [object](https://www.wowhead.com/object=226469) | 33817 [Signs of a Struggle](https://www.wowhead.com/quest=33817) | |
| 227010 [object](https://www.wowhead.com/object=227010) | 33939 [Destroying Their Supplies](https://www.wowhead.com/quest=33939) | |
| 227230 [object](https://www.wowhead.com/object=227230) | 33877 [Destroy Diggers [PH]](https://www.wowhead.com/quest=33877) | |
| 228534 [object](https://www.wowhead.com/object=228534) | 34281 [Out of the Chains](https://www.wowhead.com/quest=34281) | |
| 229026 [object](https://www.wowhead.com/object=229026) | 34362 [The Shadow Gate](https://www.wowhead.com/quest=34362), 34381 [The Shadow Gate](https://www.wowhead.com/quest=34381) | |
| 234433 [object](https://www.wowhead.com/object=234433) | 36338 [Assault on Shattrath Harbor](https://www.wowhead.com/quest=36338), 36808 [Assault on Shattrath Harbor](https://www.wowhead.com/quest=36808), 37635 [Assault on Shattrath Harbor](https://www.wowhead.com/quest=37635) | |
| 235317 [object](https://www.wowhead.com/object=235317) | 36744 [Pristine Wolfskin Snowshoes](https://www.wowhead.com/quest=36744) | |
| 235318 [object](https://www.wowhead.com/object=235318) | 36745 [Pristine Warsinger's Drums](https://www.wowhead.com/quest=36745) | |
| 235321 [object](https://www.wowhead.com/object=235321) | 36748 [Pristine Metalworker's Hammer](https://www.wowhead.com/quest=36748) | |
| 235329 [object](https://www.wowhead.com/object=235329) | 36756 [Pristine Ancestral Talisman](https://www.wowhead.com/quest=36756) | |
| 235331 [object](https://www.wowhead.com/object=235331) | 36758 [Pristine Flask of Blazegrease](https://www.wowhead.com/quest=36758) | |
| 235333 [object](https://www.wowhead.com/object=235333) | 36760 [Pristine Doomsday Prophecy](https://www.wowhead.com/quest=36760) | |
| 235339 [object](https://www.wowhead.com/object=235339) | 36766 [Pristine Mortar and Pestle](https://www.wowhead.com/quest=36766) | |
| 237264 [object](https://www.wowhead.com/object=237264) | 36818 [Assault on Mok'gol Watchpost](https://www.wowhead.com/quest=36818), 36819 [Assault on Mok'gol Watchpost](https://www.wowhead.com/quest=36819), 37629 [Assault on Mok'gol Watchpost](https://www.wowhead.com/quest=37629) | |
| 239808 [object](https://www.wowhead.com/object=239808) | 37852 [Amulet of Rukhmar: The Apexis Device](https://www.wowhead.com/quest=37852), 37993 [Amulet of Rukhmar: The Apexis Device](https://www.wowhead.com/quest=37993) | |
| 239964 [object](https://www.wowhead.com/object=239964) | 37945 [The Silent Skull: Taking from the Taker](https://www.wowhead.com/quest=37945), 37996 [The Silent Skull: Taking from the Taker](https://www.wowhead.com/quest=37996) | |
| 239978 [object](https://www.wowhead.com/object=239978) | 37837 [An Inside Job](https://www.wowhead.com/quest=37837), 40501 [REUSEME_40501](https://www.wowhead.com/quest=40501) | |
| 240010 [object](https://www.wowhead.com/object=240010) | 37837 [An Inside Job](https://www.wowhead.com/quest=37837), 40501 [REUSEME_40501](https://www.wowhead.com/quest=40501) | |
| 240053 [object](https://www.wowhead.com/object=240053) | 37979 [Dream of Argus: The Crystal Reborn](https://www.wowhead.com/quest=37979), 37997 [Dream of Argus: The Crystal Reborn](https://www.wowhead.com/quest=37997) | |
| 240566 [object](https://www.wowhead.com/object=240566) | 37466 [The Broken Academy](https://www.wowhead.com/quest=37466) | |
| 240685 [object](https://www.wowhead.com/object=240685) | 38416 [Secrets of the Sargerei](https://www.wowhead.com/quest=38416), 38562 [Secrets of the Sargerei](https://www.wowhead.com/quest=38562) | |
| 240686 [object](https://www.wowhead.com/object=240686) | 38416 [Secrets of the Sargerei](https://www.wowhead.com/quest=38416), 38562 [Secrets of the Sargerei](https://www.wowhead.com/quest=38562) | |
| 240688 [object](https://www.wowhead.com/object=240688) | 38416 [Secrets of the Sargerei](https://www.wowhead.com/quest=38416), 38562 [Secrets of the Sargerei](https://www.wowhead.com/quest=38562) | |
| 241117 [object](https://www.wowhead.com/object=241117) | 38462 [Breaching the Barrier](https://www.wowhead.com/quest=38462) | |
| 241118 [object](https://www.wowhead.com/object=241118) | 38462 [Breaching the Barrier](https://www.wowhead.com/quest=38462) | |
| 241119 [object](https://www.wowhead.com/object=241119) | 38462 [Breaching the Barrier](https://www.wowhead.com/quest=38462) | |
| 241428 [object](https://www.wowhead.com/object=241428) | 38571 [The Train Gang](https://www.wowhead.com/quest=38571) | |
| 242518 [object](https://www.wowhead.com/object=242518) | 38934 [Silas' Secret Stash](https://www.wowhead.com/quest=38934) | |
| 242519 [object](https://www.wowhead.com/object=242519) | 38934 [Silas' Secret Stash](https://www.wowhead.com/quest=38934) | |
| 242520 [object](https://www.wowhead.com/object=242520) | 38934 [Silas' Secret Stash](https://www.wowhead.com/quest=38934) | |
| 242521 [object](https://www.wowhead.com/object=242521) | 38934 [Silas' Secret Stash](https://www.wowhead.com/quest=38934) | |
| 242522 [object](https://www.wowhead.com/object=242522) | 38934 [Silas' Secret Stash](https://www.wowhead.com/quest=38934) | |
| 243352 [object](https://www.wowhead.com/object=243352) | 39296 [Crystal Fissure Treasure](https://www.wowhead.com/quest=39296) | |
| 243364 [object](https://www.wowhead.com/object=243364) | 39311 [Bitestone Enclave Treasure](https://www.wowhead.com/quest=39311) | |
| 243365 [object](https://www.wowhead.com/object=243365) | 39312 [Thunder Totem Treasure](https://www.wowhead.com/quest=39312) | |
| 243576 [object](https://www.wowhead.com/object=243576) | 39436 [Haglands Treasure](https://www.wowhead.com/quest=39436) | |
| 243711 [object](https://www.wowhead.com/object=243711) | 39493 [Pinerock Basin Treasure](https://www.wowhead.com/quest=39493) | |
| 243760 [object](https://www.wowhead.com/object=243760) | 39506 [Pinerock Basin Treasure](https://www.wowhead.com/quest=39506) | |
| 243772 [object](https://www.wowhead.com/object=243772) | 39508 [Pinerock Basin Treasure](https://www.wowhead.com/quest=39508) | |
| 244485 [object](https://www.wowhead.com/object=244485) | 39808 [Sepulcher of the Sky Treasure](https://www.wowhead.com/quest=39808) | |
| 244493 [object](https://www.wowhead.com/object=244493) | 39810 [Whitewater Wash Treasure](https://www.wowhead.com/quest=39810) | |
| 244495 [object](https://www.wowhead.com/object=244495) | 39811 [Whitewater Wash Treasure](https://www.wowhead.com/quest=39811) | |
| 244496 [object](https://www.wowhead.com/object=244496) | 39813 [Earthmother's Bounty Treasure](https://www.wowhead.com/quest=39813) | |
| 244497 [object](https://www.wowhead.com/object=244497) | 39814 [Lifespring Cavern Treasure](https://www.wowhead.com/quest=39814) | |
| 244498 [object](https://www.wowhead.com/object=244498) | 39815 [Sylvan Falls Treasure](https://www.wowhead.com/quest=39815) | |
| 244511 [object](https://www.wowhead.com/object=244511) | 39809 [Path of Huln Treasure](https://www.wowhead.com/quest=39809) | |
| 244512 [object](https://www.wowhead.com/object=244512) | 39819 [Bloodhunt Highland Treasure](https://www.wowhead.com/quest=39819) | |
| 244514 [object](https://www.wowhead.com/object=244514) | 39820 [Bloodhunt Highland Treasure](https://www.wowhead.com/quest=39820) | |
| 244515 [object](https://www.wowhead.com/object=244515) | 39821 [Bloodhunt Highland Treasure](https://www.wowhead.com/quest=39821) | |
| 244517 [object](https://www.wowhead.com/object=244517) | 39822 [Bloodhunt Highland Treasure](https://www.wowhead.com/quest=39822) | |
| 244518 [object](https://www.wowhead.com/object=244518) | 39823 [Bloodhunt Highland Treasure](https://www.wowhead.com/quest=39823) | |
| 244520 [object](https://www.wowhead.com/object=244520) | 39825 [Stonedark Grotto Treasure](https://www.wowhead.com/quest=39825) | |
| 244521 [object](https://www.wowhead.com/object=244521) | 39827 [Haglands Treasure](https://www.wowhead.com/quest=39827) | |
| 244522 [object](https://www.wowhead.com/object=244522) | 39826 [Witchwood Treasure](https://www.wowhead.com/quest=39826) | |
| 244672 [object](https://www.wowhead.com/object=244672) | 39964 [Pinerock Basin Treasure](https://www.wowhead.com/quest=39964) | |
| 244673 [object](https://www.wowhead.com/object=244673) | 39965 [Sylvan Falls Treasure](https://www.wowhead.com/quest=39965) | |
| 244674 [object](https://www.wowhead.com/object=244674) | 39966 [Riverbend Treasure](https://www.wowhead.com/quest=39966) | |
| 244675 [object](https://www.wowhead.com/object=244675) | 39967 [Thunder Totem Treasure](https://www.wowhead.com/quest=39967) | |
| 244676 [object](https://www.wowhead.com/object=244676) | 39968 [Thunder Totem Treasure](https://www.wowhead.com/quest=39968) | |
| 244715 [object](https://www.wowhead.com/object=244715) | 39995 [Rockaway Coast Treasure](https://www.wowhead.com/quest=39995) | |
| 244716 [object](https://www.wowhead.com/object=244716) | 39996 [Rockaway Coast Treasure](https://www.wowhead.com/quest=39996) | |
| 244726 [object](https://www.wowhead.com/object=244726) | 39999 [Rockaway Coast Treasure](https://www.wowhead.com/quest=39999) | |
| 244727 [object](https://www.wowhead.com/object=244727) | 39997 [Rockaway Coast Treasure](https://www.wowhead.com/quest=39997) | |
| 244743 [object](https://www.wowhead.com/object=244743) | 40006 [Sylvan Falls Treasure](https://www.wowhead.com/quest=40006) | |
| 244745 [object](https://www.wowhead.com/object=244745) | 40007 [Fields of An'she Treasure](https://www.wowhead.com/quest=40007) | |
| 244936 [object](https://www.wowhead.com/object=244936) | 40114 [Prephoof Compound Treasure](https://www.wowhead.com/quest=40114) | |
| 244937 [object](https://www.wowhead.com/object=244937) | 40115 [Prephoof Compound Treasure](https://www.wowhead.com/quest=40115) | |
| 244938 [object](https://www.wowhead.com/object=244938) | 40116 [Prephoof Compound Treasure](https://www.wowhead.com/quest=40116) | |
| 245047 [object](https://www.wowhead.com/object=245047) | 40162 [Snowblind Mesa Treasure](https://www.wowhead.com/quest=40162) | |
| 245048 [object](https://www.wowhead.com/object=245048) | 40163 [Snowblind Mesa Treasure](https://www.wowhead.com/quest=40163) | |
| 245191 [object](https://www.wowhead.com/object=245191) | 40268 [Neltharion's Vault Treasure](https://www.wowhead.com/quest=40268) | |
| 245194 [object](https://www.wowhead.com/object=245194) | 40269 [Torok's Bluff Treasure](https://www.wowhead.com/quest=40269) | |
| 245322 [object](https://www.wowhead.com/object=245322) | 40322 [Bloodhunt Highland Treasure](https://www.wowhead.com/quest=40322) | |
| 245323 [object](https://www.wowhead.com/object=245323) | 40323 [Cave of the Blood Trial Treasure](https://www.wowhead.com/quest=40323) | |
| 245332 [object](https://www.wowhead.com/object=245332) | 40333 [Spiritwind Summit Treasure](https://www.wowhead.com/quest=40333) | |
| 245487 [object](https://www.wowhead.com/object=245487) | 40749 [A Token of Remembrance](https://www.wowhead.com/quest=40749) | |
| 245491 [object](https://www.wowhead.com/object=245491) | 40463 [Fields of An'she Treasure](https://www.wowhead.com/quest=40463) | |
| 245493 [object](https://www.wowhead.com/object=245493) | 40458 [Pinerock Basin Treasure](https://www.wowhead.com/quest=40458) | |
| 245494 [object](https://www.wowhead.com/object=245494) | 40459 [Pinerock Basin Treasure](https://www.wowhead.com/quest=40459) | |
| 245495 [object](https://www.wowhead.com/object=245495) | 40460 [Pinerock Basin Treasure](https://www.wowhead.com/quest=40460) | |
| 245496 [object](https://www.wowhead.com/object=245496) | 40461 [Fields of An'she Treasure](https://www.wowhead.com/quest=40461) | |
| 245497 [object](https://www.wowhead.com/object=245497) | 40462 [Fields of An'she Treasure](https://www.wowhead.com/quest=40462) | |
| 245498 [object](https://www.wowhead.com/object=245498) | 40464 [Mucksnout Den Treasure](https://www.wowhead.com/quest=40464) | |
| 245499 [object](https://www.wowhead.com/object=245499) | 40465 [Rockcrawler Chasm Treasure](https://www.wowhead.com/quest=40465) | |
| 245500 [object](https://www.wowhead.com/object=245500) | 40466 [Howling Hills Treasure](https://www.wowhead.com/quest=40466) | |
| 245501 [object](https://www.wowhead.com/object=245501) | 40467 [Howling Hills Treasure](https://www.wowhead.com/quest=40467) | |
| 245503 [object](https://www.wowhead.com/object=245503) | 40457 [Riverbend Treasure](https://www.wowhead.com/quest=40457) | |
| 245505 [object](https://www.wowhead.com/object=245505) | 40468 [Bitestone Enclave Treasure](https://www.wowhead.com/quest=40468) | |
| 245539 [object](https://www.wowhead.com/object=245539) | 40485 [Skyhorn Treasure](https://www.wowhead.com/quest=40485) | |
| 245540 [object](https://www.wowhead.com/object=245540) | 40486 [Skyhorn Treasure](https://www.wowhead.com/quest=40486) | |
| 245544 [object](https://www.wowhead.com/object=245544) | 40490 [Thunder Totem Treasure](https://www.wowhead.com/quest=40490) | |
| 245546 [object](https://www.wowhead.com/object=245546) | 40492 [Thunder Totem Treasure](https://www.wowhead.com/quest=40492) | |
| 245578 [object](https://www.wowhead.com/object=245578) | 40504 [Skyhorn Treasure](https://www.wowhead.com/quest=40504) | |
| 245604 [object](https://www.wowhead.com/object=245604) | 40512 [Snowblind Mesa Treasure](https://www.wowhead.com/quest=40512) | |
| 245605 [object](https://www.wowhead.com/object=245605) | 40513 [Oro's Overlook Treasure](https://www.wowhead.com/quest=40513) | |
| 245779 [object](https://www.wowhead.com/object=245779) | 40597 [Thunder Totem Treasure](https://www.wowhead.com/quest=40597) | |
| 246389 [object](https://www.wowhead.com/object=246389) | 40985 [Rimescale Naga Incursion: Highmountain](https://www.wowhead.com/quest=40985) | |
| 246399 [object](https://www.wowhead.com/object=246399) | 40985 [Rimescale Naga Incursion: Highmountain](https://www.wowhead.com/quest=40985) | |
| 249435 [object](https://www.wowhead.com/object=249435) | 42022 [The Broken Academy](https://www.wowhead.com/quest=42022) | |
| 251490 [object](https://www.wowhead.com/object=251490) | 42868 [The Monkey King's Challenge](https://www.wowhead.com/quest=42868) | |
| 251504 [object](https://www.wowhead.com/object=251504) | 42821 [Raising an Army](https://www.wowhead.com/quest=42821) | |
| 266307 [object](https://www.wowhead.com/object=266307) | 45028 [The Fate of Kanrethad](https://www.wowhead.com/quest=45028) | |
| 267003 [object](https://www.wowhead.com/object=267003) | 45350 [Countering the Contagion](https://www.wowhead.com/quest=45350) | |
| 267041 [object](https://www.wowhead.com/object=267041) | 45628 [This Time, Leave a Trail](https://www.wowhead.com/quest=45628), 45629 [This Time, Leave a Trail](https://www.wowhead.com/quest=45629), 46308 [Leave a Trail](https://www.wowhead.com/quest=46308) | |
| 267175 [object](https://www.wowhead.com/object=267175) | 45628 [This Time, Leave a Trail](https://www.wowhead.com/quest=45628) | |
| 267180 [object](https://www.wowhead.com/object=267180) | 45629 [This Time, Leave a Trail](https://www.wowhead.com/quest=45629) | |
| 267476 [object](https://www.wowhead.com/object=267476) | 45816 [Choose Order Hall to Support](https://www.wowhead.com/quest=45816) | |
| 267953 [object](https://www.wowhead.com/object=267953) | 45542 [Behind Enemy Portals](https://www.wowhead.com/quest=45542) | |
| 268428 [object](https://www.wowhead.com/object=268428) | 46308 [Leave a Trail](https://www.wowhead.com/quest=46308) | |
| 268517 [object](https://www.wowhead.com/object=268517) | 45358 [Contagion Containment](https://www.wowhead.com/quest=45358) | |
| 268626 [object](https://www.wowhead.com/object=268626) | 45792 [Occultist Onslaught](https://www.wowhead.com/quest=45792) | |

## 7. Quest items that have no item data

146 item ids that quests need (as objective, starting item or reward) but that have no item data in the 7.3.5 client. **Item page: does the item exist? Name? 'Added in patch' / 'Removed'?** If Wowhead says it is unavailable or was removed before Legion, the quest is dead too.

| Item | Quest(s) | Answer |
|---|---|---|
| 906 [item](https://www.wowhead.com/item=906) | 34617 [QA Test Quest 3](https://www.wowhead.com/quest=34617) | |
| 11174 [item](https://www.wowhead.com/item=11174) | 5886 [?](https://www.wowhead.com/quest=5886) | |
| 12771 [item](https://www.wowhead.com/item=12771) | 28462 [Winterfall Firewater](https://www.wowhead.com/quest=28462) | |
| 13523 [item](https://www.wowhead.com/item=13523) | 27147 [Kirtonos the Herald](https://www.wowhead.com/quest=27147) | |
| 34117 [item](https://www.wowhead.com/item=34117) | 11466 [?](https://www.wowhead.com/quest=11466) | |
| 40595 [item](https://www.wowhead.com/item=40595) | 40726 [Test Reward Quest](https://www.wowhead.com/quest=40726) | |
| 72108 [item](https://www.wowhead.com/item=72108) | 29534 [Collect Things](https://www.wowhead.com/quest=29534) | |
| 73366 [item](https://www.wowhead.com/item=73366) | 29554 [Sunken Junk](https://www.wowhead.com/quest=29554) | |
| 76167 [item](https://www.wowhead.com/item=76167) | 29923 [The Dream Brew](https://www.wowhead.com/quest=29923) | |
| 76349 [item](https://www.wowhead.com/item=76349) | 29970 [Broken Earthen Figurine](https://www.wowhead.com/quest=29970) | |
| 78912 [item](https://www.wowhead.com/item=78912) | 30122 [Silver Filigree Flask](https://www.wowhead.com/quest=30122) | |
| 80129 [item](https://www.wowhead.com/item=80129) | 30520 [Tummy Trouble](https://www.wowhead.com/quest=30520) | |
| 81418 [item](https://www.wowhead.com/item=81418) | 30173 [War Pigs!](https://www.wowhead.com/quest=30173) | |
| 82464 [item](https://www.wowhead.com/item=82464) | 30965 [Herding Cats](https://www.wowhead.com/quest=30965) | |
| 82809 [item](https://www.wowhead.com/item=82809) | 31017 [The Humble Grummle](https://www.wowhead.com/quest=31017) | |
| 83775 [item](https://www.wowhead.com/item=83775) | 31098 [Founding of the Order of the Cloud Serpent](https://www.wowhead.com/quest=31098) | |
| 83776 [item](https://www.wowhead.com/item=83776) | 31099 [Klaxx Attack](https://www.wowhead.com/quest=31099) | |
| 87552 [item](https://www.wowhead.com/item=87552) | 31533 [The Perfect Feather](https://www.wowhead.com/quest=31533) | |
| 92016 [item](https://www.wowhead.com/item=92016) | 32125 [Don't Try So Hard - DEPRECATED](https://www.wowhead.com/quest=32125) | |
| 93660 [item](https://www.wowhead.com/item=93660) | 32475 [A Spark of Life](https://www.wowhead.com/quest=32475) | |
| 100899 [item](https://www.wowhead.com/item=100899) | 32804 [Articles of the Fallen](https://www.wowhead.com/quest=32804) | |
| 101776 [item](https://www.wowhead.com/item=101776) | 33026 [These Aren't Your Fatty Goatsteaks](https://www.wowhead.com/quest=33026) | |
| 102149 [item](https://www.wowhead.com/item=102149) | 33058 [Collect Karabor Axes](https://www.wowhead.com/quest=33058) | |
| 102225 [item](https://www.wowhead.com/item=102225) | 32974 [Rolo's Riddle](https://www.wowhead.com/quest=32974), 38552 [Lord Hal'shara's Tomb](https://www.wowhead.com/quest=38552) | |
| 102457 [item](https://www.wowhead.com/item=102457) | 33104 [A Pandaren Legend](https://www.wowhead.com/quest=33104) | |
| 103994 [item](https://www.wowhead.com/item=103994) | 35188 [Pesky Podlings](https://www.wowhead.com/quest=35188) | |
| 104350 [item](https://www.wowhead.com/item=104350) | 33076 [The Clarity Elixir](https://www.wowhead.com/quest=33076) | |
| 105710 [item](https://www.wowhead.com/item=105710) | 33416 [South Sprint 12](https://www.wowhead.com/quest=33416), 33431 [Elwynn South Distance Trial: 30](https://www.wowhead.com/quest=33431) | |
| 106950 [item](https://www.wowhead.com/item=106950) | 33422 [Elwynn Long Distance Practice](https://www.wowhead.com/quest=33422) | |
| 106952 [item](https://www.wowhead.com/item=106952) | 33492 [Northshire Sprint Practice](https://www.wowhead.com/quest=33492) | |
| 106981 [item](https://www.wowhead.com/item=106981) | 33398 [South Sprint Practice](https://www.wowhead.com/quest=33398), 33432 [Elwynn South Distance Practice](https://www.wowhead.com/quest=33432) | |
| 107076 [item](https://www.wowhead.com/item=107076) | 33080 [Going Undercover](https://www.wowhead.com/quest=33080) | |
| 107077 [item](https://www.wowhead.com/item=107077) | 33434 [Westfall Race 30](https://www.wowhead.com/quest=33434), 33455 [Westfall Race Practice UNUSED](https://www.wowhead.com/quest=33455) | |
| 107274 [item](https://www.wowhead.com/item=107274) | 33074 [The Memory of Fire](https://www.wowhead.com/quest=33074) | |
| 107285 [item](https://www.wowhead.com/item=107285) | 33522 [Felblood](https://www.wowhead.com/quest=33522) | |
| 107336 [item](https://www.wowhead.com/item=107336) | 33545 [Arkonite Crystals](https://www.wowhead.com/quest=33545) | |
| 107364 [item](https://www.wowhead.com/item=107364) | 33557 [Muddy Waters](https://www.wowhead.com/quest=33557) | |
| 107609 [item](https://www.wowhead.com/item=107609) | 33633 [Rooter the Ravenous](https://www.wowhead.com/quest=33633) | |
| 107657 [item](https://www.wowhead.com/item=107657) | 33658 [The Iron Missive](https://www.wowhead.com/quest=33658) | |
| 107803 [item](https://www.wowhead.com/item=107803) | 33071 [The Call of War](https://www.wowhead.com/quest=33071) | |
| 107957 [item](https://www.wowhead.com/item=107957) | 33078 [The Dark that Blinds Us](https://www.wowhead.com/quest=33078) | |
| 107958 [item](https://www.wowhead.com/item=107958) | 33078 [The Dark that Blinds Us](https://www.wowhead.com/quest=33078) | |
| 107959 [item](https://www.wowhead.com/item=107959) | 33078 [The Dark that Blinds Us](https://www.wowhead.com/quest=33078) | |
| 107960 [item](https://www.wowhead.com/item=107960) | 33078 [The Dark that Blinds Us](https://www.wowhead.com/quest=33078) | |
| 108670 [item](https://www.wowhead.com/item=108670) | 33084 [The Big Haul](https://www.wowhead.com/quest=33084), 33904 [Balance of Power](https://www.wowhead.com/quest=33904) | |
| 108671 [item](https://www.wowhead.com/item=108671) | 33904 [Balance of Power](https://www.wowhead.com/quest=33904) | |
| 108676 [item](https://www.wowhead.com/item=108676) | 33904 [Balance of Power](https://www.wowhead.com/quest=33904) | |
| 109066 [item](https://www.wowhead.com/item=109066) | 34071 [Ending the Gloom](https://www.wowhead.com/quest=34071) | |
| 109566 [item](https://www.wowhead.com/item=109566) | 33957 [A Gift for Raa'la](https://www.wowhead.com/quest=33957) | |
| 110230 [item](https://www.wowhead.com/item=110230) | 34336 [Ambushing the Enemy](https://www.wowhead.com/quest=34336) | |
| 110231 [item](https://www.wowhead.com/item=110231) | 34336 [Ambushing the Enemy](https://www.wowhead.com/quest=34336) | |
| 110723 [item](https://www.wowhead.com/item=110723) | 33077 [A Grandmother's Remedy](https://www.wowhead.com/quest=33077) | |
| 110742 [item](https://www.wowhead.com/item=110742) | 34428 [To Even the Odds](https://www.wowhead.com/quest=34428), 34848 [To Even the Odds](https://www.wowhead.com/quest=34848) | |
| 111024 [item](https://www.wowhead.com/item=111024) | 33076 [The Clarity Elixir](https://www.wowhead.com/quest=33076), 33085 [Fallen From the Stars](https://www.wowhead.com/quest=33085), 34757 [[PH] Elixir](https://www.wowhead.com/quest=34757) | |
| 111591 [item](https://www.wowhead.com/item=111591) | 33059 [The Fate of Karabor](https://www.wowhead.com/quest=33059) | |
| 111850 [item](https://www.wowhead.com/item=111850) | 35636 [All Due Respect](https://www.wowhead.com/quest=35636) | |
| 111934 [item](https://www.wowhead.com/item=111934) | 34886 [Baby Bird](https://www.wowhead.com/quest=34886) | |
| 112266 [item](https://www.wowhead.com/item=112266) | 34960 [The Land Provides](https://www.wowhead.com/quest=34960) | |
| 112372 [item](https://www.wowhead.com/item=112372) | 34043 [Darkest Night](https://www.wowhead.com/quest=34043) | |
| 112385 [item](https://www.wowhead.com/item=112385) | 33795 [Across the Stars](https://www.wowhead.com/quest=33795) | |
| 112386 [item](https://www.wowhead.com/item=112386) | 35032 [Into Anguish](https://www.wowhead.com/quest=35032) | |
| 112972 [item](https://www.wowhead.com/item=112972) | 35193 [Weapons Of Our Enemies](https://www.wowhead.com/quest=35193) | |
| 113010 [item](https://www.wowhead.com/item=113010) | 35245 [A Sentimental Relic](https://www.wowhead.com/quest=35245) | |
| 113141 [item](https://www.wowhead.com/item=113141) | 34433 [Nullin' Void](https://www.wowhead.com/quest=34433), 34738 [Nullin' Void](https://www.wowhead.com/quest=34738) | |
| 113191 [item](https://www.wowhead.com/item=113191) | 34422 [Blaze of Glory](https://www.wowhead.com/quest=34422) | |
| 113282 [item](https://www.wowhead.com/item=113282) | 35668 [Syth's Secret](https://www.wowhead.com/quest=35668) | |
| 113294 [item](https://www.wowhead.com/item=113294) | 35683 [Reclaiming the City](https://www.wowhead.com/quest=35683), 35684 [Reclaiming the City](https://www.wowhead.com/quest=35684) | |
| 120187 [item](https://www.wowhead.com/item=120187) | 37532 [[UNUSED]Rolling With the Tidestone](https://www.wowhead.com/quest=37532) | |
| 120979 [item](https://www.wowhead.com/item=120979) | 37798 [Gutrek's Cleaver: The Second Piece](https://www.wowhead.com/quest=37798) | |
| 120997 [item](https://www.wowhead.com/item=120997) | 37797 [Gutrek's Cleaver: The First Piece](https://www.wowhead.com/quest=37797) | |
| 120998 [item](https://www.wowhead.com/item=120998) | 37799 [Gutrek's Cleaver: The Final Piece](https://www.wowhead.com/quest=37799) | |
| 121814 [item](https://www.wowhead.com/item=121814) | 37811 [Gutrek's Cleaver: The Spirit Forge](https://www.wowhead.com/quest=37811), 37992 [Gutrek's Cleaver: The Spirit Forge](https://www.wowhead.com/quest=37992) | |
| 121819 [item](https://www.wowhead.com/item=121819) | 37848 [Treasure Contract: Amulet of Rukhmar](https://www.wowhead.com/quest=37848) | |
| 121822 [item](https://www.wowhead.com/item=121822) | 37788 [Treasure Contract: Gutrek's Cleaver](https://www.wowhead.com/quest=37788) | |
| 121823 [item](https://www.wowhead.com/item=121823) | 37852 [Amulet of Rukhmar: The Apexis Device](https://www.wowhead.com/quest=37852), 37993 [Amulet of Rukhmar: The Apexis Device](https://www.wowhead.com/quest=37993) | |
| 121830 [item](https://www.wowhead.com/item=121830) | 37882 [Dark Grimoire: The First Ingredient](https://www.wowhead.com/quest=37882) | |
| 121831 [item](https://www.wowhead.com/item=121831) | 37883 [Dark Grimoire: The Second Ingredient](https://www.wowhead.com/quest=37883) | |
| 121832 [item](https://www.wowhead.com/item=121832) | 37884 [Dark Grimoire: The Final Ingredient](https://www.wowhead.com/quest=37884) | |
| 121834 [item](https://www.wowhead.com/item=121834) | 37885 [Dark Grimoire: Breaching the Barrier](https://www.wowhead.com/quest=37885), 37994 [Dark Grimoire: Breaching the Barrier](https://www.wowhead.com/quest=37994) | |
| 122096 [item](https://www.wowhead.com/item=122096) | 37916 [Gronnsbane: The Broken Spear](https://www.wowhead.com/quest=37916) | |
| 122098 [item](https://www.wowhead.com/item=122098) | 37916 [Gronnsbane: The Broken Spear](https://www.wowhead.com/quest=37916) | |
| 122099 [item](https://www.wowhead.com/item=122099) | 37916 [Gronnsbane: The Broken Spear](https://www.wowhead.com/quest=37916) | |
| 122102 [item](https://www.wowhead.com/item=122102) | 37916 [Gronnsbane: The Broken Spear](https://www.wowhead.com/quest=37916) | |
| 122103 [item](https://www.wowhead.com/item=122103) | 37919 [Gronnsbane: The Blessing of Beasts](https://www.wowhead.com/quest=37919), 37995 [Gronnsbane: The Blessing of Beasts](https://www.wowhead.com/quest=37995) | |
| 122144 [item](https://www.wowhead.com/item=122144) | 37943 [The Silent Skull: The Second Reagent](https://www.wowhead.com/quest=37943) | |
| 122145 [item](https://www.wowhead.com/item=122145) | 37942 [The Silent Skull: The First Reagent](https://www.wowhead.com/quest=37942) | |
| 122146 [item](https://www.wowhead.com/item=122146) | 37944 [The Silent Skull: The Third Reagent](https://www.wowhead.com/quest=37944) | |
| 122150 [item](https://www.wowhead.com/item=122150) | 37945 [The Silent Skull: Taking from the Taker](https://www.wowhead.com/quest=37945), 37996 [The Silent Skull: Taking from the Taker](https://www.wowhead.com/quest=37996) | |
| 122160 [item](https://www.wowhead.com/item=122160) | 37976 [Dream of Argus: The First Fragment](https://www.wowhead.com/quest=37976) | |
| 122161 [item](https://www.wowhead.com/item=122161) | 37977 [Dream of Argus: The Second Fragment](https://www.wowhead.com/quest=37977) | |
| 122162 [item](https://www.wowhead.com/item=122162) | 37978 [Dream of Argus: The Final Fragment](https://www.wowhead.com/quest=37978) | |
| 122189 [item](https://www.wowhead.com/item=122189) | 37979 [Dream of Argus: The Crystal Reborn](https://www.wowhead.com/quest=37979), 37997 [Dream of Argus: The Crystal Reborn](https://www.wowhead.com/quest=37997) | |
| 122702 [item](https://www.wowhead.com/item=122702) | 38358 [Pump it Up](https://www.wowhead.com/quest=38358) | |
| 124641 [item](https://www.wowhead.com/item=124641) | 38890 [Not Dead Yet!](https://www.wowhead.com/quest=38890) | |
| 124644 [item](https://www.wowhead.com/item=124644) | 38892 [Scouting Report](https://www.wowhead.com/quest=38892) | |
| 127684 [item](https://www.wowhead.com/item=127684) | 39131 [Possessions of Power](https://www.wowhead.com/quest=39131) | |
| 127860 [item](https://www.wowhead.com/item=127860) | 38711 [The Warden's Signet](https://www.wowhead.com/quest=38711) | |
| 127863 [item](https://www.wowhead.com/item=127863) | 38717 [Black Rook Prison](https://www.wowhead.com/quest=38717) | |
| 128340 [item](https://www.wowhead.com/item=128340) | 38146 [The Chieftain's Beads](https://www.wowhead.com/quest=38146) | |
| 130263 [item](https://www.wowhead.com/item=130263) | 40195 [A Daring Rescue](https://www.wowhead.com/quest=40195) | |
| 131739 [item](https://www.wowhead.com/item=131739) | 40663 [Fiery Chosen](https://www.wowhead.com/quest=40663) | |
| 131741 [item](https://www.wowhead.com/item=131741) | 40662 [Shattered Chosen](https://www.wowhead.com/quest=40662) | |
| 131742 [item](https://www.wowhead.com/item=131742) | 40664 [Corrupted Chosen](https://www.wowhead.com/quest=40664) | |
| 132251 [item](https://www.wowhead.com/item=132251) | 40517 [The Fallen Lion](https://www.wowhead.com/quest=40517) | |
| 132371 [item](https://www.wowhead.com/item=132371) | 40332 [Beach Bonfire](https://www.wowhead.com/quest=40332) | |
| 132559 [item](https://www.wowhead.com/item=132559) | 40659 [Seeing Stars](https://www.wowhead.com/quest=40659) | |
| 132747 [item](https://www.wowhead.com/item=132747) | 40674 [Jars for Jandvik](https://www.wowhead.com/quest=40674) | |
| 132760 [item](https://www.wowhead.com/item=132760) | 40541 [The Charge Within](https://www.wowhead.com/quest=40541) | |
| 133675 [item](https://www.wowhead.com/item=133675) | 41030 [Sigil Reclamation](https://www.wowhead.com/quest=41030) | |
| 133882 [item](https://www.wowhead.com/item=133882) | 40965 [Lay Waste, Lay Mines](https://www.wowhead.com/quest=40965) | |
| 133898 [item](https://www.wowhead.com/item=133898) | 40967 [Precious Little Left](https://www.wowhead.com/quest=40967) | |
| 133899 [item](https://www.wowhead.com/item=133899) | 40967 [Precious Little Left](https://www.wowhead.com/quest=40967) | |
| 133900 [item](https://www.wowhead.com/item=133900) | 40967 [Precious Little Left](https://www.wowhead.com/quest=40967) | |
| 133924 [item](https://www.wowhead.com/item=133924) | 40970 [The Orchestrator of Our Demise](https://www.wowhead.com/quest=40970) | |
| 133956 [item](https://www.wowhead.com/item=133956) | 40968 [Recovering Stolen Power](https://www.wowhead.com/quest=40968), 41109 [Waiting for Revenge](https://www.wowhead.com/quest=41109), 41110 [Waiting for Revenge](https://www.wowhead.com/quest=41110) | |
| 133994 [item](https://www.wowhead.com/item=133994) | 40973 [Creating Time](https://www.wowhead.com/quest=40973) | |
| 133995 [item](https://www.wowhead.com/item=133995) | 41039 [Stolen Knowledge](https://www.wowhead.com/quest=41039) | |
| 133999 [item](https://www.wowhead.com/item=133999) | 40971 [Overwhelming Distraction](https://www.wowhead.com/quest=40971) | |
| 134005 [item](https://www.wowhead.com/item=134005) | 41059 [Halls of Valor: Odyn's Cauldron](https://www.wowhead.com/quest=41059) | |
| 135534 [item](https://www.wowhead.com/item=135534) | 41467 [The Only Choice We Can Make](https://www.wowhead.com/quest=41467) | |
| 136605 [item](https://www.wowhead.com/item=136605) | 41485 [Moonwhisper Rescue](https://www.wowhead.com/quest=41485) | |
| 136680 [item](https://www.wowhead.com/item=136680) | 41494 [Eminent Grow-main](https://www.wowhead.com/quest=41494) | |
| 137178 [item](https://www.wowhead.com/item=137178) | 42364 [Tracker Test Quest - DAW](https://www.wowhead.com/quest=42364) | |
| 137182 [item](https://www.wowhead.com/item=137182) | 42194 [Stolen Honor](https://www.wowhead.com/quest=42194) | |
| 137183 [item](https://www.wowhead.com/item=137183) | 42194 [Stolen Honor](https://www.wowhead.com/quest=42194) | |
| 137184 [item](https://www.wowhead.com/item=137184) | 42194 [Stolen Honor](https://www.wowhead.com/quest=42194) | |
| 137295 [item](https://www.wowhead.com/item=137295) | 40730 [Redistribution](https://www.wowhead.com/quest=40730), 40763 [Casual Redistribution](https://www.wowhead.com/quest=40763), 42725 [Sharing the Wealth](https://www.wowhead.com/quest=42725) | |
| 137343 [item](https://www.wowhead.com/item=137343) | 41031 [For the People](https://www.wowhead.com/quest=41031) | |
| 137345 [item](https://www.wowhead.com/item=137345) | 41031 [For the People](https://www.wowhead.com/quest=41031) | |
| 137383 [item](https://www.wowhead.com/item=137383) | 42396 [Do The Thing!](https://www.wowhead.com/quest=42396) | |
| 138204 [item](https://www.wowhead.com/item=138204) | 42650 [Break the Bonds](https://www.wowhead.com/quest=42650) | |
| 138205 [item](https://www.wowhead.com/item=138205) | 42204 [Jorhuttam](https://www.wowhead.com/quest=42204) | |
| 138308 [item](https://www.wowhead.com/item=138308) | 41148 [Dispensing Compassion](https://www.wowhead.com/quest=41148) | |
| 138391 [item](https://www.wowhead.com/item=138391) | 42488 [Thalyssra's Abode](https://www.wowhead.com/quest=42488) | |
| 138441 [item](https://www.wowhead.com/item=138441) | 42786 [Grotesque Remains](https://www.wowhead.com/quest=42786) | |
| 139033 [item](https://www.wowhead.com/item=139033) | 41911 [Amaranthine Hops](https://www.wowhead.com/quest=41911), 43151 [Making A Trade](https://www.wowhead.com/quest=43151) | |
| 139380 [item](https://www.wowhead.com/item=139380) | 43365 [The Cycle Continues](https://www.wowhead.com/quest=43365) | |
| 139501 [item](https://www.wowhead.com/item=139501) | 42204 [Jorhuttam](https://www.wowhead.com/quest=42204) | |
| 139619 [item](https://www.wowhead.com/item=139619) | 43604 [Maw of Souls: Ymiron's Broken Blade](https://www.wowhead.com/quest=43604) | |
| 140395 [item](https://www.wowhead.com/item=140395) | 44041 [The Bloody Truth](https://www.wowhead.com/quest=44041) | |
| 141253 [item](https://www.wowhead.com/item=141253) | 44067 [Consolidating Power](https://www.wowhead.com/quest=44067) | |
| 141355 [item](https://www.wowhead.com/item=141355) | 44487 [Waterlogged Tome](https://www.wowhead.com/quest=44487) | |
| 141360 [item](https://www.wowhead.com/item=141360) | 44486 [Fel-Ravaged Tome](https://www.wowhead.com/quest=44486) | |
| 141361 [item](https://www.wowhead.com/item=141361) | 44488 [Cursed Tome](https://www.wowhead.com/quest=44488) | |
| 141411 [item](https://www.wowhead.com/item=141411) | 44421 [Anomalous Anomalies](https://www.wowhead.com/quest=44421) | |
| 142065 [item](https://www.wowhead.com/item=142065) | 44723 [More Like Me](https://www.wowhead.com/quest=44723) | |

## 8. Creatures left out of the Broken Isles

### Hand-placed in one reference core only (19 open)

Includes world bosses. **Was this NPC in the open world in Legion? Where (zone, coordinates from the map)?**

| NPC | Spawns in reference | Zone id | Answer |
|---|---|---|---|
| 102700 [Meryl Felstorm](https://www.wowhead.com/npc=102700) | 1 | 7502 | |
| 93337 [Archmage Khadgar](https://www.wowhead.com/npc=93337) | 1 | 7334 | |
| 109930 [Writhing Harbinger](https://www.wowhead.com/npc=109930) | 1 | 7558 | |
| 109931 [Soul Haunt](https://www.wowhead.com/npc=109931) | 2 | 7558 | |
| 90369 [Lord Maxwell Tyrosus](https://www.wowhead.com/npc=90369) | 1 | 7502 | |
| 99254 [Altruis the Sufferer](https://www.wowhead.com/npc=99254) | 1 | 7502 | |
| 97261 [Alard Schmied](https://www.wowhead.com/npc=97261) | 1 | 7502 | |
| 96763 [Saris Swifthammer](https://www.wowhead.com/npc=96763) | 1 | 7558 | |
| 92438 [Glaciela Rimebang](https://www.wowhead.com/npc=92438) | 1 | 7502 | |
| 111420 [Fluga the Scalekeeper](https://www.wowhead.com/npc=111420) | 1 | 7541 | |
| 31238 [Hira Snowdawn](https://www.wowhead.com/npc=31238) | 1 | 8445 | |
| 87501 [Paulie](https://www.wowhead.com/npc=87501) | 1 | 7502 | |
| 101441 [Duke Lankral](https://www.wowhead.com/npc=101441) | 1 | 7543 | |
| 100519 [Makka](https://www.wowhead.com/npc=100519) | 1 | 8445 | |
| 102478 [Emmarel Shadewarden](https://www.wowhead.com/npc=102478) | 1 | 7503 | |
| 107587 ["The Hammer of Khaz'goroth" Teleport Used Quest Kill Credit](https://www.wowhead.com/npc=107587) | 1 | 8445 | |
| 112953 [Light's Heart](https://www.wowhead.com/npc=112953) | 2 | 8445 | |
| 110773 [Archmage Kalec](https://www.wowhead.com/npc=110773) | 1 | 7334 | |
| 100395 [Genn Greymane](https://www.wowhead.com/npc=100395) | 1 | 7543 | |

### No evidence where they stand (3 open)

**Where is this NPC in Legion, if anywhere?**

| NPC | Spawns in reference | Zone id | Answer |
|---|---|---|---|
| 86183 [Beast](https://www.wowhead.com/npc=86183) | 1 | 7502 | |
| 106125 [Slime](https://www.wowhead.com/npc=106125) | 4 | 7502 | |
| 86062 [Command Table](https://www.wowhead.com/npc=86062) | 1 | 7502 | |

### Web says it stands somewhere else (3 open)

**Confirm: is it on the Broken Isles at all?**

| NPC | Spawns in reference | Zone id | Answer |
|---|---|---|---|
| 46647 [Training Dummy](https://www.wowhead.com/npc=46647) | 1 | 7502 | |
| 99501 [Legion Portal](https://www.wowhead.com/npc=99501) | 1 | 7502 | |
| 38382 [Lieutenant Worley](https://www.wowhead.com/npc=38382) | 1 | 7558 | |

### Argus: creature types that only exist as hand-placed rows

Left out on Argus: Frenzied Plaguewing (30 spawns), Erratic Power Conduit (14), Wild Cragscaler (9), Void Manifestation (7), the Talgathi mobs, the rares Varga, Sabuul and Wrangler Kravos, and story placements of Archimonde, Talgath and Alleria. **Search each name: does it stand in Krokuun / Mac'Aree / Antoran Wastes, and where?**

### Missing creature data

| NPC | Question | Answer |
|---|---|---|
| 132599 [npc](https://www.wowhead.com/npc=132599) | Name? Added in patch? Where? | |
| 132600 [npc](https://www.wowhead.com/npc=132600) | Name? Added in patch? Where? | |
| 132601 [npc](https://www.wowhead.com/npc=132601) | Name? Added in patch? Where? | |
| 132602 [npc](https://www.wowhead.com/npc=132602) | Name? Added in patch? Where? | |
| 132603 [npc](https://www.wowhead.com/npc=132603) | Name? Added in patch? Where? | |
| 132604 [npc](https://www.wowhead.com/npc=132604) | Name? Added in patch? Where? | |
| 132605 [npc](https://www.wowhead.com/npc=132605) | Name? Added in patch? Where? | |
| 132606 [npc](https://www.wowhead.com/npc=132606) | Name? Added in patch? Where? | |
| 132607 [npc](https://www.wowhead.com/npc=132607) | Name? Added in patch? Where? | |
| 132888 [npc](https://www.wowhead.com/npc=132888) | Name? Added in patch? Where? | |
| 130741 [npc](https://www.wowhead.com/npc=130741) | Name? Added in patch? Where? | |

### Answered in round 4

- 111420 Fluga the Scalekeeper: SPAWNED. Flight master of Hafr Fjall, Stormheim; the reference position is 7.9 yd from the client's taxi node.
- 31238 Hira Snowdawn: CLOSED, not Legion (Wrath Dalaran flying trainer).
- 92438 Glaciela Rimebang: already spawned from a sniffed row (Dalaran, Tanks for Everything).
- 102700 Meryl Felstorm: Hall of the Guardian / Azsuna in the mage campaign, and a phase at Krasus' Landing (68.8, 43.6) during "Assault on Broken Shore". Phased story placement: open until that quest phasing exists.
- 100519 Makka: Saurfang's wyvern at Krasus' Landing, flies Horde players in "Return to the Broken Shore". Phased: open. (98170 is another copy.)
- 101441 Duke Lankral: in Dalaran in Legion, not on the Broken Shore. Already spawned.
- 97261 Alard Schmied: Dalaran, Tanks for Everything (a second copy of the blacksmithing trainer 92183). Not spawned, to avoid two Alards on one spot: which copy stands there when?
- 96763 Saris Swifthammer: Black Rook Hold area, Val'sharah; the friendly ghost of the blacksmith quests (96726 is the hostile copy). Not spawned: no coordinates.

### Answered - kept for the world quest work (not spawned)

- World bosses: Calamir 109331 Azsuna, western Isle of the Watchers (moved there in 7.2.0); Humongris 108879 Val'sharah, Gloaming Reef; Na'zak 110321 Suramar, Falanaar Tunnels (35.2, 66.3); Ana-Mouz 109943 Suramar, Felsoul Hold; Drugon 110378 and Flotsam 99929 Highmountain; Shar'thos 108678 Val'sharah; Levantus 108829 Azsuna.
- Rares with coordinates: Mawat'aki 104517 (58.8, 72.8) Highmountain; Old Nefu 106191 (53.2, 69.4) Highmountain (Evacuate Snowmane event, not a world quest); Witchdoctor Grgl-Brgl 109648 (23.9, 68.3) Val'sharah; Harbinger of Screams 110361 (70.3, 52.6) Val'sharah; Deepclaw 109702 (55, 63) Azsuna; Sea King Tidross 111434 (44.6, 86.0) Azsuna; Chief Treasurer Jabrill 109677 (58.8, 76.6) Azsuna; Alluvanon 107960 (33.4, 4.8) Azsuna (shaman mini-game, no world quest).
- Rares by sub-area only: Kathaw the Savage 109125 Smolderhide Thicket; Shalas'aman 104523 Tangled Cleft; Malisandra 109281 Wretched Hollow; Lytheron 109692 Gloomscale Coast; Aodh Witherpetal 110346 Garden of the Moon; Ealdis 110367 Oakheart; Rabxach 110342 Andu'talah (all Val'sharah); Arcanor Prime 109641 Ley-Ruins of Zarkhenar; Bestrix 111454, Cinderwing 111674, Jade Darkhaven 103975, Lysanis Shadesoul 111939, Torrentius 102064 Isle of the Watchers; Immolian 109630 Altar of End Times; Marblub 109653 Grey Shoals; Stormfeather 109594 Forever Rise; Valakar 109575 Farondale (all Azsuna).
- Not world-quest rares: Kagraxxis the Corruptor 95320 (quest "The Corruptor", Moonclaw Cavern); Arcanist Shal'iman 107657 (WANTED quest, Nor'Danil Wellspring).

## 9. Gossip (what an NPC says when you talk to it)

Wowhead does not show gossip texts or menus, so this cannot be looked up there. If you still have access to a retail-era video, addon dump or a private-server database from 2018 for these, it would help. Otherwise skip this section.

- **link not confirmed (TC master has no row, wiki page does not quote the text)** (81): 88125 Vindicator Yrel, 88229 Jacob Anders, 88867 Prince Farondis, 88972 Exarch Maladaar, 90383 Runas the Shamed, 90553 Durotan, 90584 Goi'orsh, 90623 Stellagosa, 90644 Lagar the Wise, 91935 Exarch Maladaar, 91945 Rangari Laara, 94605 Apexis Gemcutter, 95676 Odyn, 98000 Scouting Map, 98219 Sergeant Wilson, 98548 Chief Telemancer Oculeth, 99093 Thaedris Feathersong, 99563 Fjolrik, 99564 Stokalfr, 99575 Thaedris Feathersong, 101054 Soul of Ravencrest, 101768 Lothrius Mooncaller, 102388 Toryl, 102426 Beakbuck, 102600 Arcanist Valtrois, 103852 Brambley Morrison, 104998 Silgryn, 105342 Ly'leth Lunastre, 105351 Masqued Reveler, 105835 Lunastre Attendant, 106495 Vanthir, 107348 Sylessa, 107349 Lorin, 107350 Cyrille, 107995 Stellagosa, 108344 Donatien, 108345 Clotaire, 108346 Lunette, 108347 Ambrena, 108872 Margaux ...
- **refs disagree on the menu, none or both confirmed** (19): 90369 Lord Maxwell Tyrosus, 91535 Quartermaster Ricard, 91743 Circle of Binding, 92242 Barm Stonebreaker, 92489 Mei Francis, 93428 Ashildir, 93624 Dread-Rider Cullen, 96469 Odyn, 96527 Thrall, 96763 Saris Swifthammer, 97261 Alard Schmied, 97664 Ashildir, 98190 Vethir, 100438 Iron-Body Ponshu, 101097 Calydus, 106482 Malfurion Stormrage, 106904 Valdemar Stormseeker, 108868 Talua, 109133 Batmaster Claud
- **link not confirmed (TC master has another menu, wiki page does not quote the text)** (1): 98148 Nassar
- **menu has no usable text** (24): 96679 Aerylia, 101195 Rensar Greathoof, 101513 Lord Jorach Ravenholdt, 106088 Cenarius, 110791 First Arcanist Thalyssra, 114665 Sergeant Wilson, 123252 Vormu, 125285 Baine Bloodhoof, 126062 Lady Liadrin, 126065 Lady Sylvanas Windrunner, 126066 Eitrigg, 132027 Arcanist Valtrois, 133104 Grove Cultivator Kados, 133114 Uros Hardhoof, 133127 Thaluriel, 133239 Leyweaver Aurielle, 133261 Feng Su, 133326 Artificer Farud, 133363 Aevedos, 133396 Jandros Terres, 133407 Ambassador Blackguard, 133411 Dalia Skyblossom, 133523 Ji Firepaw, 133695 Maribeth

Also unsourced from earlier today: gossip menus 6268 (Vanndar Stormpike), 9856 (Old Orok), 10844 (Chawg), 10852 (Andorel Sunsworn), 15131 (Huntsman Markhor); and the Undercity guard menus 10767-10769, whose option labels are shifted in every database.

## 10. Battlegrounds and instances

| Thing | State | Still needed |
|---|---|---|
| Trial of Valor entrance | Owner: Stormheim, Gates of Valor (SE of Valdisdall), on the right as you enter; it replaces the Skyhold portal there | coordinates and the portal object's id |
| Antorus exit | Entrance is Antoran Wastes (50, 70). No source documents where you land when walking out | exit point |
| Mythic dungeons | CLOSED: level 110 confirmed (Blizzard's 2016 Mythic preview) | - |
| Doan's Strongbox 103821 | CLOSED: it held The Scarlet Key (item 7146), which 7.3.5 does not have. Dead content, stays without loot | - |
| Valiance Keep inn | Owner: yes, a rest area ("The Valiant Rest", innkeeper James Deacon) | the client area trigger id of the inn (the old id 4961 is gone in 7.3.5) |
| Court of Stars 280936 / 280941 | CLOSED: not Legion, the 46 spawns were removed | - |
| Candy Bucket 243912 | not checked | which inn / zone |

29 boss encounters still have no 'kill credit' creature, because the fight ends on an event rather than a single kill
(for example Opera Hall, Kil'jaeden, Il'gynoth). That needs the boss scripts, not a website.

## 11. Things no website has (for your information, nothing to look up)

- Which ore / herb nodes share a spawn point (pools). Every node is up at once until someone builds pools by hand.
- Quest phasing: which stage of a quest shows which copy of an NPC. Until scripted, all copies stand there at once.
- On-kill reputation for Legion creatures.
- The loot of the 475 'create item' token spells (the references only have a placeholder).
- Vendor restock times, exact creature stats on each difficulty.
- 1,798 empty spawn pools from the base database (old-world ore pools that never had members).
- 143 old quest items that exist only as an icon entry in 7.3.5 (section 7 lists them): if Wowhead has nothing, those quests are dead content.

