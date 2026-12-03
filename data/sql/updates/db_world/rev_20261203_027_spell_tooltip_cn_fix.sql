-- 2026-12-03 修正：把 4 条被英文覆盖的中文光环说明补回 ToolTipChs。
--
-- 这 4 条在备份里 ToolTip 本身就是中文（不是 DBC 英文），
-- 上一批脚本用 DBC 英文填了 ToolTip，把中文挤掉了；这里把中文放回 ToolTipChs。
--
-- ID 365384 莫格温娜的束缚    ID 413116 / 413117 堕落符文
-- ID 705450 驯犬者之召（小暗影猎犬说明，占位符原样保留）
-- By leewheel 20261203

UPDATE `coa_client_spell_description`
SET `ToolTipChs` = '受缚于莫格温娜的意志'
WHERE `ID` = 365384;

UPDATE `coa_client_spell_description`
SET `ToolTipChs` = '获得 250 枚堕落符文。  4 枚银色战争印记可升级为 1 枚金色战争印记。'
WHERE `ID` = 413116;

UPDATE `coa_client_spell_description`
SET `ToolTipChs` = '获得 1000 枚堕落符文。'
WHERE `ID` = 413117;

UPDATE `coa_client_spell_description`
SET `ToolTip` = 'Use |cffffffffCall of the Houndmaster|r to summon $800768s1 smaller |cffffffffShadow Hounds|r, which lunge at the target and strike twice for ${0.3*($706332m2*315/225*(0.0267291844060354+0.0048541098014737*$pl+0.0001859597762293*$pl*$pl)+$RAP*0.55+$pl*2)} Shadow damage each.',
    `ToolTipChs` = '使用 |cffffffff驯犬者之召|r 召唤 $800768s1 只较小的 |cffffffff暗影猎犬|r，它会扑向目标并连击两次，每次造成 ${0.3*($706332m2*315/225*(0.0267291844060354+0.0048541098014737*$pl+0.0001859597762293*$pl*$pl)+$RAP*0.55+$pl*2)} 点暗影伤害。\r\n\r\n|cffffffff小暗影猎犬|r 将持续 $800768d。'
WHERE `ID` = 705450;

-- End By leewheel
