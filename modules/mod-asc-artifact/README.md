# mod-asc-artifact

飞升神器的服务端权威实现：**左栏 20 格能力转化 + 24 条自选词条**，全部吃“神器点数”，点数由神器等级提供，等级靠打怪攒能量。
（原来的「中间 12 格 × 4 专精天赋树」已整套删除，见「二之二」。）

不依赖 `mod-skill-att`，不改 `mod-diablo-drop`，不改 core 源码。

> **2026-12-13 拆分**：镜像分身（原 `AscPlayerBot.*`）、CoA 轮换表（`AscCoaRotation.*` / `AscCoaClassify.*` / `AscCoaResourceData.h`）、
> `AscArtifact.MirrorBot.*` 配置段、`data/sql/db-world` 的 `10/12/13` 三个 SQL、以及对应命令 `.asc botspawn/botkill/botkillall/botinfo/botbar`
> 已整体迁到独立模块 **`mod-asc-companion`**（命令改名 `.comp spawn/kill/killall/info/bar`，配置前缀 `AscCompanion.*`）。
> 本模块保留 `AscArtifactMgr` 的 `_mirrors / RegisterMirror / UnregisterMirror / SyncPerksTo`，供新模块回调使用。
> 下文凡提到「镜像分身 / botspawn / MirrorBot」的章节均为历史记录，代码已不在此模块。

---

## 一、它做了什么

| 层 | 内容 |
|---|---|
| 存档 | `characters.mod_asc_artifact_char`，一角色一行：神器等级、能量、20 格转化（存在 `nodes` 列）、24 条词条等级、2 个功能位（`funcs` 列） |
| 点数 | `可用总点数 = 神器等级`（1..82）；`已花 = Σ转化 + Σ词条 + Σ功能位`；加点前校验剩余（转化 20 + 两个功能位 2 点全点满后还剩 60 点给词条） |
| 词条 | 24 条各 0..5 级，21 条靠 `Spell.dbc` 载体 + `ChangeAmount`，3 条纯 C++（技能目标 / 攻击回血 / 每 10 秒回法力上限 %） |
| 解锁 | 词条不设人物等级门槛，24 条全解锁；每条 5 级全开，总预算 70 点（任选 14 条点满） |
| 同步 | 登录与改动后向插件推 `ASCART~` 行（和 skill-att 的 `WRSK~` 同一套做法） |
| 打怪 | `AscArtifact.EnergyPerLevel > 0` 时按 等级 × 怪种倍率 给能量（普通1 / 精英3 / 稀有4 / 稀有精英5 / BOSS20） |

**2026-12-10 变更**：中间 12 格天赋节点（含 4 专精角色主题、节点战斗钩子、`g_NodeEffects[]`）整套删除，
服务端不再存节点等级、不再注册节点钩子；插件界面中间改成三排词条，右侧 advframe 框放「宠物+1」「镜像飞升」两个功能位。

---

## 二、24 条自选词条的落地方式

全部走 `<AscArtifactMgr.cpp>` 里的 `CarriersFor()` 注册表：一条词条 = 一组载体 {@ 载体法术, effect 下标, 每级值}，
`ApplyAffixes()` 用 `ChangeAmount(等级 × 每级值 + Base)` 注入。空表 = 纯 C++ 实现。

| 编号 | 词条 | 每级 | 满 5 级 | 载体 / 实现 |
|---|---|---|---|---|
| 1 | 技能目标 | +1 | +5 | 纯 C++（`AllSpellScript::OnSpellBeforeEffects` 补目标，半径 = 技能射程；玩家镜像分身按主人词条同样生效） |
| 2 | 攻击回血 | +2% | +10% | 纯 C++（`DealDamageHook` 走 `HealBySpell` 弹绿字） |
| 3 | 所有伤害 | +50% | +250% | `18000006`（aura 79 / misc 127） |
| 4 | 受到伤害 | 按档 | 按档 | `18000007`（aura 87 / misc 127，填负值）；**按 护甲 × 角色 分档**，见下节 |
| 5 | 近战攻击速度 | +10% | +50% | `18000004`（aura 138） |
| 6 | 远程攻击速度 | +10% | +50% | `18000005`（aura 140） |
| 7 | 法术施法速度 | +10% | +50% | `18000008`（aura 216） |
| 8 | 冷却时间 | -10% | -50% | `18000001`（`SPELLMOD_COOLDOWN` / PCT） |
| 9 | 群攻技能范围 | +10% | +50% | `18000002`（`SPELLMOD_RADIUS` / PCT） |
| 10 | 近战攻击强度 | +10% | +50% | `18000009`（aura 166） |
| 11 | 远程攻击强度 | +10% | +50% | `18000010`（aura 167） |
| 12 | 法术急速等级 | +10 点 | +50 点 | `18000026`（aura 189 / misc 524288） |
| 13 | 命中等级 | +10 点 | +50 点 | `18000017`（aura 189 / misc 224） |
| 14 | 护甲 | +10% | +50% | `18000011`（aura 101 / misc 1） |
| 15 | 防御 | +10 点 | +50 点 | `18000019`（aura 189 / misc 2） |
| 16 | 躲闪 | +10 点 | +50 点 | `18000020`（misc 4） |
| 17 | 招架 | +10 点 | +50 点 | `18000021`（misc 8） |
| 18 | 格挡 | +10 点 | +50 点 | `18000022`（misc 16） |
| 19 | 韧性 | +10 点 | +50 点 | `18000023`（misc 114688 = 三系 CRIT_TAKEN） |
| 20 | 精准 | +10 点 | +50 点 | `18000024`（misc 8388608） |
| 21 | 暴击率 | +10% | +50% | `18000013`（aura 290 = `MOD_CRIT_PCT`，真百分比，近战/远程/法术通用） |
| 22 | 护甲穿透 | +10 点 | +50 点 | `18000025`（misc 16777216） |
| 23 | 法术穿透 | +10 点 | +50 点 | `18000012`（aura 123 / misc 127，**填负值**） |
| 24 | 每 10 秒恢复法力上限 | +2% | +10% | 纯 C++（`ApplyAffixRegen`，10 秒一次） |

已删除的 4 条（原 24–26、28）：每 10 秒产生能量 / 怒气 / 符文能量、每 10 秒恢复生命上限。
它们对应的 DBC 行 `18000014` `18000015` `18000016` 仍保留在 Spell.dbc 里（不删行，避免老存档/其它引用报 missing），但已不再挂载。词条总数 28 → 24，面板中间三排各 8 格。

要点：

