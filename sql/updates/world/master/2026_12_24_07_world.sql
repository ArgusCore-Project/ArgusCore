-- Water-only creatures that could not swim stood still: retail gives them the swim flag.
UPDATE `creature_template_difficulty` SET `StaticFlags1` = `StaticFlags1` | 0x10000000 WHERE `Entry` IN (34763, 36681, 36682) AND `StaticFlags1` & 0x40000;
