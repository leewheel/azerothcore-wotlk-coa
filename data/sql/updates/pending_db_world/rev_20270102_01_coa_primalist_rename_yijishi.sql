-- By leewheel 20270102
-- 职业译名统一：原始主义者（Primalist / Wildwalker，class 31）→ 仪祭师
-- 老大 2027-01-02 指令。数据库侧仅 npc_text_locale zhCN 两行含旧译名（泰达希尔秃鹫邪教 NPC 对白）。
-- 客户端与服务端 DBC（ChrClasses/GlobalStrings/SkillLine/Achievement/ItemAddon/
-- CharacterAdvancementClassTypes/Spell）已用 leewheel MPQStudio 同步改毕。
-- 幂等：仅当原值含旧词时替换，可重复执行。
-- End By leewheel

UPDATE `npc_text_locale`
SET `Text0_0` = REPLACE(`Text0_0`, '原始主义者', '仪祭师'),
    `Text0_1` = REPLACE(`Text0_1`, '原始主义者', '仪祭师')
WHERE `ID` IN (205915, 305915)
  AND `Locale` = 'zhCN'
  AND (`Text0_0` LIKE '%原始主义者%' OR `Text0_1` LIKE '%原始主义者%');

-- End By leewheel
