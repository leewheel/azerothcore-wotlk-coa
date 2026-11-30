-- 补 CoA 自定义「试炼谷」区域的钓鱼基础等级
-- 背景：CoA 把 363（试炼谷）的 ParentAreaID 改成 10144，并把 10144 设为顶级区域（ParentAreaID=0），
--       于是钓鱼时 GetZoneAndAreaId 拿到 zone=10144、subzone=363，两者在 skill_fishing_base_level 里都没有记录，
--       原来「回退到父区域杜隆塔尔 14 = -70」的路径被切断，日志报
--       「Fishable areaId 363 are not properly defined in `skill_fishing_base_level`」。
-- 取值：照杜隆塔尔（14 = -70），试炼谷与其子区域同属兽人/巨魔新手区，内陆无水域。
-- By leewheel 20261130

INSERT INTO `skill_fishing_base_level` (`entry`, `skill`) VALUES
(10144, -70),
(363, -70),
(364, -70),
(10204, -70),
(10212, -70)
ON DUPLICATE KEY UPDATE `skill` = VALUES(`skill`);

-- End By leewheel
