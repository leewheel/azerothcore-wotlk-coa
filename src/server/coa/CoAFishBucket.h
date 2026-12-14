/*
 * Copyright 2026 Leewheel
 *
 * 鱼桶（自动钓鱼收纳容器）对外接口
 * By leewheel 2026年12月13日
 *
 * 只暴露自动钓鱼那边需要的两件事：
 *   1. 这个玩家的鱼桶是否可用（学会钓鱼才有）
 *   2. 把一次自动钓鱼的渔获塞进鱼桶
 * 手动钓鱼不经过这里，玩家也没有任何"把物品放进鱼桶"的入口。
 */
#ifndef COA_FISH_BUCKET_H
#define COA_FISH_BUCKET_H

#include "Define.h"

class Player;

namespace CoAFishBucket
{
    // creature_template entry：生产库 7~18 为空段，取 18
    constexpr uint32 CreatureEntry = 18;
    // 格子总数
    constexpr uint16 MaxSlots = 2000;

    // 是否已具备鱼桶（学过钓鱼技能 356 或任一钓鱼法术）
    bool IsUnlocked(Player* player);

    // 自动钓鱼渔获入桶：把 count 个 itemEntry 写进鱼桶，实际写入数量回填 stored。
    // 整堆能放下才写，放不下一个都不写；返回 false 时由调用方让渔获进背包。
    bool TryStoreCatch(Player* player, uint32 itemEntry, uint32 count, uint32& stored);

    // 在玩家身旁召唤鱼桶（自动钓鱼开启时调用；玩家手动召唤也走这里）
    // openWindow = true 时召唤完直接打开鱼桶界面；自动钓鱼内部召唤传 false，避免打断钓鱼。
    // 鱼桶固定原地不动，玩家离开超过 100 码自动消失。
    void SummonNear(Player* player, bool openWindow = true);

    // 自动钓鱼停止时撤掉鱼桶（若没人在用）
    void Despawn(Player* player);

    // 自动钓鱼运行期间调用：身边没有鱼桶就补一个，保证它一直在
    void EnsureSummon(Player* player);

    // ---------- 客户端工具条（鱼桶 + 自动钓鱼共用，By leewheel 2026-12-14） ----------

    // 下发/刷新工具条：两个图标在同一个可拖动框架里，位置读角色库 coa_fish_tray
    void PushTray(Player* player);

    // 自动钓鱼开关状态同步给工具条（点亮/熄灭那个图标）
    void SendAutoFishState(Player* player, bool active);

    // 自动钓鱼期间打开跟随：鱼桶被拉在玩家 2 码内，且不会因为走远而消失
    void SetFollowing(Player* player, bool following);
}
//End By leewheel

#endif
