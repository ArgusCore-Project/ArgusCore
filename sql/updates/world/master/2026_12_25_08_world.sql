-- SmartAI rows the loader corrected or skipped at every startup; none of this changes behaviour:
--  * one-shot out-of-combat events without the not-repeatable flag (the loader set it itself): Goblin Supermodels and their gas
--    bunnies on Kezan, two Amberleaf Troublemakers;
--  * link fields pointing at an event that does not exist (Northwatch Scout 39317, Wavespeaker Valoren 45514) or set on a
--    timed action list, which runs its actions in order without links (Lyndras 9396700 / 9396701);
--  * rows for entry 0 (never loaded) and guid rows for Stormwind Infantry, which runs its own C++ script and never loads them.
UPDATE `smart_scripts` SET `event_flags`=`event_flags`|1 WHERE `source_type`=0 AND `id`=0 AND `event_type`=1
    AND `entryorguid` IN (-251776,-251777,-251778,-251780,-251789,-251790,-251792,-251794,-450358,-450361);
UPDATE `smart_scripts` SET `link`=0 WHERE `source_type`=0 AND `entryorguid` IN (39317,45514) AND `id`=0 AND `link`=1;
UPDATE `smart_scripts` SET `link`=0 WHERE `source_type`=9 AND `entryorguid` IN (9396700,9396701);
DELETE FROM `smart_scripts` WHERE `entryorguid`=0 AND `source_type`=9;
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (-279888,-279893,-279894,-279906,-279914,-279928,-279945,
    -279956,-280001,-280002,-280003,-280008,-280018,-280019,-280020);