- **评级类（12、13、15–20、22）都是点数（rating），不是百分比**：+50 点在 80 级约等于命中 +1.5%、躲闪 +1.3%、招架 +1.0%、格挡 +3.0%、护甲穿透 +3.2%。
- 第 21 条（暴击率）走 `18000013` 的 aura 290 `MOD_CRIT_PCT`，是**真百分比**：+10%/级、满级 +50%，同时进武器暴击（`Player::UpdateWeaponDependentCritAuras`）和法术暴击（`Unit.cpp:10511`）。原来的 `18000018`（aura 189 / misc 1792 三系暴击评级）保留作备用。
- `18000013` 这行原本是旧版「九合一评级组合掩码」，已就地改写为 aura 290，`18000000` 初版 ID 已弃用。
- `18000003` 的 effect 1 是 flat `JUMP_TARGETS`，原生消费点是 `Spell::SelectImplicitChainTargets`（`Spell.cpp:1929`）：
  单体技能 `ChainTarget = 0`，`ApplySpellMod` 把 `maxTargets` 抬起来后进弹跳分支，**一次施法、一次耗蓝、一次 CD**。
  它的 effect 0（aura 108 / misc 34 = AoE 上限 %）模块暂不驱动。
- 所有载体行的 `EquippedItemClass = -1`、`EquippedItemSubClassMask = 0`，否则 aura 79 会在 `HasItemFitToSpellRequirements` 处被拦掉（挂了也零增伤）。
- 老存档（5 个槽值）读入时自动迁移：0 回血→2、1 目标→1、2 范围→9、3 冷却→8、4 攻速→5（近战攻速）。
- 客户端实际版面（`ArtifactUI.lua`）：中间只留三排 24 条词条（每排 8 格、格 56 / 间距 80 / 行距 64，x0=204，
  y 从 -150 起），**左栏保留 4×5 共 20 格能力转化**（近战/远程/法术/护甲 4 列、力量→精神 5 行，格 40、
  列距 = 行距 = 44，整块 y 从 -156 到 -372，列头 "近战/远程/法术/护甲" 在 y=-136），右侧是 advframe 竖框放「宠物+1」「镜像飞升」
  两个功能位；中间的 12 格天赋树节点与连线已整套删除。格子上 `0/5` 进度 + ，左键升 1 级、右键退 1 级。
- 词条 70 点硬预算在服务端 `SetAffix` 里也卡一道（`ASC_AFFIX_POINTS`）：转化没点满时省下的点不能全砸到词条上。

---

## 二之二、已删除：12 个天赋节点

原来的「四角色 × 四轴 × 三格」共 12 格天赋树（每格 2 级、按本专精角色取一套）在 2026-12-10 整套删除：

- 服务端：`g_ClassSpecRoles` / `g_RoleEffects` / `g_NodeEffects[]`、`NodeIndex` / `NodeAt` / `NodeTotal`、
  全部 `Node*` getter、`ApplyRoot` / `RootNearby` / `BuildAtonementQueue` / `SweepTo`、
  `ConsumeShield` / `AddSuppShield` / `MaybeArmShield` / `ReflectTo`、
  `OnBlockHook` / `OnSpellCastHook` / `OnSpellHitHook` / `OnHealBeforeAbsorbHook` / `OnAuraAmountHook`、
  `UpdateNodes`（改名为 `Update`，只留转化刷新 + 专精同步 + 词条回法力）、`SetNode` / `NodeRank`、
  `Role` / `RoleName` / `RoleOfClassSpec` 全部移除；`AscCharState.Nodes` 字段也没了。
- 插件：天赋树建帧（`AscTree.nodes` / `AscTree.holder` / 连线贴图）、节点刷新循环、节点加点 `AscUpgrade`、
  退点 `RefundNode`、灰页判定 `PaintSpecGreying`、`ASCART~N~` 解析、`s.ranks` / `s.specRanks` 全部移除。
- 存档：`nodes` 列名沿用（免得 ALTER 表），现在只存 20 个能力转化值；
  老档 68 值（48 节点 + 20 转化）读入时取尾部 20 个，63 值（48 节点 + 旧版 15 格）按 `属性*4+类型` 迁移，
  48 值（只有节点）直接当转化全 0。花在节点上的老点数随节点一起作废，变成可用点数。
- 剩下的战斗钩子只有 `DealDamageHook`（词条「攻击回血」）一个。

---

## 三、安装

1. **建表**（characters 库）
   ```
   data/sql/db-characters/01_chars_mod_asc_artifact.sql
   ```

2. **配置**
   ```
   conf/asc_artifact.conf.dist  →  <server>/configs/modules/asc_artifact.conf
   ```

3. **编译**：`modules/mod-asc-artifact/` 已带 `CMakeLists.txt`，下次 CMake 会自动发现；
   加载器函数名是 `Addmod_asc_artifactScripts()`，与目录名对应，别改目录名。

4. **载体法术**：`18000001`–`18000026` 必须存在于服务端与客户端的 Spell.dbc（`18000013` 现为 aura 290 百分比暴击载体）。
   删掉 `mod-skill-att` 模块不会删 DBC 行，它们会保留 —— 但如果哪天重做过 Spell.dbc，这些行要补回来，
   否则对应词条会在日志里报 `carrier spell ... missing` 并静默失效（其他词条不受影响）。

---

## 四、命令

| 命令 | 权限 | 说明 |
|---|---|---|
| `.asc show` | 玩家 | 推一遍状态并显示等级/点数 |
| `.asc up <1-28>` | 玩家 | 花 1 点升某条词条（上限 5 / 校验剩余点数，无人物等级门槛） |
| `.asc ap <1-82>` | GM | 直接设神器等级 |
| `.asc addenergy <n>` | GM | 加能量并自动结算升级 |
| `.asc slot <1-28> <0-5>` | GM | 直接设某条词条等级（**1 = 技能目标**，2 = 攻击回血，28 = 每 10 秒回生命上限） |
| `.asc conv <格1-20> <0-10>` | GM | 直接设左栏某格能力转化的等级（占点数） |
| `.asc func <1-2> <0-1>` | GM | 直接设右侧功能位（1 = 宠物+1，2 = 镜像分身），1 = 花 1 点解锁 |
| `.asc reset` | GM | 清空能力转化、词条与两个功能位 |
| `.asc reload` | GM | 重读配置 |
| `.asc sync` | 玩家 | 向插件整包重推一次状态 |
| `.asc iconv <格1-20> <0-10>` | 玩家 | 插件点能力转化用，绝对等级，幂等 |
| `.asc ispec <1-4>` | 玩家 | 插件切专精用（镜像按它挑轮换表；与天赋专精不符会被拒） |
| `.asc islot <1-28> [0-5]` | 玩家 | 插件点词条用；带等级是绝对值，不带就 +1 |
| `.asc ifunc <1-2> <0-1>` | 玩家 | 插件点右侧功能位用，绝对值幂等；0 = 右键退点 |

---

## 四之二、客户端同步协议

**下行**（`SendSysMessage`，客户端在 `CHAT_MSG_SYSTEM` 里收）：

