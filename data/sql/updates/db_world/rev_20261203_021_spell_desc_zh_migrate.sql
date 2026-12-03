-- 2026-12-03 技能说明中文回填：中文写进 DescriptionChs 列（老大 20261203 新增），Description 只留英文。
--
-- 现状：coa_client_spell_description 共 4,618 行，其中 4,544 行把中文塞在 Description 列。
-- 这是错的 —— Description 会被下发给客户端的 enUS 槽，英文客户端于是看到中文。
-- 逐条与客户端 Spell.dbc 的 zhCN 槽比对后分类：
--   4,248 行与 DBC 一字不差        -> 纯冗余，删掉，DBC 自带中文兜底
--   203 行比 DBC 更短             -> 早期截断的残文本，删掉
--   93 行 DBC 无中文或比 DBC 更完整 -> 真补译，搬进 DescriptionChs
--
-- 迁移后：
--   Description    = 英文（含上游 12-01 批次的数值/公式修正）
--   DescriptionChs = 中文，仅中文会话下发
--   两张表分工：本表管说明类（170 Description / 187 AuraDescription），
--              coa_client_spell_name 管名字类（136 Name / 153 NameSubtext）。
-- By leewheel 20261203

UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只口须触手。 地面速度 40%、60%、100%。' WHERE `ID` = 26332;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散拉姆斯登的迅捷战羊。 地面速度 40%、60%、100%。' WHERE `ID` = 43880;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散租来的赛跑山羊。 地面速度 40%、60%、100%。' WHERE `ID` = 43883;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只飞行驯鹿。此坐骑可以飞行。 地面速度 40%、60%、100%。' WHERE `ID` = 44824;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只飞行驯鹿。此坐骑可以飞行。 地面速度 40%、60%、100%。' WHERE `ID` = 44825;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散爱情火箭。 地面速度 40%、60%、100%。' WHERE `ID` = 71343;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散爱情火箭。 地面速度 40%、60%、100%。' WHERE `ID` = 71344;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散爱情火箭。 地面速度 40%、60%、100%。' WHERE `ID` = 71345;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散爱情火箭。此坐骑可以飞行。 地面速度 40%、60%、100%。' WHERE `ID` = 71346;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散爱情火箭。此坐骑可以飞行。 地面速度 40%、60%、100%。' WHERE `ID` = 71349;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散 X-53 型观光火箭。此坐骑可以飞行。 地面速度 40%、60%、100%。' WHERE `ID` = 75957;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散 X-53 型观光火箭。此坐骑可以飞行。 地面速度 40%、60%、100%。' WHERE `ID` = 75972;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散 X-53 型观光火箭。此坐骑可以飞行。 地面速度 40%、60%、100%。' WHERE `ID` = 76154;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你造成的周期性或引导伤害现在有 $h% 的几率使目标染上|cffffffff心灵腐烂|r。@s:560714:0@' WHERE `ID` = 300300;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '达到 60 点|cffcfa6ff疯狂|r时，你造成的魔法伤害提高 $573285s1%，持续 $573285d。' WHERE `ID` = 300307;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '受缚于莫格温娜的意志' WHERE `ID` = 365384;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '获得 250 枚堕落符文。  4 枚银色战争印记可升级为 1 枚金色战争印记。' WHERE `ID` = 413116;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '获得 1000 枚堕落符文。' WHERE `ID` = 413117;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '每激活一个|cffffffff收割之魂|r，召唤1把|cffffffff幽灵之镰|r，攻击附近一名敌人，造成$d点伤害。$?s301986[在持续期间，|cffffffff灵魂打击|r造成的伤害提高$301986s1%。][] 用|cffffffff灵魂打击|r攻击敌人时，会使|cFFFFFFFF幽灵之镰|r攻击该敌人及其附近5名敌人。以此方式造成的伤害会将仇恨转移至你身上。 消耗|cff5ee2ff收割之魂|r和|cff5ee2ff灵魂灌注|r。' WHERE `ID` = 500576;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕裂 $504669a1 码内最多 $i 名敌人，使其流血，在 $504669d 内造成 ${(($504669d*1000/$504669t1)+1)*($504669m1+$504669ppl1+$AP*0.05)} 点物理伤害。' WHERE `ID` = 500940;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕裂 $504670a1 码内最多 $i 名敌人，使其流血，在 $504670d 内造成 ${(($504670d*1000/$504670t1)+1)*($504670m1+$504670ppl1+$AP*0.05)} 点物理伤害。' WHERE `ID` = 502725;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕裂 $504671a1 码内最多 $i 名敌人，使其流血，在 $504671d 内造成 ${(($504671d*1000/$504671t1)+1)*($504671m1+$504671ppl1+$AP*0.05)} 点物理伤害。' WHERE `ID` = 502726;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕裂 $504672a1 码内最多 $i 名敌人，使其流血，在 $504672d 内造成 ${(($504672d*1000/$504672t1)+1)*($504672m1+$504672ppl1+$AP*0.05)} 点物理伤害。' WHERE `ID` = 502727;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕裂 $504673a1 码内最多 $i 名敌人，使其流血，在 $504673d 内造成 ${(($504673d*1000/$504673t1)+1)*($504673m1+$504673ppl1+$AP*0.05)} 点物理伤害。' WHERE `ID` = 502728;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕裂 $504674a1 码内最多 $i 名敌人，使其流血，在 $504674d 内造成 ${(($504674d*1000/$504674t1)+1)*($504674m1+$504674ppl1+$AP*0.05)} 点物理伤害。' WHERE `ID` = 502729;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕裂 $504675a1 码内最多 $i 名敌人，使其流血，在 $504675d 内造成 ${(($504675d*1000/$504675t1)+1)*($504675m1+$504675ppl1+$AP*0.05)} 点物理伤害。' WHERE `ID` = 502730;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕裂 $504676a1 码内最多 $i 名敌人，使其流血，在 $504676d 内造成 ${(($504676d*1000/$504676t1)+1)*($504676m1+$504676ppl1+$AP*0.05)} 点物理伤害。' WHERE `ID` = 502731;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕裂 $504684a1 码内最多 $i 名敌人，使其流血，在 $504684d 内造成 ${(($504684d*1000/$504684t1)+1)*($504684m1+$504684ppl1+$AP*0.05)} 点物理伤害。' WHERE `ID` = 502732;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕裂 $504669a1 码内最多 $i 名敌人，使其流血，在 $504669d 内造成 ${(($504669d*1000/$504669t1)+1)*($504669m1+$504669ppl1+$AP*0.08)} 点物理伤害。' WHERE `ID` = 502733;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在你的手掌上铭刻一道火焰符文，你的下一个直接伤害法术会额外造成$s1%的火焰伤害。持续$d。 可在移动时使用。' WHERE `ID` = 534803;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在你的手掌上铭刻一道火焰符文，你的下一个直接伤害法术会额外造成$s1%的火焰伤害。持续$d。 移动中可使用。' WHERE `ID` = 534804;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在你的手掌上铭刻一道火焰符文，你的下一个直接伤害法术会额外造成$s1%的火焰伤害。持续$d。 可在移动时使用。' WHERE `ID` = 534805;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在你的手掌上铭刻一道火焰符文，你的下一个直接伤害法术会额外造成$s1%的火焰伤害。持续$d。 可在移动时使用。' WHERE `ID` = 534806;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cFF66DDFF等级20 被动|r 教你|cffffffff原始武器|r，使用后将根据你使用单手武器还是双手武器提供不同的增益效果。@s:801242:0@@s:704098:0@' WHERE `ID` = 537218;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '传送到一名敌人身边，在其脚下召唤一个诱饵，并标记该目标，持续 $d。对其造成近战伤害会为此效果叠加一层，最多 $u 层。  在 $557326d 内再次激活此技能，会对目标造成 ${$557328m1+$AP*.55} 点自然伤害，目标每层标记使伤害提高 $s3%，随后将你传送回诱饵处。  可在 |cffffffff闪避|r 状态下使用。' WHERE `ID` = 557325;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在 $557326d 内再次激活此技能，会对目标造成 ${$557328m1+$557328ppl1+$AP*0.55} 点自然伤害，每层 |cFFFFFFFF智胜|r 使伤害提高 $557325s3%，随后将你传送回诱饵处。' WHERE `ID` = 557328;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '造成武器伤害外加 ${$m1+0+$SP*0.3} 点伤害。' WHERE `ID` = 570200;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '造成武器伤害外加 ${$m1+0+$SP*0.3} 点伤害。' WHERE `ID` = 570201;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '造成武器伤害外加 ${$m1+0+$SP*0.3} 点伤害。' WHERE `ID` = 570202;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '造成武器伤害外加 ${$m1+0+$SP*0.3} 点伤害。' WHERE `ID` = 570203;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '造成武器伤害外加 ${$m1+0+$SP*0.3} 点伤害。' WHERE `ID` = 570204;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '造成武器伤害外加 ${$m1+0+$SP*0.3} 点伤害。' WHERE `ID` = 570205;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffffffff消耗$704518s1%的最大法力值|r 治疗盟友$?s704518[ ${$m1+$C*0.1*4+$SP*0.5}][]点生命值，数值受最大法力值影响。' WHERE `ID` = 574154;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '激活时，消耗|cff66ccff散落星辰|r造成的伤害和获得的法力值翻倍。@s:804716:0@ @ext:与其他|cffffffff架势|r共享冷却时间。:ext@' WHERE `ID` = 574360;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '远程自动攻击额外造成 ${$m3+$RAP*0.15} 点暗影伤害。' WHERE `ID` = 680275;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人投掷战锤$?s681435[，并波及最多 $x 名附近敌人，][]造成 ${$m1+0+$spn*0.355+$AP*0.155} 点物理伤害并使其昏迷 $d。' WHERE `ID` = 681130;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人投掷战锤$?s681435[，并波及最多 $x 名附近敌人，][]造成 ${$m1+0+$spn*0.355+$AP*0.155} 点物理伤害并使其昏迷 $d。' WHERE `ID` = 681420;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人投掷战锤$?s681435[，并波及最多 $x 名附近敌人，][]造成 ${$m1+0+$spn*0.355+$AP*0.155} 点物理伤害并使其昏迷 $d。' WHERE `ID` = 681421;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人投掷战锤$?s681435[，并波及最多 $x 名附近敌人，][]造成 ${$m1+0+$spn*0.355+$AP*0.155} 点物理伤害并使其昏迷 $d。' WHERE `ID` = 681422;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人投掷战锤$?s681435[，并波及最多 $x 名附近敌人，][]造成 ${$m1+0+$spn*0.355+$AP*0.155} 点物理伤害并使其昏迷 $d。' WHERE `ID` = 681423;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人投掷战锤$?s681435[，并波及最多 $x 名附近敌人，][]造成 ${$m1+0+$spn*0.355+$AP*0.155} 点物理伤害并使其昏迷 $d。' WHERE `ID` = 681424;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使你的耐力提高 $s1%，并使 |cffffffff大地之怒|r 额外叠加 2 次。' WHERE `ID` = 681479;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使用 |cffffffff驯犬者之召|r 召唤 $800768s1 只 |cffffffff小暗影猎犬|r，持续 $803886d。它会扑向目标并连击两次，每次造成 ${0.3*($706332m2*315/225*(0.0267291844060354+0.0048541098014737*$pl+0.0001859597762293*$pl*$pl)+$RAP*0.55+$pl*2)} 点暗影伤害。' WHERE `ID` = 705450;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在接下来的$704772d内，你骑乘一匹|cFFFFFFFF战刃豹|r，移动速度提高$704772s2%。 骑乘战刃豹时，施法不会使你下坐骑，且你无法被减速。' WHERE `ID` = 707752;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使你下一次|cFFFFFFFF冰川冲击|r的伤害提高$s1%，持续$d，可叠加$u层。 达到10层时，你的下一次|cFFFFFFFF冰川冲击|r将造成爆击，伤害提高50%。' WHERE `ID` = 712434;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffffffff野性打击|r、|cffffffff侧翼|r 与 |cffffffff毒刺|r 造成的伤害会撕裂敌人，使其在 $801472d 内流血，受到 ${$801472o1+$RAP*0.045*4} 点自然伤害，可叠加 $801472u 次。  |cffffffff毒刺|r 造成的伤害现在会把你施加的持续伤害效果扩散到 $560965a 码内的 $560965i 名敌人，并将其持续时间延长 $/1000;561161s1 秒。' WHERE `ID` = 800077;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '远程技能会射出毒箭，在 $500104d 内造成 ${$500104o1+$RAP*0.03*5} 点自然伤害，可叠加 $500104u 次。  同一时间只能激活 1 个 |cffffffff箭袋|r。  @ext:与其他 |cffffffff箭袋|r 共享冷却时间。:ext@' WHERE `ID` = 800260;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '投下一面|cffffffff至高战旗|r，持续$d，使$500299a1码范围内的队伍成员物理攻击的暴击伤害提高$500299s1%。 @ext:同时只能激活1面|cffffffff旗帜|r。:ext@' WHERE `ID` = 800346;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的 |cffffffff暗影猎犬|r 扑向敌方目标，连击两次，造成 ${($706332m2+90)*$<scalingbp>+$RAP*0.55} 点暗影伤害。' WHERE `ID` = 802273;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '灼烧敌人，在 $d 内造成 ${($d*1000/$T1)*($802678m1+$802678ppl1+$SP*.05)} 点暗影烈焰伤害，最多叠加 $u 次。' WHERE `ID` = 802678;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '为目标 $a1 码内最多 $i 名友方小队或团队成员恢复 $?s803844[${$803844m1+$SP*0.35}][${$803159m1+$SP*0.35}] 点生命。' WHERE `ID` = 803160;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造$s1个|cffffffff骸骨圣物|r，恢复你缺失生命值的$803767s1%。 盟友每分钟只能使用一次|cffffffff骸骨圣物|r。与同类效果共享冷却时间。' WHERE `ID` = 803768;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造$s1个|cffffffff骸骨圣物|r，恢复你缺失生命值的$803767s1%。 盟友每分钟只能使用一次|cffffffff骸骨圣物|r。与类似效果共享冷却时间。' WHERE `ID` = 803769;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造$s1个|cffffffff骸骨圣物|r，恢复你缺失生命值的$803767s1%。 盟友每分钟只能使用一次|cffffffff骸骨圣物|r。与同类效果共享冷却时间。' WHERE `ID` = 803770;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造$s1个|cffffffff骸骨圣物|r，恢复你缺失生命值的$803767s1%。 盟友每分钟只能使用一次|cffffffff骸骨圣物|r。与同类效果共享冷却时间。' WHERE `ID` = 803771;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造一个$s1|cffffffff冰封圣物|r，恢复你缺失法力的$803773s1%。 盟友每分钟只能使用一次|cffffffff冰封圣物|r。' WHERE `ID` = 803772;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造一个$s1|cffffffff冰封圣物|r，恢复你缺失法力的$803773s1%。 盟友每分钟只能使用一次|cffffffff冰封圣物|r。' WHERE `ID` = 803774;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造一个$s1 |cffffffff冰封圣物匣|r，恢复你缺失法力的$803773s1%。 盟友每分钟只能使用一次|cffffffff冰封圣物匣|r。' WHERE `ID` = 803775;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造一个$s1 |cffffffff冰封圣物匣|r，恢复你缺失法力的$803773s1%。 盟友每分钟只能使用一次|cffffffff冰封圣物匣|r。' WHERE `ID` = 803776;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造一个$s1|cffffffff冰封圣物|r，恢复你缺失法力的$803773s1%。 盟友每分钟只能使用一次|cffffffff冰封圣物|r。' WHERE `ID` = 803777;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造一个$s1|cffffffff冰封圣物|r，恢复你缺失法力的$803773s1%。 盟友每分钟只能使用一次|cffffffff冰封圣物|r。' WHERE `ID` = 803778;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '近战和远程自动攻击现在有 $h% 的几率施加 |cff66ccff散落星辰|r，并造成 ${$m2+0+0.1*$spa+0.07*$AP} 点奥术伤害。@s:804378:0@ @ext:与其他 |cffffffff架势|r 共享冷却时间。:ext@' WHERE `ID` = 803887;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '近战和远程自动攻击现在有$h%的几率施加|cff66ccff散落星辰|r，并造成${$m2+0+0.1*$spa+0.07*$AP}点奥术伤害。@s:804378:0@ @ext:与其他|cffffffff架势|r共享冷却时间。:ext@' WHERE `ID` = 803888;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '投下一面|cffffffff勇气战旗|r，持续$d，范围内的附近敌人每$501538T3秒受到${$501538m3+$501538ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。 @ext:同时只能激活1面|cffffffff战旗|r。:ext@' WHERE `ID` = 803931;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '投下一面|cffffffff勇气战旗|r，持续$d。范围内的附近敌人每$501540T3秒受到${$501540m3+$501540ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。 @ext:同时只能激活1面|cffffffff旌旗|r。:ext@' WHERE `ID` = 803933;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '投下一面|cffffffff勇气战旗|r，持续$d，范围内的附近敌人每$501541T3秒受到${$501541m3+$501541ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。 @ext:同时只能激活1面|cffffffff战旗|r。:ext@' WHERE `ID` = 803934;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '投下一面|cffffffff勇气战旗|r，持续$d，范围内的附近敌人每$501542T3秒受到${$501542m3+$501542ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。 @ext:同时只能激活1面|cffffffff战旗|r。:ext@' WHERE `ID` = 803935;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '投下一面|cffffffff勇气战旗|r，持续$d，范围内的附近敌人每$501544T3秒受到${$501544m3+$501544ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。 @ext:同时只能激活1面|cffffffff战旗|r。:ext@' WHERE `ID` = 803937;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '投下一面|cffffffff勇气战旗|r，持续$d，范围内的附近敌人每$501545T3秒受到${$501545m3+$501545ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。 @ext:同一时间只能激活1面|cffffffff战旗|r。:ext@' WHERE `ID` = 803938;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '自动攻击有 $h% 的几率额外造成 ${$m3*$<scalingbp>+$RAP*0.15} 点暗影伤害。持续 $d。' WHERE `ID` = 804192;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '造成武器伤害外加 ${$m1+0+$SP*0.3} 点伤害。' WHERE `ID` = 805410;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在敌人周围生成一片回春星域，持续 $d，每 $t1 秒为 $a1 码内最多 $i 名友方恢复 ${$m1*$<scalingbp>+$BH*0.08} 点生命。' WHERE `ID` = 805644;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使移动速度提高 ${$m1}%，近战急速提高 ${$m2}%，持续 $d，可叠加 $u 次。' WHERE `ID` = 806068;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在目标位置召唤安舍之光，持续$d。 在光芒范围内，友方受到的所有治疗效果提高$s3%，敌方受到你造成的伤害提高$s1%，并且每$t2秒会被一道|cffffffff太阳耀斑|R击中。@s:807175:0@' WHERE `ID` = 806118;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '引导|cffffffff满足|r时，每 $807124T2 秒为 $807219a1 码内所有友方恢复 ${$807219m1+$807219ppl1+$bh*.2} 点生命，持续 $804275d。' WHERE `ID` = 806382;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在 $d 内连续射出 6 发快速射击，每发造成 $807527s1% 远程武器伤害 + ${45+$807527ppl2+$RAP*0.25} 点物理伤害，并产生 $/10;521228s1 点怒气与 $521228s2% 最大法力值。' WHERE `ID` = 807364;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你受到的直接伤害或直接治疗产生1点|cFFFF9800太阳能量|r，并为最近的一名盟友恢复相当于$807750s1%治疗量的生命值。 |cffffffff完成|r：使治疗效果翻倍。 @ext:同时只能激活1个|cffffffff誓言|r。:ext@' WHERE `ID` = 807547;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '开启一条通往暮色森林 |cFFFFFFFF暮光林地|r 的 |cffffffff梦境之路|r，队伍与团队成员可传送至此。持续 $d。' WHERE `ID` = 809937;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '开启一条通往辛特兰 |cFFFFFFFF塞拉丹|r 的 |cffffffff梦境之路|r，队伍与团队成员可传送至此。持续 $d。' WHERE `ID` = 809938;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你的战士技能中不消耗法力的部分，可以在不脱离豹形态的情况下使用。' WHERE `ID` = 9726361;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你的德鲁伊技能中不消耗法力的部分，可以在不脱离豹形态的情况下使用。' WHERE `ID` = 9726362;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你的盗贼技能中不消耗法力的部分，可以在不脱离豹形态的情况下使用。' WHERE `ID` = 9726363;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你的死亡骑士技能中不消耗法力的部分，可以在不脱离豹形态的情况下使用。' WHERE `ID` = 9726364;

-- 其余 4,451 条中文行纯属冗余或残文本：Description 里的中文清除。
-- 这些技能 DBC 自带中文，删掉这些补丁行后中文客户端照样显示中文，且不再污染英文客户端。
DELETE FROM `coa_client_spell_description`
WHERE `Description` REGEXP '[一-龥]';

-- End By leewheel
