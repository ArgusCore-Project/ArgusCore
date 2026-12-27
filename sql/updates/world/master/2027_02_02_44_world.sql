-- To Be Prepared: one of the three Light-Infused Crystals on the draenei table did nothing for the player. It cast Holy Enchantment
-- (215598, on its caster) on itself; the other two, the kegs and the food have the player cast theirs. Retail still has it that way
-- (a retail sniff, 12.1.7.71586), an oversight in its data.
UPDATE `gameobject_template` SET `Data23` = 1 WHERE `entry` = 251235;
