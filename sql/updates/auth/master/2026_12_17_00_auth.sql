-- Two-factor login with a code sent by e-mail, next to the authenticator app (account.totp_secret).
-- battlenet_accounts.two_factor_email: 1 = after the right password the login asks for a code sent to the account's e-mail.
-- An authenticator app (totp_secret on a game account) takes precedence. Set by the website.
-- battlenet_account_login_codes: the current e-mail code of an account. bnetserver (and the Nexus launcher server) write it
-- with sent = 0; the website sends it and sets sent = 1. One row per account, deleted when used, after 5 wrong codes, or
-- by whoever cleans up expired rows. The code lives 10 minutes; a new login within a minute of the last mail reuses it
-- instead of sending another.
ALTER TABLE `battlenet_accounts`
  ADD COLUMN `two_factor_email` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '1 = login asks for a code sent by e-mail' AFTER `LoginTicketExpiry`;

DROP TABLE IF EXISTS `battlenet_account_login_codes`;
CREATE TABLE `battlenet_account_login_codes` (
  `id` int unsigned NOT NULL COMMENT 'battlenet_accounts.id',
  `code` char(6) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created` int unsigned NOT NULL,
  `expiry` int unsigned NOT NULL,
  `attempts` tinyint unsigned NOT NULL DEFAULT '0' COMMENT 'wrong codes entered for this code',
  `sent` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '0 waiting for the mailer, 1 sent, 2 could not be sent',
  `ip` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'where the login came from, named in the mail',
  PRIMARY KEY (`id`),
  KEY `idx_sent` (`sent`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Login codes sent by e-mail (two-factor login)';
