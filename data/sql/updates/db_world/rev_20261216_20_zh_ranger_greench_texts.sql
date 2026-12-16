-- By leewheel 20261216
-- 本次上游合并带入的英文文案同步中文列（只写中文列，英文原文不动）：
--   1) rev_20261215_03_ranger_client_texts_dot_formulas_15625.sql 修了游侠「毒箭袋(800260)/倒刺箭羽(800077)」
--      的客户端公式：把客户端不认的 $<id>o1 换成 $(...ppl1...) 显式公式。本地中文列还停留在旧的 $o1 写法，
--      中文客户端会显示成错误的字面 $，这里按新英文重新翻译；占位符与颜色标记原样保留。
--   2) rev_20261216_00_greench_heart_shrink_damage.sql 给「心脏缩小(9426002)」加了每 2 秒
--      最大生命值 $s3% 的物理伤害，本地中文 ToolTipChs 还是旧的两段说明，补齐第三段。
-- 幂等：按主键 UPDATE。
START TRANSACTION;

UPDATE `coa_client_spell_description`
SET `DescriptionChs` = '远程技能发射一支淬毒箭矢，在$500104d内造成${($500104m1+$500104ppl1+$RAP*0.03)}点自然伤害，可叠加$500104u层。\r\n\r\n同一时间只能激活1个|cffffffff箭袋|r。\r\n\r\n@ext:与其他|cffffffff箭袋|r共享冷却时间。:ext@',
    `ToolTipChs` = '你的远程技能射出淬毒箭矢，造成额外自然伤害。'
WHERE `ID` = 800260;

UPDATE `coa_client_spell_description`
SET `DescriptionChs` = '|cffffffff野性打击|r、|cffffffff侧翼打击|r和|cffffffff毒刺|r造成的伤害现在会撕裂敌人，使其在$801472d内流血，造成${($801472m1+$801472ppl1+$RAP*0.045)}点自然伤害，可叠加$801472u层。\r\n\r\n|cffffffff毒刺|r造成的伤害现在会将你的周期性效果扩散至$560965a码内的$560965i个敌人，并使其持续时间延长$/1000;561161s1秒。'
WHERE `ID` = 800077;

UPDATE `coa_client_spell_description`
SET `ToolTipChs` = '体型缩小，承受的伤害提高 $s2%，并且每 $t3 秒受到最大生命值 $s3% 的物理伤害。'
WHERE `ID` = 9426002;

COMMIT;
-- End By leewheel