```
ASCART~H~<职业ID>~<神器等级>~<可用点数>~<已花点数>
ASCART~S~<词条号 1-24>~<等级>        ×24
ASCART~I~<当前专精 1-4>
ASCART~V~<20 个转化等级逗号分隔>
ASCART~F~<宠物+1 0/1>~<镜像分身 0/1>
ASCART~D~<护甲0-3>~<角色0-3>~<该甲 4 档满级值>   词条 4「受到伤害」分档（服务端按护甲/专精算，插件据此画四档）
ASCART~E~<本级能量>~<下一级所需>
ASCART~K~<能量>~<所需>~<等级>~<可用点>
ASCART~Z                            包结束
```

**上行**（插件 → 服务端）：**默认 whisper 自己**一条 `.asc xxx`（`AscSync.channelOk = false`），
客户端用 `ChatFrame_AddMessageEventFilter` 把这条 whisper 滤掉，聊天框里看不见。
AzerothCore 自带的 `AzerothCore\t` 插件命令通道在本服不生效（发出去要等 2 秒超时才回退），
所以只有在实测回包之后才把 `channelOk` 置真去走它。

`nodes` 列现在只存 20 个能力转化值（列名沿用，免得 ALTER 表）：新档 20 个值；老档 68 值取尾部 20 个，
63 值（48 节点 + 旧版 15 格）按 `下标 = 属性*4 + 类型` 映射到新的 20 格，48 值（只有节点）当转化全 0。
表结构这一层由 `data/sql/db-characters/04_chars_mod_asc_artifact_conv20.sql` 归一：
先把老行的 `nodes` 裁到尾部 20 个值，再改 `varchar(64)` + 20 个零的默认值，并把 `ap > 82` 的旧档压回 82。
`Asc.Spent` 汇转化 + 词条 + 两个功能位，和服务端 `Spent` 同口径。

**专精判定（2026-12-19 统一为游戏当前专精）**：CoA 定制职业没有经典 `character_talent` 数据，当前专精是
`core.ascension_active_spec` / 内存 ActiveSpec 里的 `ChrSpecs.dbc` SpecId（例如亡灵巫师 34 死亡 / 35 驱灵 / 36 霜寒）。
`TalentSpec(player)` 对定制职业直接取当前专精 SpecId，再按 `AscArtifactMgr.cpp` 的 `kArtifactSpecIndex`
换算成神器界面专精页序号 1..4（太阳祭司等页面顺序与 SpecId 行序不同的职业按界面顺序单独列出）。
客户端 `AscTraits.lua` 的专精名同时统一成 `ChrSpecs.dbc` 的 zhCN 名称（亡灵巫师：死亡 / 驱灵 / 霜寒），
天赋专精名与神器页显示名保持一致。经典职业仍按天赋投点最多的一系（`tabpage + 1`）判定。
**2026-12-19 起：神器进度按 (角色, 职业, 专精) 分档存**（表 `mod_asc_artifact_spec`）：
- 只有本角色当前职业 + 当前专精这一档会获得击杀能量（经验/等级）并允许加点；
  旧单行表 `mod_asc_artifact_char` 保留并镜像当前激活档，老存档首次登录自动迁入。
- 客户端面板翻别的专精页签只可查看：不发加点请求、顶部等级区替换成“仅可查看”提示；
  加点命令末尾附带当前页面 `[职业key] [专精序号]`，服务端再校验一次。
- 天赋改了（`PLAYER_TALENT_UPDATE`）后 `SyncSpec` 自动切到新专精自己的档位并整套重刷推送，
  面板收到推送后自动切回当前专精页。
- 能力转化 / 24 条词条 / 功能位全部随专精分档（各自独立，不再跨专精共用）。
天赋一点没投时视为专精未定：沿用最近一次激活的档位（没有则 1），不额外上锁。

**右键退点**：词条槽和能力转化格都支持右键退 1 级，立刻回 1 点。

**服务端还有一道硬校验**（改插件绕不过）：
- `SetSpec` 先算 `TalentSpec(player)`——定制职业取当前专精 SpecId 换算后的神器页序号，经典职业取各系天赋投点
  最大的 `tabpage + 1`；与请求的专精不符直接拒。管理员（`SEC_ADMINISTRATOR`）不受限。
- `iconv / islot / ifunc` 末尾可带 `[职业key] [专精]`：必须是本角色职业（`ChrClasses.dbc` ID 对照）
  且等于当前激活专精，否则拒绝并提示；旧客户端不带这两个参数时按当前激活档操作。
- `SyncSpec` 每 2 秒把 `state->Spec` 拉回天赋专精（GM 除外），换系即切换档位并推送。
- `SetAffix / SetConv / SetFunc / AddEnergy` 内部还会再用 `IsCurrentSpec()` 兜一道：
  天赋专精已变但还没同步时不接受加点，击杀经验也会先同步专精再加到新档。

---

## 五、验证「一次施法打多个目标」

1. 建表（跑 `01`→`04`，或直接让服务端启动时自动跑模块 SQL）、放配置、编译进服，登录。
2. `.asc ap 10` → 拿到 10 点。
3. `.asc slot 1 5`（1 = 技能目标）→ 满级，单发单体技能额外补 5 个目标（合计 6 个，
   要求目标在技能射程内、正面 ±45°、有视线）。
4. 拉 6 只以上小怪到身边（**10 码内**，`SearchChainTargets` 用默认弹跳距离），
   对最前面那只放火球：
   - 蓝条只掉一次
   - 冷却只走一次
   - 旁边 5 只同时掉血
5. 对照检查：`.asc slot 1 3` 时是 4 个目标，`.asc slot 1 0` 回到单体。
6. 其它词条手测：`.asc slot 2 5` 打怪应弹绿字回血（约 10%）；`.asc slot 24 5` 蓝量每 10 秒回 10%；`.asc slot 4 5` 承伤数字应减半。

---

## 六、已知边界

- **治疗 / 变形也会多目标**。载体 `SpellClassMask` 全 0，靠 `GlobalScript` 强制放行，
  等于对所有单体法术生效。要只限伤害技能，得在 `SpellInfo::IsAffectedBySpellMod`
  加判定 —— 那是改核心，本模块不做。
- **群攻技能范围**改的是 `SPELLMOD_RADIUS`，只对走 area 目标的法术有效；
  真·扩大半径仍受 `SpellRadius.dbc` 上限约束，超了不会无限放大。
- **和 `mod-skill-att` 不能同时开**：两边都用 18000001–18000005 这批载体 id，`ChangeAmount` 会互相覆盖
  （技能目标最严重，是两个 FLAT 相加）。启用本模块前先停用 skill-att。
- **切换职业/专精**：状态按 (角色, 职业, 专精) 分档存（2026-12-19 起）。转职后新职业从空档开始、旧职业档保留；
  切专精由天赋投点决定并自动切换档位，只有当前职业 + 当前专精那一档能获得经验与加点。
---

## 七、宠物镜像（宠物 +1，`AscPetEcho`）

