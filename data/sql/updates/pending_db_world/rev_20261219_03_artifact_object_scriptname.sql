-- 修复（2026-12-19）：右键「神器之魂」（gameobject_template entry 900001）只弹默认 NPC 对话，不打开神器界面。
--
-- 根因：AscArtifactObjectScript 是数据库绑定的 GameObjectScript（构造名 AscArtifactObjectScript），
--       但 gameobject_template.900001 的 ScriptName 为空 → ScriptId=0 →
--       ScriptMgr::OnGossipHello(Player*, GameObject*) 的 ScriptRegistry<GameObjectScript>::GetScriptById(go->GetScriptId())
--       找不到该脚本，于是走默认 gossip（“你好，玩家。”+“再见”），不会发出带 #ASCARTUI# 标记的菜单项。
--
-- 处理：把 900001 模板的 ScriptName 绑定为脚本注册名 AscArtifactObjectScript
--       （与 modules/mod-asc-artifact/src/asc_artifact_object.cpp 中 GameObjectScript("AscArtifactObjectScript") 一致）。
-- 生效：需重启 worldserver（启动时 ObjectMgr::LoadScriptNames 收集该名字，LoadGameObjectTemplate 再绑定 ScriptId）。
-- 幂等：仅当 ScriptName 为空时更新。
UPDATE gameobject_template
SET ScriptName = 'AscArtifactObjectScript'
WHERE entry = 900001 AND (ScriptName IS NULL OR ScriptName = '');
