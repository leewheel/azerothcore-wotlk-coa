-- By leewheel 20261227 神器补丁包：补齐 18000001-18000026 载体光环（服务端 spell_dbc）
-- 包内模块按 18000001-18000026 挂载 21 条光环词条；当前 Spell.dbc 缺失这些行，
-- 缺行会按 LOG_ERROR 报 carrier spell missing，这里按包内 README 的光环/掩码定义补齐。
-- End By leewheel

REPLACE INTO `spell_dbc`
  (`ID`, `Attributes`, `DurationIndex`, `RangeIndex`, `CumulativeAura`,
   `EquippedItemClass`, `EquippedItemSubclass`,
   `Effect_1`, `EffectDieSides_1`, `EffectBasePoints_1`, `ImplicitTargetA_1`, `EffectAura_1`, `EffectMiscValue_1`,
   `DefenseType`, `SchoolMask`,
   `Name_Lang_enUS`, `Name_Lang_zhCN`, `NameSubtext_Lang_enUS`, `NameSubtext_Lang_zhCN`)
VALUES
  (18000001, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 108, 11,    0, 1, 'Artifact: Cooldown Reduction', '神器词条：冷却缩减', '', ''),
  (18000002, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 108, 6,     0, 1, 'Artifact: Area Radius',        '神器词条：群攻范围', '', ''),
  (18000003, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 107, 17,    0, 1, 'Artifact: Extra Targets',      '神器词条：额外目标', '', ''),
  (18000004, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 138, 0,     0, 1, 'Artifact: Melee Haste',        '神器词条：近战加速', '', ''),
  (18000005, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 140, 0,     0, 1, 'Artifact: Ranged Haste',       '神器词条：远程加速', '', ''),
  (18000006, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 79,  127,   0, 1, 'Artifact: Damage Done',        '神器词条：伤害增幅', '', ''),
  (18000007, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 87,  127,   0, 1, 'Artifact: Damage Taken',       '神器词条：伤害减免', '', ''),
  (18000008, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 108, 10,    0, 1, 'Artifact: Casting Speed',      '神器词条：施法加速', '', ''),
  (18000009, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 166, 0,     0, 1, 'Artifact: Melee Power',        '神器词条：近战强度', '', ''),
  (18000010, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 167, 0,     0, 1, 'Artifact: Ranged Power',       '神器词条：远程强度', '', ''),
  (18000011, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 101, 1,     0, 1, 'Artifact: Armor Percent',      '神器词条：护甲增幅', '', ''),
  (18000012, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 123, 127,   0, 1, 'Artifact: Spell Penetration',  '神器词条：法术穿透', '', ''),
  (18000013, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 290, 0,     0, 1, 'Artifact: Critical Percent',   '神器词条：暴击率', '', ''),
  (18000014, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 24,  0,     0, 1, 'Artifact: Energy Regen',       '神器词条：能量恢复', '', ''),
  (18000015, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 24,  1,     0, 1, 'Artifact: Rage Regen',         '神器词条：怒气恢复', '', ''),
  (18000016, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 24,  6,     0, 1, 'Artifact: Runic Power Regen',  '神器词条：符文能量恢复', '', ''),
  (18000017, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 189, 224,   0, 1, 'Artifact: Hit Rating',         '神器词条：命中等级', '', ''),
  (18000018, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 189, 1792,  0, 1, 'Artifact: Crit Rating',        '神器词条：暴击等级', '', ''),
  (18000019, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 189, 2,     0, 1, 'Artifact: Defense Rating',     '神器词条：防御等级', '', ''),
  (18000020, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 189, 4,     0, 1, 'Artifact: Dodge Rating',       '神器词条：躲闪等级', '', ''),
  (18000021, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 189, 8,     0, 1, 'Artifact: Parry Rating',       '神器词条：招架等级', '', ''),
  (18000022, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 189, 16,    0, 1, 'Artifact: Block Rating',       '神器词条：格挡等级', '', ''),
  (18000023, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 189, 114688,0, 1, 'Artifact: Resilience Rating',  '神器词条：韧性等级', '', ''),
  (18000024, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 189, 8388608,0,1, 'Artifact: Expertise Rating',   '神器词条：精准等级', '', ''),
  (18000025, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 189, 16777216,0,1, 'Artifact: Armor Penetration',  '神器词条：护甲穿透', '', ''),
  (18000026, 64, 21, 1, 0, -1, 0, 6, 1, 0, 1, 189, 524288, 0, 1, 'Artifact: Spell Haste Rating', '神器词条：法术急速等级', '', '');
