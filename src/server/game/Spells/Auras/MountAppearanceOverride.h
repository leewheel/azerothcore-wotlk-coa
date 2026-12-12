/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#ifndef MOUNT_APPEARANCE_OVERRIDE_H
#define MOUNT_APPEARANCE_OVERRIDE_H

#include "Define.h"
#include <atomic>

//By leewheel 20261212 坐骑幻化：玩家在幻化收藏里选中坐骑外观后，召唤出的坐骑要长成选中的样子。
// 和 MountDisplayFallback 一样用「模块安装解析器」的办法，避免核心直接依赖 coa 模块：
// 核心只问一句「这个玩家要哪个坐骑模型」，怎么查是 AscensionCompat 的事。
class Player;

namespace MountAppearanceOverride
{
using Resolver = uint32 (*)(Player const*);
inline std::atomic<Resolver> Owner{nullptr};

/// 返回玩家当前选中的坐骑外观显示 ID；0 表示没选（按坐骑自身模型显示）。
inline uint32 For(Player const* player)
{
    Resolver const resolver = Owner.load(std::memory_order_relaxed);
    return resolver ? resolver(player) : 0;
}
}

#endif
