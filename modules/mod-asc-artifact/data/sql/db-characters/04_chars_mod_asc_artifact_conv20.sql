-- ---------------------------------------------------------------------------
--  mod-asc-artifact / 老库归一（可重复执行）
--
--  之前跑过的 01~03 是「48 个专精节点 + 20 个能力转化」那套口径；专精天赋树整套删掉后，
--  nodes 列现在只存 20 个能力转化值、ap 上限是 82。已经建过表的老库靠本文件对齐，
--  新装库（跑过新版 01~03）这里是空跑。
--
--  顺序很重要：先把行数据裁到 20 个值，再改列宽，否则 varchar 缩短会报 Data too long。
-- ---------------------------------------------------------------------------

-- 1) nodes：值个数多于 20 的老行，只保留最后 20 个（= 原「48 节点 + 20 转化」的尾部）
--    判据是逗号数 >= 20（也就是至少 21 个值），20 个值的行不会被碰到
UPDATE `mod_asc_artifact_char`
SET `nodes` = SUBSTRING_INDEX(`nodes`, ',', -20)
WHERE (CHAR_LENGTH(`nodes`) - CHAR_LENGTH(REPLACE(`nodes`, ',', ''))) >= 20;

-- 2) ap：旧档可能被 .asc ap 点到 114，先按新上限压回 82（服务端 Load 也会 clamp 一次）
UPDATE `mod_asc_artifact_char` SET `ap` = 82 WHERE `ap` > 82;

-- 3) 列定义对齐（默认值 / 宽度 / 注释）
ALTER TABLE `mod_asc_artifact_char`
  MODIFY COLUMN `nodes` VARCHAR(64) NOT NULL
    DEFAULT '0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0'
    COMMENT '20 个能力转化等级';

ALTER TABLE `mod_asc_artifact_char`
  MODIFY COLUMN `slots` VARCHAR(80) NOT NULL
    DEFAULT '0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0'
    COMMENT '24 条自选词条等级';

-- 4) 自查：nodes 应该是 varchar(64) + 20 个零；行数据里 nodes 的逗号数应该都是 19
SHOW COLUMNS FROM `mod_asc_artifact_char`;
