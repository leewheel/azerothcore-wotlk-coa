/*
 * mod-asc-artifact —— 宠物镜像（宠物 +1）
 *
 * 思路来自 Hordes of Azeroth 的「Call Pet 额外召唤 1 头野兽」：
 *   克隆体不是 Pet 对象，而是普通 TempSummon 生物 + 自装 CreatureAI。
 *   所以完全绕开 Unit::SetMinion 的单宠逻辑（那里新 guardian pet 进来会把旧宠物
 *   Remove(PET_SAVE_NOT_IN_SLOT)），也不会占用宠物栏 / 宠物条。
 *
 * 行为：
 *   - 玩家有永久宠物（Player::GetPet()）且宠物活着 -> 自动在宠物身后召唤一只镜像
 *   - 外观 / 等级 / 血量 / 攻击伤害 / 攻速 全部抄本体宠物（100%）
 *   - 宠物开着自动施放的技能，镜像按各自独立冷却复读一遍
 *   - 跟玩家走；玩家有当前目标就一起打；离得太远自动拉回
 *   - 宠物死亡 / 解散 / 换宠 / 换地图 -> 镜像消失，宠物回来后 3 秒重新召唤
 */

#ifndef _MOD_ASC_PET_ECHO_H_
#define _MOD_ASC_PET_ECHO_H_

#include "ObjectGuid.h"

#include <mutex>
#include <unordered_map>

class Player;
class Pet;
class Creature;

class AscPetEchoMgr
{
public:
    static AscPetEchoMgr* instance();

    void LoadConfig();
    void Update(Player* player, uint32 diff);
    void OnPlayerLogout(Player* player);

private:
    AscPetEchoMgr() = default;

    struct EchoState
    {
        ObjectGuid Echo;        // 镜像本体
        ObjectGuid Pet;         // 当前克隆的是哪只宠物（换宠时重建）
        uint32 SyncMs = 0;      // 下一次抄属性的倒计时
        uint32 RespawnMs = 0;   // 镜像丢了以后的等待
    };

    void UpdateState(Player* player, uint32 diff, EchoState& state);
    void SummonEcho(Player* player, Pet* pet, EchoState& state);
    void DropEcho(Player* player, EchoState& state);
    void SyncEcho(Pet* pet, Creature* echo);

    std::mutex _statesMutex;
    std::unordered_map<uint32, EchoState> _states;
    bool  _enabled = true;
    bool  _debug = false;
    float _damagePct = 100.0f;
    float _followAngle = -1.570796f;     // 镜像站主人右手边（原版宠物在左边）
    uint32 _lifetimeMs = 60000;
};

#define sAscPetEcho AscPetEchoMgr::instance()

#endif
