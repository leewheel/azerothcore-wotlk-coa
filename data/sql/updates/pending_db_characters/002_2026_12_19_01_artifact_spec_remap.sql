-- 2026-12-19 神器专精映射修复（om-asc-artifact / AscArtifactMgr.cpp kArtifactSpecIndex 同步）
-- 旧逻辑对 CoA 定制职业用经典天赋投点算专精，定制职业没有 character_talent 行 -> 恒为 0，
-- 于是全部落到旧的 spec=1 档（例如亡灵巫师当前专精“驱灵”SpecId=35 对应神器第 2 页，却被记成第 1 页“死亡”）。
-- 本脚本按角色当前专精 core.ascension_active_spec（ChrSpecs.dbc 的 SpecId）把旧档归位到正确的神器页序号；
-- 目标档位已存在行时不覆盖（只迁移无冲突行）。映射与 AscArtifactMgr.cpp 中表一致。
-- 备份：备份/artifact_spec_name_unify_20261219/*.tsv

DROP TEMPORARY TABLE IF EXISTS tmp_artifact_spec_map;
CREATE TEMPORARY TABLE tmp_artifact_spec_map (cid INT NOT NULL, sid INT NOT NULL, idx INT NOT NULL, PRIMARY KEY(cid,sid));
INSERT INTO tmp_artifact_spec_map (cid, sid, idx) VALUES
(12,1,1),(12,2,2),(12,3,3),(13,4,1),(13,5,2),(13,6,3),(14,7,1),(14,8,2),(14,9,3),(15,10,1),(15,11,2),(15,12,3),(15,97,4),(16,13,1),(16,14,2),(16,15,3),(17,16,1),(17,17,2),(17,18,3),(18,19,1),(18,20,2),(18,21,3),(19,22,1),(19,23,2),(19,24,3),(20,25,1),(20,26,2),(20,27,3),(20,99,4),(21,28,1),(21,29,2),(21,30,3),(22,31,1),(22,32,2),(22,33,3),(23,34,1),(23,35,2),(23,36,3),(24,37,1),(24,38,2),(24,39,3),(25,40,1),(25,41,2),(25,42,3),(25,96,4),(26,43,1),(26,44,2),(26,45,3),(26,100,4),(27,46,1),(27,98,2),(27,48,3),(27,47,4),(28,49,1),(28,50,2),(28,51,3),(29,52,1),(29,53,2),(29,54,3),(29,101,4),(30,55,1),(30,56,2),(30,57,3),(31,58,1),(31,59,2),(31,60,3),(31,95,4),(32,61,1),(32,62,2),(32,63,3);

DROP TEMPORARY TABLE IF EXISTS tmp_artifact_spec_moves;
CREATE TEMPORARY TABLE tmp_artifact_spec_moves AS
SELECT s.guid, s.class_id, s.spec AS old_spec, m.idx AS new_spec
FROM mod_asc_artifact_spec s
JOIN character_settings cs ON cs.guid = s.guid AND cs.source = 'core.ascension_active_spec'
JOIN tmp_artifact_spec_map m ON m.cid = s.class_id AND m.sid = CAST(TRIM(cs.data) AS UNSIGNED)
LEFT JOIN mod_asc_artifact_spec t ON t.guid = s.guid AND t.class_id = s.class_id AND t.spec = m.idx
WHERE s.spec <> m.idx AND t.guid IS NULL;

SELECT COUNT(*) AS moved_rows FROM tmp_artifact_spec_moves;

UPDATE mod_asc_artifact_spec s
JOIN tmp_artifact_spec_moves mv ON mv.guid = s.guid AND mv.class_id = s.class_id AND mv.old_spec = s.spec
SET s.spec = mv.new_spec;

UPDATE mod_asc_artifact_char c
JOIN tmp_artifact_spec_moves mv ON mv.guid = c.guid AND mv.class_id = c.class_id AND mv.old_spec = c.spec
SET c.spec = mv.new_spec;

DROP TEMPORARY TABLE IF EXISTS tmp_artifact_spec_moves;
DROP TEMPORARY TABLE IF EXISTS tmp_artifact_spec_map;