实现位置：`src/AscPetEcho.h` / `src/AscPetEcho.cpp`（和神器系统同模块，勾在
`PlayerScript::OnPlayerUpdate` 上，不碰核心 `SetMinion` 的单宠逻辑）。

为什么不做「真的多一只宠物」：核心 `Unit::SetMinion` 只允许一只，第二只进来会把本体宠物
`Remove(PET_SAVE_NOT_IN_SLOT)`；客户端宠物框也只认一个 GUID。参考 Hordes of Azeroth 的做法，
用**普通 TempSummon 生物 + 自装 CreatureAI**克隆一只出来，完全不占宠物栏。

行为：

- **解锁条件**：右侧「宠物+1」功能位自己花 1 点（`AscArtifactMgr::FuncRank(guid, ASC_FUNC_PET_ECHO) == 1`；
  `funcs` 列第 1 个值）才召；右键退点归 0 就立刻清掉镜像。客户端 advframe 框里这一格左键加点、右键退点。
- 玩家有永久宠物且宠物活着 → 1 秒内自动在宠物身后 1.2 码召唤镜像
- 外观 / 等级 / 血量 / 攻击伤害 / 攻速 每 1 秒抄一次本体宠物（伤害按 `DamagePercent`）
- **技能**：把宠物「自动施放的技能」+「已学且启用的技能」合成一张表（`CollectPetSpells`），
  用和 `PetAI` 完全相同的方式施放：`new Spell(me, info, TRIGGERED_NONE)` → `CanAutoCast(目标)`
  → `me->AddSpellCooldown(id, 0, 0)` → `spell->prepare(&targets)`。负面技能打主人的目标，
  正面技能打自己；冷却记在镜像自己身上，所以每个技能和本体宠物互不影响
- **资源**：法力 / 怒气 / 集中 / 符文能量每秒和本体宠物对齐一次，耗蓝技能不会放两下就没蓝
- 跟随玩家（`MoveFollow`，2 码），玩家有当前目标就一起打，无目标就回身跟随
- 离玩家超过 60 码 `NearTeleportTo` 拉回；换宠 / 宠物死 / 换图 → 镜像消失，3 秒后重召
- 镜像**会被打死**（血量和本体宠物一样）：死了就当没找到，3 秒后自动重召一只新的

开关（`asc_artifact.conf`）：

```
AscArtifact.PetEcho.Enable          = 1     # 总开关
AscArtifact.PetEcho.DamagePercent   = 100   # 近战伤害按本体宠物百分比
AscArtifact.PetEcho.LifetimeSeconds = 60    # 单只镜像兜底寿命，续命靠管理器每秒 SetTimer
AscArtifact.PetEcho.Debug           = 0     # 1 = 聊天框打印 [回声] 技能 id 与施放结果
```

已知边界：

- 镜像**不是** `Pet` 对象，所以宠物框、宠物技能书、宠物天赋都不作用在它身上
- 宠物技能靠复读，宠物天赋加强过的技能数值不一定复制（客户端 tooltip 不显示镜像的技能）
- 召唤用的是本体宠物 entry，若该模板带 ScriptName，会被 `AIM_Initialize` 直接覆盖

## 玩家镜像分身（真 Player 版）

**老的 Creature 版玩家镜像（`AscPlayerEcho` / 190001「镜像幻影」）已整体删除**，
包括源码、`PetEcho.PlayerMirror.*` 配置段、`11_mod_asc_coa_mirror_creature.sql`。
现在只有一套：`AscPlayerBot`——无 socket 无头会话 + 核心 `Player::Create` 造出来的真 Player，
客户端看到的是蓝名玩家，装备/技能实时照抄主人。

宠物镜像 `AscPetEcho` 保持不变（宠物 +1 仍走它）。

**名字**：`BotDisplayName()` = 主人名字 + `幻影`（第二只 + `幻影二`），按 UTF-8 字符裁到 12 个。
名字只是 `CharacterCreateInfo` 里的一串字符串（`Player::Create` 内 `m_name = createInfo->Name`，
不做长度/合法性校验），不写 `characters` 表、不进 name 缓存，所以既能重名也不占用主人名字。

### 技能语义：`AscCoaClassify`（照搬 mod-playerbots 的 Classify）

CoA 的技能大量是脚本 / 自定义效果（DUMMY、`SPELL_EFFECT_112`……），只看 `Spell.dbc` 的效果字段
猜不出它是伤害、治疗、光环还是召唤，靠人工一个个试 21 个职业几百个技能不现实。

`src/AscCoaClassify.cpp` 直接把 mod-playerbots 的
`src/Ai/Class/Coa/CoaAiObjectContext.cpp` 里的 `AbilityKind` 位表、`Classify()` 和它的判据
（`IsAuraEffect` / `IsDamage` / `IsControlAura` / `IsAllyTarget` / `IsDefensiveAura` / `IsStance` /
`HidesCaster` / `PossessesTarget` / `DamageEndsControl` / `ShieldsEnemy` / `MovesCaster` /
`ForcesCasterForward`）搬了过来，规则一致，只加了按 spell id 的缓存。

分身挑技能的优先级因此变成「分类器说话 > 表里那个字母」：

| 分类结果 | 分身怎么用 |
| --- | --- |
| `RESURRECT` | **永不施放**（`Defibrillate 802175` 之类，以前每拍成功一次刷屏） |
| `HOSTILE` | 进攻（AOE 再叠 `AOE`，按 `AoeRadius` 判群） |
| `HEAL` / `GROUP_HEAL` / `HOT` | 治疗流程（血还厚就不浪费） |
| `DEFENSIVE` | 自身血少或正挨打才放；纯自愈治疗也算这类，不再空放 |
| `BUFF` | **长时（≥5 分钟）正面光环**才算增益，按持续时间进冷却 |
| `STANCE` | 不进战斗轮换（两个姿态会互相顶掉，永远来回切） |
| `CONTROL` 且一挨打就醒 | 从进攻里剔除（对已被集火的怪放只是给它喘息） |
| 让敌人免疫 / 放逐 | 从进攻里剔除（`ShieldsEnemy`） |
| 操控型召唤 / 魅惑 | 整条不算（分身开不了客户端载具） |
| `CK_NONE`（分类器没意见，如 effect 112 的自制自施增益） | 退回表里的 `O/B/H` 字母，走老流程 |
| 只有 proc 挂件、没有直接伤害 | 当增益挂一次，不当攻击技能无限重刷 |


下面这一段是删除前的设计记录，留作参考（其中「镜像只放技能不平砍」「CreatureAI」等口径已不适用）：

- 照抄玩家外观 / 名字（后缀"的幻影"）/ 血量 / 手上**武器**（`SetVirtualItem` 0/1/2 槽），
  站在玩家**左后方 45 度**（`FollowAngle = 2.35619` = 3π/4），右手边留给宠物镜像
