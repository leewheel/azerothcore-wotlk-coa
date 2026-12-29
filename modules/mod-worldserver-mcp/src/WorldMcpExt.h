#ifndef WORLD_MCP_EXT_H
#define WORLD_MCP_EXT_H

#include "WorldMcpAuth.h"
#include "WorldMcpJson.h"

#include <cstdint>
#include <functional>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

//By leewheel 20261226 MCP 扩展工具定义与反馈/修复共享辅助接口
//End By leewheel
namespace WorldMcp
{
    struct McpToolError : std::runtime_error
    {
        explicit McpToolError(std::string const& message) : std::runtime_error(message) { }
    };

    struct ExtToolDef
    {
        std::string name;
        std::string description;
        Json schema;
        std::function<Json(Json const&, Caller const&)> handler;
    };

    struct TicketInfo
    {
        uint64_t id = 0;
        std::string uuid;
        uint32_t charGuid = 0;
        std::string playerName;
        uint32_t accountId = 0;
        std::string category;
        std::string state;
        std::string fixTiming;
        std::string waitingGuids;
        std::string leaseOwner;
        uint64_t leaseExpiresAt = 0;
        uint32_t claimAttempts = 0;
        uint64_t canonicalId = 0;
        std::string contextJson;
        uint32_t createdAt = 0;
    };

    // 共享实现（位于 WorldMcpFeedbackTools.cpp）
    Json ParseToolSchema(char const* text);
    void RequireAssistantWriteAllowed();
    bool LoadTicketInfo(uint64_t id, TicketInfo& out);
    void RequireLeaseOwner(TicketInfo const& t, Caller const& caller);
    void InsertTicketEvent(uint64_t ticketId, std::string const& actor, std::string const& eventType, std::string const& publicDetail, std::string const& internalDetail);
    uint64_t NowUnixSec();
    std::vector<uint32_t> ReadUIntArray(Json const& args, char const* key, size_t maxCount);

    struct TicketTargets
    {
        std::unordered_set<uint32_t> allowedItems;
        std::unordered_map<uint32_t, uint32_t> requiredCountByItem;
        std::vector<uint32_t> relatedQuestIds;
    };

    TicketTargets ParseTicketTargets(std::string const& contextJson);
    bool IsCharOnlineOnWorld(uint32_t charGuid, std::string& error, uint32_t timeoutMs = 5000);

    std::vector<ExtToolDef> BuildFeedbackTools();
    std::vector<ExtToolDef> BuildDiagnoseTools();
    std::vector<ExtToolDef> BuildRepairExecTools();
    std::vector<ExtToolDef> BuildRepairTools();
    std::vector<ExtToolDef> BuildExtTools();
}

#endif
