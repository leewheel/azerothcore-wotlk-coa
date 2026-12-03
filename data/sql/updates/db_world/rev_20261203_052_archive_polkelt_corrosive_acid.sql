-- 2026-12-03 归档：通灵学院波尔凯特酸液的落点修正（脚本登记）。
-- 来源：原 rev_20261201_12_scholomance_polkelt_corrosive_acid_aimed.sql（一直留在 pending_db_world 未归档）。
--
-- 背景：博学者波尔凯特的腐蚀酸（普通 2100370、英雄 2100371、神话 2100372）在 3 秒施法期间会跟着坦克转，
-- 坦克侧身闪开也照样被命中。现在锥形落在开始施法时瞄准的位置，波尔凯特在施法后保持该朝向 2 秒。
--
-- By leewheel 20261203

DELETE FROM `spell_script_names` WHERE `spell_id` IN (2100370, 2100371, 2100372)
  AND `ScriptName` = 'spell_coa_polkelt_corrosive_acid';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(2100370, 'spell_coa_polkelt_corrosive_acid'),
(2100371, 'spell_coa_polkelt_corrosive_acid'),
(2100372, 'spell_coa_polkelt_corrosive_acid');

-- End By leewheel
