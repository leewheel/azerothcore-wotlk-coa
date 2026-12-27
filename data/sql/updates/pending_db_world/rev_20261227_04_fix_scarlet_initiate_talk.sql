-- By leewheel 20261227 修复 living 国度 SmartScript 报错：
--   SMART_ACTION_TALK: EntryOrGuid 1507 ... TargetType 2 using non-existent Text id 0 for talker 325301
-- 根因：Scarlet Initiate(1507) 的 On Aggro 喊话行动用了 target_type=2（VICTIM），
--       会把喊话动作指向当前受害者；受害者并非 1507 时找不到 creature_text 1507 group 0。
-- 处理：改为 target_type=1（SELF），让 1507 用自己的 creature_text group 0。
-- End By leewheel

UPDATE `smart_scripts`
SET `target_type` = 1
WHERE `entryorguid` = 1507
  AND `source_type` = 0
  AND `id` = 11
  AND `event_type` = 4
  AND `action_type` = 1
  AND `target_type` = 2;
