#ifndef WORLD_MCP_ASSISTANT_H
#define WORLD_MCP_ASSISTANT_H

#include "WorldMcpJson.h"

#include <cstdint>
#include <string>

class Player;

//By leewheel 20261226 小助手玩家反馈：上下文采集、后台富化、指令与生命周期接口
//End By leewheel
namespace WorldMcp
{
    namespace Assistant
    {
        void Start();
        void Stop();
        void OnWorldUpdate(uint32_t diff);

        // 在游戏内玩家反馈入口（世界线程调用）：做纯内存快照并交给后台 worker 富化入库
        // allowBotTarget 仅管理员自检工具显式开启（默认 false，游戏内 .小助手 严格拒绝 bot 会话）
        bool SubmitFromPlayer(Player* player, std::string const& rawText, std::string const& source, bool allowBotTarget = false);

        // 供 MCP 管理员工具使用：不经过聊天指令入口，直接对指定在线角色采集快照走同一流水线
        // 通过 callbackResult（世界线程投递回来或直接填 shared_ptr）简化：返回是否受理
        bool SubmitForCharGuid(uint32_t charGuid, std::string const& text, std::string const& source, std::string& error);

        // 给玩家发送模块多语言消息（在线立即在世界线程发送，离线时按 stringId==0 处理跳过）
        void SendModuleMsgAsync(uint32_t charGuid, uint32_t stringId, uint64_t num1, std::string str1, uint64_t num2, std::string str2, int argMode);

        // 给玩家发送自定义中文文本通知：在线立即发（加 [小助手] 前缀由调用方决定），离线写入上线通知表
        void DeliverTextToPlayer(uint32_t charGuid, uint64_t ticketId, std::string text);

        uint32_t StateStringId(std::string const& state);
        std::string EscapeSql(std::string const& s);
        void RegisterAssistantScripts();
    }
}

#endif