- **解锁条件**：和宠物镜像同一套口径，「镜像分身」这一格自己花 1 点
  （`FuncRank(guid, ASC_FUNC_MIRROR) == 1`，`funcs` 列第 2 个值）才召；右键退点归 0 时已有分身直接清掉
- **会普攻**：`UpdateMelee` 只认「主人在打的怪 / 正在打自己的怪」铺 victim，近战距离内
  `DoMeleeAttackIfReady()`，技能全在 CD 时不再干站着
- 脱战只补 buff / 治疗，攻击类一律不放（`InFight()`：主人或镜像自己在战斗）；
  没目标回跟随位，读条期间不移动（移动会断法）
- 技能来源不是动作条，而是 **`mod_asc_coa_rotation`** 表——照 `mod-playerbots` 的
  `playerbots_coa_rotations.sql`（2544 行 / 71 专精）导进来，按 `(职业, 专精序号, 优先级)`
  扫，命中第一条能放的技能就放一条，冷却走镜像自己的 `GetRecoveryTime()`
- 条件式判定（这是"风暴使者攒静电才放大招"能成立的前提）：
  `can cast` / `buff missing::X` / `debuff missing::X` / `aura stacks::X,N` /
  `target has aura::X` / `medium aoe` / `light aoe` / 各种血量阈值 / `low mana` / `no pet`
- 神器**词条**会跟着镜像走：`AscArtifactMgr::SyncAffixCarriersTo()` 把光环型词条的载体
  按同样数值（`等级 × 每级 + 起始`）克隆到镜像身上（用玩家当施法者，`SetDuration(-1)`）。
  「技能目标 +1」也吃得到：`OnSpellBeforeEffects` 里除了玩家本人，还会认「玩家镜像分身」
  （带 `SPELL_AURA_CLONE_CASTER` 45204 的 TempSummon，主人即玩家），拿主人的词条等级补目标，
  补位施法用 `caster->CastSpell`，生物与玩家通用。
  搬不了的 2 条：1 攻击回血、23 每 10 秒回法力（纯 C++，按玩家 guid 查表，分身不复制）。
  另外 2 条不靠光环：7 冷却时间、8 群攻技能范围——Creature 版是 `AscPlayerEchoAI::Cool()/AoeRadius()`
  自己按等级缩放的，新版分身尚未接管这两条（要做的话在 `AscPlayerBot` 里按同样公式实现）。
  左栏能力转化走 `Player::ApplySpellPowerBonus` 一类玩家专属接口，同样没跟。
- **主人跑远了**（同一张图的传送 / 炉石 / 法师传送 / GM 传送）：距离超过拴绳 3 倍（≥80 码）
  就直接 `NearTeleportTo` 挪到主人身边，战斗中也不等；跨图另外走 `RejoinMap` 直接搬
- **等级跟随**（`SyncLevel`，每拍比对 `GetLevel()`）：`SetLevel(lv, true)`。
  第二个参数传 `false` 会走 `Unit::SetLevel` 里那句 `_changesMask.UnsetBit(UNIT_FIELD_LEVEL)`，
  把等级字段的变更位抹掉——服务端是新等级，客户端永远显示旧的。之后补
  `InitStatsForLevel(true)`（按 DBC 重算基础属性/血量法力基数/武器技能）、`InitTalentForLevel()`、
  `UpdateAllStats()`，并 `ForceValuesUpdateAtIndex(UNIT_FIELD_LEVEL)` 双保险。
  `UseGiveLevel=1` 时改走核心 `Player::GiveLevel`（它自己会 `SetLevel(level)` + 发 `LevelUpInfo`，
  但会顺带发等级奖励邮件/成就，假 guid 没有角色记录，不建议）。
- **攻击技能只听技能栏**（`AscArtifact.MirrorBot.BarOnly`，默认 1）：每 2 秒把主人动作条
  下面一排 `BarSlots`（默认 12，即按键 1~12，index 0..11）里的**法术类**按键抄进 `BotSlot::BarSpells`；
  轮换表扫到非 buff/治疗/防御的技能时（**含建造·召唤·图腾**，分类器常判不出语义、只能落回
  表里的 `B`），不在这排里就跳过。表里没有、但主人拖进栏的技能另有一轮「补漏」——
  合成一条 `ROT_TRIG_CASTABLE` 的规则交给 `CastRule`（冷却/射程照旧），按语义分派：
  **治疗→主人（血 < `HealThreshold`）→再自己；增益→自己（给盟友的退给主人）；
  防御→挨打时自己；攻击→当前目标**。`effect 112` 这类分类器没意见、`spellmeta` 也没标
  攻击的自施法增益（如 `653242 Magic Augmentation`）走 `ck==0 && !SpellLooksLikeAttack`
  兜底，不再被当杂项丢掉。**白名单只管攻击技能和召唤·建造**；buff、治疗（主人和自己）、
  自身防御**不受动作条限制**，仍按表自动放；
  动作条是空的则退回老行为（免得拖空了站着不打）。这是把「21 个职业逐个试技能」
  换成「玩家自己摆的技能栏就是白名单」。
- **召唤类去重**：`SummonEntryOf()` 取效果 28/56 的 creature entry，场上已经有一只
  （`FindNearestCreature` 40 码内、归属是分身或主人）就不再造——发条助手 / 炮台这类
  「直到被解散」「同时只能有 1 座」的技能以前冷却一到就再摆一个
- 加血类技能给玩家，纯治疗技能（`SPELL_EFFECT_HEAL*`）在玩家血 > `HealThreshold` 时跳过
- 镜像带 `UNIT_FLAG_PLAYER_CONTROLLED`，但**必须摘掉** `IMMUNE_TO_NPC`——加上它核心
  `Unit::_IsValidAttackTarget()` 会把镜像的法术一律判 `SPELL_FAILED_BAD_TARGETS(12)`

### 坐骑与飞行点（`MountFollow` / `TaxiFollow`）

- **坐骑**（`SyncOwnerMount`，`MountSyncMs` 默认 500ms 一拍）：直接比对双方 `SPELL_AURA_MOUNTED`
  的法术 id，状态驱动，主人换马/下马、分身复活掉光环都会自愈。分身不复制骑术，0 骑术
  `CastRidingMount` 只能给出最低档速度，所以照抄主人 `MOD_INCREASE_MOUNTED(_FLIGHT)_SPEED`
  两条光环的 `amount`（逐条配对 `ChangeAmount`）。
  **进战斗先下马**：`Spell::CheckCast` 对 `IsMounted()` 的施法者直接返回
  `SPELL_FAILED_NOT_MOUNTED`，带着坐骑光环的分身一个技能都放不出来。
