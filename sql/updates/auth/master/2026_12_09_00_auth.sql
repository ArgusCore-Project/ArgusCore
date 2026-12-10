-- Login lookups scanned whole tables, so every login got slower the more accounts the server had.
-- battlenet_accounts: the password check looks the account up by email, every later login step (realm list, game
-- account list, joining a realm) by LoginTicket; neither column had an index.
-- battle_pet_slots: the slot id came first in its primary key, so "DELETE FROM battle_pet_slots WHERE battlenetAccountId = ?",
-- run on every login and every save, scanned the table and locked every row it read.
-- battle_pets: no index on the account (loaded at login) or the owner (deleted with a character).
ALTER TABLE `battlenet_accounts` ADD KEY `idx_email` (`email`), ADD KEY `idx_login_ticket` (`LoginTicket`);
ALTER TABLE `battle_pet_slots` DROP PRIMARY KEY, ADD PRIMARY KEY (`battlenetAccountId`,`id`);
ALTER TABLE `battle_pets` ADD KEY `idx_battlenetAccountId` (`battlenetAccountId`), ADD KEY `idx_owner` (`owner`,`ownerRealmId`);
