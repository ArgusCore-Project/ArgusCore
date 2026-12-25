-- Battle Worg (71056) pointed at Vehicle 2855, which the 7.3.5 client does not have; a creature with a vehicle id the client
-- lacks freezes the client that sees it. It is a plain creature now.
UPDATE `creature_template` SET `VehicleId`=0 WHERE `entry`=71056 AND `VehicleId`=2855;