- **飞行点**（`SyncOwnerTaxi`）：主人 `IsInFlight()` 时接管整条链路——把主人 `m_taxi` 的
  目的地链抄给分身、`Player::Mount(owner->GetMountID())` 套同一只狮鹫外观、再
  `MoveTaxiFlight()` 挂同一条 spline（不走 `ActivateTaxiPathTo` / `SendDoFlight`，那两条要发
  包、查飞行点、扣钱）。起飞时把**完整链**备份进 `TaxiFullPath`，因为飞行中 `m_taxi` 会被
  `DoUpdate` 逐步缩短。
- **跨图续飞**（`ContinueBotCrossMapTaxi`）：无头分身永远等不到客户端那个触发
  `TeleportTo(..., TELE_TO_NOT_LEAVE_TAXI)` 的移动包，所以它会停在旧图最后一个节点上。
  这里 `SetCurrentNodeAfterTeleport()` 把 `i_currentNode` 推到新图首个节点（**必须自己核对
  `node->mapid`，那个函数找不到跨图节点时什么都不做且返回 void**），`SkipCurrentNode()` 后
  用备份的完整链重建 spline，`MoveTaxiFlight(pathId, startNode)` 续飞。
- **落地**：主人落地那一拍收掉飞行状态 + `Dismount()` + 归位；`CleanupBotLanding` 负责清掉
  无客户端时残留的 `MOVEMENTFLAG_FLYING` / `DISABLE_GRAVITY`，以及下狮鹫后"站在飞行点上方
  几码"的静立悬空（2 秒一次查地面，落地后 120 秒内室内也判）。
- **跨图搬不动**（脚本私有实例）：`RejoinMap` 失败会像主循环一样拆掉分身、3 秒后重建，
  不然分身会永远留在旧图空转。

### 数据库（三份 SQL，都在 world 库，模块自带）

| 文件 | 内容 |
| ---- | ---- |
| `data/sql/db-world/10_mod_asc_coa_rotation.sql` | `mod_asc_coa_rotation`（2562 行轮换数据，`action` 已按语义表重标） |
| `data/sql/db-world/12_mod_asc_coa_spellmeta.sql` | `mod_asc_coa_spellmeta`（1026 条技能语义：类别 + 落点，由 `Spell.dbc` 生成） |
| `data/sql/db-world/13_mod_asc_coa_rotation_extra.sql` | 轮换表补行（`INSERT IGNORE`，幂等）：`653242 魔法增幅` 补到 spec1/2、`500556 碎片射击`/`805651 扳手重击`/`502512 粘土炸弹` 补进三个专精 |

`mod_asc_coa_spellmeta` 是**自动生成**的，别手改：它把每个技能的 `Effect_1..3` 和 `ImplicitTargetA/B`
翻成「attack/heal/summon/buff」+「S 自己 / A 盟友 / E 敌方」。轮换表里的 `action` 就是按它推出来的：

```
落点 E            -> O（打目标，含敌方减益）
类别 heal          -> H
其余（自身/盟友 buff、召唤、建造） -> B
```

手工导入（服务器停着也能导，两张表顺序无所谓，但要都导）：

```
mysql -uroot -p acore_world < data\sql\db-world\10_mod_asc_coa_rotation.sql
mysql -uroot -p acore_world < data\sql\db-world\12_mod_asc_coa_spellmeta.sql
mysql -uroot -p acore_world < data\sql\db-world\13_mod_asc_coa_rotation_extra.sql
```

以后要修某个技能放不出来，先查语义表里它是 `kind/target_kind` 什么，再看日志里的
`核心拒绝 ... SpellCastResult=N`，不用再按 tooltip 猜。

### 配置

```
AscArtifact.PetEcho.FollowAngle = -1.5708  # 宠物镜像：右手边；站反了改成 +1.5708
```

### 已知边界

- 轮换表的数据是**英文法术名 + 注释里的 ID**，本服 `Spell.dbc` 是中文名，没法按名字反查，
  所以表里存的是 id；有 5 个"攒层光环名"（`Scattered Stars` / `Felfury` / `Thirst` / `Insanity` / `Spirit`）
  在注释里没有 ID，引用它们的 10 条规则按"条件永不成立"处理（不报错，只是不触发）
- `cure party`(7) / `lose aggro`(14) / `enemy out of melee`(1) 这几类条件镜像场景判断不了，加载时直接跳过
- `tinker` 的 `tinker-nc` 是非战斗策略（2 行），不属于任何专精，没有导入
- 镜像只放技能不平砍，所以 `DamageModifier` / 武器伤害对它没意义；法术伤害按核心的生物施法公式算，
  不吃玩家的法术强度（想加强可以在表里换更狠的技能，或后续再加个 caster 属性同步）
- 镜像外观走的是**原版法师镜像那条路**：镜像身上挂一个 `SPELL_AURA_CLONE_CASTER` 光环
  （法术 `45204`「複製我!」，施法者 = 玩家），客户端看到带 `UNIT_FLAG2_MIRROR_IMAGE` 的生物会发
  `CMSG_GET_MIRRORIMAGE_DATA`，服务端回玩家的种族/性别/职业/肤色/发型 + 12 个装备部位外观 id，
  客户端据此把它渲染成玩家本人（含装备），半透明。只 `SetDisplayId` 得到的是默认人形皮，缺贴图还会变白
- `MirrorImageLook=0` 时不挂这个光环，就是"照抄 displayId 的普通实体"，也就没有装备外观
- 名字不能按玩家改：客户端的怪物名字是按 entry 缓存的（`CMSG_CREATURE_QUERY` → 模板名），
  所以 `SetName("X的幻影")` 只影响服务端，客户端显示的是 `creature_template` 里的名字（现在填的是"幻影"）
- 轮换表里收的是该专精**全部**技能，玩家没学的不会放：施法前过 `Player::HasSpellOrTwin()`；
  成功放一次后按技能自己的 `StartRecoveryTime` 走公共冷却，不会 250ms 连放
- **出手优先级（两段式）**：第一遍只放 buff / 治疗 / DBC 里**真有冷却**的技能；`GetRecoveryTime()==0`
  的填充技能（放电 807254 这类）先攒着，第一遍一个都放不出来时才从里面**随机挑一个**——
  以前是"表里第一条能放的"，于是 0 冷却技能吃掉每个 GCD，看着就是"一直反复放这个近身技能"
- **射程自查**：出手前除 40 码总闸外，再按技能自己的 `GetMaxRange(false)` 卡一次，
  近身技能（5 码）在远处不放，免得白占 GCD 还空放
- **会普攻**（`UpdateMelee`）：只认「主人在打的怪」和「正在打分身自己的怪」，`me->Attack()` 铺好 victim 后
  每 tick 走 `DoMeleeAttackIfReady()`；拿近战武器时不在近战距离就 `MoveChase` 贴上去。
  以前是"绝不普攻"，一圈技能全进 CD 就站着干等（日志里「卡住 5939ms」）
- **「需要近战武器」的主动技能现在放得出来**（`EquipRequirementOk`）：核心 `Spell::CheckItems()` 第一句
  `Player* player = m_caster->ToPlayer(); if (!player) return SPELL_CAST_OK;` —— 生物施法者根本不校验装备，
  镜像本来就能放；以前是模块自己三个过检点一刀切 `EquippedItemClass >= 0`，把出生自带的「切断 500904」全挡了。
  现在按**主人身上真实装备的武器**放行：主手 / 副手 / 远程三个槽，任一槽的武器子类落在
  `EquippedItemSubClassMask` 里就放。近战技能看主手，枪械技能看远程槽（修补匠碎片射击 500549
  `Mask=8` = bit3 枪，以前被"只认近战武器"那条挡死，日志里一直"条件不满足"）
- **按武器分近战/法系**（`MeleeWeaponEquipped`）：斧/双手斧/锤/双手锤/剑/双手剑/长柄/枪矛/拳套 → 贴脸砍；
  法杖、魔杖、弓枪弩、投掷 → 不上去。**匕首要结合副手判**：副手也是武器（双匕首贼）算近战，
  副手是法系副手（HOLDABLE / 护甲 / 杂项）或主手是法杖算远程——法系拿匕首是常态，光看主手会误判
- **走位（`Position`）**：距离口径照抄 `mod-playerbots` 的默认值（`AiPlayerbot.MeleeDistance` 0.75 /
  `SpellDistance` 28.5 / `FollowDistance` 1.5），只借数不引依赖。近战专精贴 0.75 码；
  远程专精保持 28.5 码、目标进 12 码就 `MoveFleeing` 后撤（边退边放）；主人同时被 2 个以上怪打时先回身边；
  没目标回跟随位（左后 45°、conf 的 FollowDist）。以前是"永远站在主人左后 45° 当炮塔"
- **近战贴脸**（`Approach` 已并入 `Position`）：目标在射程外不再原地等 CD
- **专精判定**：本服低等级角色常常还没点天赋，`TalentSpec()` 返回 0、兜底成"专精 1"，于是拿专精 1 的表
  去轮换，几乎全空（11 级风暴使者实测：专精1 会 1 条 / 专精2 会 4 条 / 专精3 会 9 条）。现在改成
  **"哪套专精表里他会的东西最多就是哪个专精"**，每 5 秒重算，切换时聊天框报一次
- **施法来源三层（从高到低）**：
  1. **动作条**（`Player::GetActionButton` ← `character_action` 表，登录时按当前专精加载）：玩家自己拖到技能栏上的法术，
     就是他"看得见、真在用"的那几个，最干净；
  2. **专精轮换表**（`mod_asc_coa_rotation`，buff/治疗/条件式优先级；低等级时表里多是满级 id，命中少是正常的）；
  3. **法术书兜底**：DBC 有伤害数值、或本职业任意专精表里动作标成进攻（`'O'`）的技能。
  被动、需要装备的（魔杖射击/枪械）一律不要
- **职业资源同步（镜像 = 生物，得手动喂资源）**：
  - `SyncMirrorPower()` 每秒把所有 power 的值/上限从玩家抄到镜像（`MAX_POWERS` 全扫，与玩家一致：满法力/满怒气…）；
  - `CloneOwnerAura()` 按技能要求克隆 `CasterAuraSpell` 那条资源/姿态光环（连层数、`SetDuration(-1)`），
    用玩家当施法者 `AddAura`，脚本里 `GetCaster()` 判断也不会错；`ExcludeCasterAuraSpell` 则从镜像身上移除。
  这一层是 `check=22 SPELL_FAILED_CASTER_AURASTATE` 的正解（电刑/气爆这类要资源光环才放得出）
- **职业资源真的会拦，而且是镜像自己攒**：核心的 `AscensionResourceService::CheckCast()` 第一句就是
  `if (!spell->GetCaster()->ToPlayer()) return;`，镜像这种生物永远不会被核心校验；
  而我们施法又用 `TRIGGERED_FULL_MASK` 跳过 CheckCast，于是"静电不够也能放气爆"。
  模块里按核心 `ResourceCostRules` / `ResourceGainRules` / `ResourceThresholdRules` 原样抄进
  `src/AscCoaResourceData.h`（76 条费用 + 75 条生成 + 6 条门槛，只保留 14/16/22/24 四个职业）：
  - 镜像从 0 层开始**自己攒**：放 `Cast` 类生成技能就给，命中敌对目标类按"首次/每次"给，
    暴击 / DoT 每跳 / 格挡镜像判断不了，宁可不给；
  - 层数跨过 10/20/25/40/50 时自动上/摘门槛光环（`706668/681016/681126/573249/707050`，
    气爆 801839、召唤闪电 501388/500040、召唤风暴 800227 的 `CasterAuraSpell` 就是 `707050`）；
  - 放之前查表，**只查第二资源**（`ClassResourceSpell()` 认的那一条，如 静电 803102 / 邪能怒火 800058 /
    回声碎片 804455 / 余烬 807533 / 恶魔之火），层数不够直接跳过并打一行
    `资源不够：要 50 层 803102，现在 32 层，跳过`；规则挂的是别的资源（第一资源、怒气这种 power）一律放行
  - 真放出去了才扣（`Fixed` 扣定量、`All` 清空、`None` 只要求不扣），**也只扣第二资源**，扣完再把门槛光环摘掉
- **第一资源不管**：第一资源（怒气/法力/能量这些）既不查够不够、也不记账，`SyncMirrorPower()` 里直接按上限填满；
  会"卡技能/扣层"的只有第二资源（静电 803102、恶魔之火这类光环）。`ClassResourceSpell()` 表里没登记的职业，
  从它自己的费用/生成规则里反推（24 同时有 807389 和 807533，取 807533 当第二资源）
- `TRIGGERED_FULL_MASK` 里带 `IGNORE_POWER_AND_REAGENT_COST`，所以第一资源的当前值就算不满，核心也不校验也不扣
- **过检失败时"跳过 CheckCast"而不是 `CastSpell(..., true)`**：后者把失败施法当成功（聊天框刷一行、
  怪一点血不掉，之前反复看到的 `强制施放 Conjure Storm` 就是这个）。现在 `CheckPetCast` 不过时，
  重新构造 `Spell` 并**给全目标**（单位目标 + 需要时补 `DEST_LOCATION` 落地坐标），直接 `prepare()`
  —— `prepare` 内部不会再跑 CheckCast，效果照常执行。实测失败码：`12 = BAD_TARGETS`（目标校验太严，地面技能尤其明显）
- **只放"真会 + 真能打"的技能**：`Player::HasSpell()` 严格判定（不用 `HasSpellOrTwin`，它会把双生/同名同胞算成"会"，
  导致放出玩家没学过的满级档）；`SpellLooksLikeAttack()` 挡掉表里被误标成进攻的杂项技能
  （`Conjure Thunder Ale` 造物品、`Call of the Storm` 纯光环 —— 放出去零伤害还会一直重复）
- **自学"这技能没用"**：同一技能连放 5 次、期间目标血量一点没掉，就停用 60 秒，让位给别的技能
  （本服不少技能是脚本 dummy / 仅对玩家生效，靠这个兜住）
- **buff 落点学习**：没学过落点时一律先给镜像自己放（`TargetA = 21 TARGET_UNIT_TARGET_ALLY` 的增益
  核心也认"自己"，`_IsValidAssistTarget` 里 `this == target` 直接放行）；放完用"施法前后的光环快照"
  做差集，把实际挂上的 id 记进缓存（本服 buff 的光环 id 经常不是规则 id，比如 `风暴召唤` 578311）；
  差集为空就先换主人再试一次，两边都试过还是没有就拉黑，以后不再重放
  （否则表现就是"这个 buff 才一会又在放"）
- **buff 缺不缺按落点判**：`buff missing` 以前要求"主人和镜像身上都没有"才补，玩家自己顶着 buff 时
  镜像就永远不给自己上（「第一分身会给自己上BUFF，第二没有」）；现在只看这条 buff 的落点
  （默认镜像自己，`_buffSide` 学过就按学过的）身上有没有，脱战也照常补
- **脱战不主动出手**：`InFight()` = 镜像自己或主人任一方在战斗。不在战斗时动作条
  （`CastActionBar`）、法术书兜底（`CastOwnSpellbook`）、轮换里的进攻条（`ROT_USE_OFFENSE`）全部跳过
  —— 否则 `801002「释放瘟疫」` 这种 AoE 嚎叫在脱战时放出来，会把附近一圈怪全拉过来；buff / 治疗不受影响
- **换装备外观实时刷新**：客户端只在第一次看到这只生物带 `SPELL_AURA_CLONE_CASTER` 时发一次
  `CMSG_GET_MIRRORIMAGE_DATA`，之后按 guid 缓存（摘挂光环它也不再问，所以只有武器会跟着换）。
  现在外观签名（`MirrorLookSignature`）一变，模块直接按核心 `HandleMirrorImageDataRequest` 的同一份
  布局推一份 `SMSG_MIRRORIMAGE_DATA` 给周围玩家（`SendMirrorImageData`），换裤子/换衣服当场换皮
- 纯近战职业法术书里没有伤害法术时，镜像靠 `UpdateMelee` 的普攻 + `Position` 贴脸顶上

## 镜像分身（迁移：真 Player 版）

Creature 版分身遇到的根：技能选择靠表驱动、多资源职业一个个补阈值、走位要自己写、
外观要拼 45204 + 虚拟武器 + 手推镜像包。这些在「换成真 Player」之后大半都不需要了。

**造人链路**（`AscPlayerBot.cpp`，照 mod-playerbots 的思路但不抄它的登录链路）：

```
new WorldSession(假账号, "", 0, nullptr, SEC_PLAYER, ..., is_bot=true)   // 无 socket 无头会话
new Player(session); session->SetPlayer(bot); bot->GetMotionMaster()->Initialize();
bot->Create(sObjectMgr->GetGenerator<HighGuid::Player>().Generate(), &CharacterCreateInfo)  // 核心造人，不落库
bot->GiveLevel(主人等级)      // 属性 / 天赋点 / 技能最高阶
抄主人技能书 + 主副手/远程/护甲 11 槽          // learnSpell / StoreNewItemInBestSlots
bot->SetMap(主人的 map) -> Relocate -> map->AddPlayerToMap(bot)
```

要点：

- **不写库**：`Player::Create` 只在内存里造，不插 `characters`；`GiveLevel` 只在有
  `mail_level_reward` 时才发邮件，成就落库对 `session->IsBot()` 的会话已被核心屏蔽
- **名字**：`sCharacterCache->AddCharacterCacheEntry` 往内存缓存灌一条，客户端的
  `CMSG_NAME_QUERY` 按 guid 就能查到；销毁时 `DeleteCharacterCacheEntry`
- **外观/装备天然实时**：真 Player 的装备在 `PLAYER_FIELD_INV_SLOT_*` 里，客户端看到的
  就是另一个玩家，不再需要 `SMSG_MIRRORIMAGE_DATA`、虚拟武器、换装重推
- **假账号 id** 走 `AscArtifact.MirrorBot.Account`（默认 0），会话析构只写一行
  `account online=0`，不碰真人账号

当前这一步只做骨架：造人、抄装备/技能书、跟随、主人打谁它砍谁（只普攻，不放技能）。
决策层（何时 buff / 图腾 / 治疗 / 该用哪个技能）是第 2 步。

调试命令（管理员）：

```
.asc botspawn 0      # 造第一只
.asc botspawn 1      # 造第二只
.asc botinfo         # 看状态
.asc botkill 0       # 销毁第一只
.asc botkillall      # 全销毁
```

**和客户端加点挂钩**（`AscArtifact.MirrorBot.RequireFunc`，默认 1）：

- 神器界面右侧「镜像分身」功能位是 1 点解锁的加点项，`Func[ASC_FUNC_MIRROR] == 1` 才允许造分身，
  没加点时 `.asc botspawn` 会直接被拒并提示原因
- 退点（插件右键 / `.asc ifunc 2 0` / `.asc func 2 0`）→ 下一次 `Player::Update` 就把已经在跑的分身
  `KillAll` 收回，并在聊天框播一句，`_slots` 里那条也清掉，不会再自动重建
- `RequireFunc = 1`（正常玩法）：**加点即自动出现**，退点即收回，`Enable` 不再参与判定
- `RequireFunc = 0`（GM 调试）：功能位不算门槛，这时才由 `Enable` 决定要不要自动召
- `.asc botkill` 手动销毁过的槽会记住"手动停用"，不会被自动补回来；再 `.asc botspawn` 就恢复
- **不施放复活类技能**：效果 18/94/109/113 一律跳过（Defibrillate 这类 `RecoveryTime=0` 又没有
  有效尸体目标，核心不判失败，以前会每拍成功一次刷屏）；分身自己死了 6 秒自动复活
- **不碰自己人**：主人或分身自己的宠物 / 图腾 / 召唤物一律不算合法目标（`OwnedByFriendly`）；
  群体技能（`AOE_*` 触发）额外检查落点圈里有没有主人的宠物，避免炸到自己人引发互殴
- **跨图**：主人过传送门 / 进副本 / 炉石 → 分身直接搬过去（`RejoinMap`：摘旧图 → Relocate →
  `ResetMap` → `SetMap(主人那张图)` → `AddPlayerToMap`），guid、装备、冷却全不变；只有搬不进去
  的（脚本私有实例等）才退回"拆掉重建"
- GM 调试想绕过门槛把 `RequireFunc` 改 0（改了要重启）

配置在 `conf/asc_artifact.conf.dist` 的 `AscArtifact.MirrorBot.*`，`Enable` 默认 0（先手动召验证）。
