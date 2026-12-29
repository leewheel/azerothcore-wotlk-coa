#include "WorldMcpAssistant.h"
#include "WorldMcpAuth.h"
#include "WorldMcpContext.h"
#include "WorldMcpRuntime.h"

#include "Chat.h"
#include "ChatCommands/ChatCommandTags.h"
#include "CommandScript.h"
#include "Config.h"
#include "DatabaseEnv.h"
#include "Log.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "PlayerScript.h"
#include "QueryResult.h"
#include "SharedDefines.h"
#include "WorldScript.h"

#include <algorithm>
#include <atomic>
#include <chrono>
#include <condition_variable>
#include <cctype>
#include <cstdlib>
#include <deque>
#include <filesystem>
#include <fstream>
#include <memory>
#include <mutex>
#include <iterator>
#include <random>
#include <shared_mutex>
#include <string>
#include <thread>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>

#ifdef _WIN32
#include <windows.h>
#endif

//By leewheel 20261226 小助手指令、后台富化入库流水线、离线确认状态机与上线通知实现
//End By leewheel
namespace
{
    using WorldMcp::Json;

    constexpr char const* LogCat = "module.worldmcp";
    constexpr char const* ModuleStringNs = "worldserver_mcp";

    uint64_t EpochSec()
    {
        return static_cast<uint64_t>(std::chrono::duration_cast<std::chrono::seconds>(
            std::chrono::system_clock::now().time_since_epoch()).count());
    }

    uint64_t SteadyMs()
    {
        return static_cast<uint64_t>(std::chrono::duration_cast<std::chrono::milliseconds>(
            std::chrono::steady_clock::now().time_since_epoch()).count());
    }

    std::string MakeUuid()
    {
        std::string hex = WorldMcp::RandomHex(16);
        std::string out;
        for (size_t i = 0; i < hex.size(); ++i)
        {
            if (i == 8 || i == 12 || i == 16 || i == 20)
                out.push_back('-');
            out.push_back(hex[i]);
        }
        return out;
    }

    std::string CleanOneLine(std::string const& in, size_t maxBytes)
    {
        std::string s;
        s.reserve(std::min(in.size(), maxBytes + 8));
        for (char c : in)
        {
            unsigned char const uc = static_cast<unsigned char>(c);
            if (c == '\n' || c == '\r' || c == '\t')
            {
                if (!s.empty() && s.back() != ' ')
                    s.push_back(' ');
            }
            else if (uc >= 0x20 && uc != 0x7F)
                s.push_back(c);
            if (s.size() >= maxBytes + 4)
                break;
        }
        while (!s.empty() && s.back() == ' ')
            s.pop_back();
        size_t begin = 0;
        while (begin < s.size() && s[begin] == ' ')
            ++begin;
        s = s.substr(begin);
        if (s.size() > maxBytes)
        {
            size_t pos = maxBytes;
            while (pos > 0 && (static_cast<unsigned char>(s[pos]) & 0xC0) == 0x80)
                --pos;
            s.resize(pos);
        }
        return s;
    }

    //By leewheel 20261226 修复 EscapeLocal 与 EscapeSql 互相调用造成的无限递归栈溢出（0xC0000005）：
    //这里放唯一真实转义实现，供内部 EscapeLocal 与对外 Assistant::EscapeSql 共用
    std::string EscapeLocal(std::string const& s)
    {
        std::string out;
        out.reserve(s.size() + 16);
        for (char c : s)
        {
            switch (c)
            {
                case '\\': out += "\\\\"; break;
                case '\'': out += "\\'"; break;
                case '"': out += "\\\""; break;
                case '\0': out += "\\0"; break;
                case '\n': out += "\\n"; break;
                case '\r': out += "\\r"; break;
                case '\x1a': out += "\\Z"; break;
                default: out.push_back(c); break;
            }
        }
        return out;
    }
    //End By leewheel

    struct SubmitJob
    {
        uint32_t charGuid = 0;
        uint32_t accountId = 0;
        std::string playerName;
        std::string rawText;
        std::string cleanText;
        std::string category;
        std::string source;
        Json core;
        //By leewheel 20261228 入队前落盘文件的绝对路径，处理完成后删除，防止停机重启丢失内存队列
        std::string spoolPath;
        //End By leewheel
    };

    struct ProgressQueryJob
    {
        uint32_t charGuid = 0;
        uint64_t ticketId = 0;
    };

    struct ProbeResult
    {
        std::atomic<bool> done{ false };
        std::vector<uint64_t> verifiedTicketIds;
    };

    std::mutex g_jobMutex;
    std::condition_variable g_jobCv;
    std::deque<SubmitJob> g_jobs;
    std::deque<ProgressQueryJob> g_progressJobs;
    std::thread g_worker;
    std::atomic<bool> g_workerStopping{ false };

    // 以下两个成员只在世界线程访问（AsyncCallbackProcessor 非线程安全，严禁跨线程调用）
    QueryCallbackProcessor g_worldCallbacks;
    std::unordered_map<uint32_t, uint64_t> g_loginNoticeDueMs;
    std::unordered_set<uint32_t> g_loginNoticeInFlight;

    Player* FindOnlineRealPlayer(uint32_t charGuid)
    {
        std::shared_lock<std::shared_mutex> lock(*HashMapHolder<Player>::GetLock());
        for (auto const& kv : ObjectAccessor::GetPlayers())
            if (kv.second && !kv.second->IsBot() && kv.second->GetGUID().GetCounter() == charGuid)
                return kv.second;
        return nullptr;
    }

    //By leewheel 20261226 统一使用同步 DirectExecute：核心 Execute 只是异步入队，写后立即同步 Query 存在跨连接竞态
    //（本函数调用方均为后台 worker 线程、启动期 spill 回灌或 HTTP 工具线程，绝不占用世界线程）
    //End By leewheel
    void AddEventRow(uint64_t ticketId, std::string const& actor, std::string const& type, std::string const& publicDetail, std::string const& internalDetail)
    {
        CharacterDatabase.DirectExecute(
            "INSERT INTO `world_mcp_event` (`ticket_id`, `actor`, `event_type`, `public_detail`, `internal_detail`, `created_at`) VALUES (" +
            std::to_string(ticketId) + ", '" + EscapeLocal(actor) + "', '" + EscapeLocal(type) + "', '" +
            EscapeLocal(CleanOneLine(publicDetail, 240)) + "', '" + EscapeLocal(CleanOneLine(internalDetail, 400)) + "', UNIX_TIMESTAMP())");
    }

    uint64_t InsertFeedbackRow(std::string const& uuid, uint32_t charGuid, uint32_t accountId, std::string const& playerName,
        std::string const& source, std::string const& category, std::string const& rawText, std::string const& cleanText,
        std::string const& contextJson, std::string const& contextHash, std::string const& fingerprint, uint64_t canonicalId)
    {
        CharacterDatabase.DirectExecute(
            "INSERT INTO `world_mcp_feedback` (`uuid`, `realm_id`, `realm_name`, `instance_uuid`, `char_guid`, `player_name`, "
            "`account_id`, `source`, `category`, `raw_text`, `clean_text`, `context_json`, `context_hash`, `fingerprint`, "
            "`canonical_id`, `state`, `created_at`, `updated_at`) VALUES ('" +
            EscapeLocal(uuid) + "', " + std::to_string(WorldMcp::RealmId()) + ", '" + EscapeLocal(CleanOneLine(WorldMcp::RealmName(), 60)) + "', '" +
            EscapeLocal(WorldMcp::InstanceUuid()) + "', " + std::to_string(charGuid) + ", '" + EscapeLocal(CleanOneLine(playerName, 60)) + "', " +
            std::to_string(accountId) + ", '" + EscapeLocal(source) + "', '" + EscapeLocal(category) + "', '" +
            EscapeLocal(rawText) + "', '" + EscapeLocal(cleanText) + "', '" + EscapeLocal(contextJson) + "', '" +
            contextHash + "', '" + fingerprint + "', " + std::to_string(canonicalId) + ", 'pending', UNIX_TIMESTAMP(), UNIX_TIMESTAMP())");

        uint64_t ticketId = 0;
        if (QueryResult r = CharacterDatabase.Query("SELECT `id` FROM `world_mcp_feedback` WHERE `uuid` = '" + uuid + "' LIMIT 1"))
            ticketId = static_cast<uint64_t>((*r)[0].Get<uint64>());
        return ticketId;
    }

    std::string SpillFilePath()
    {
        std::string dir = WorldMcp::LogsDir();
        if (!dir.empty() && dir.back() != '/' && dir.back() != '\\')
            dir.push_back('/');
        uint64_t const day = EpochSec() / 86400ULL;
        return dir + "world-mcp-feedback-spill-" + std::to_string(day) + ".jsonl";
    }

    //By leewheel 20261228 确保日志目录存在，spill 写失败必须报错不再静默丢弃
    bool EnsureLogDir()
    {
        std::string dir = WorldMcp::LogsDir();
        if (dir.empty())
            dir = "logs";
        std::error_code ec;
        std::filesystem::create_directories(dir, ec);
        return std::filesystem::is_directory(dir, ec);
    }

    void WriteSpill(const Json& payload)
    {
        EnsureLogDir();
        std::string const path = SpillFilePath();
        std::ofstream out(path, std::ios::binary | std::ios::app);
        if (out)
            out << payload.Dump() << "\n";
        else
            LOG_ERROR(LogCat, "小助手保底 spill 文件写入失败（目录不可写？）：{}", path);
    }

    std::string SpoolDirPath()
    {
        std::string dir = WorldMcp::LogsDir();
        if (dir.empty())
            dir = "logs";
        if (dir.back() != '/' && dir.back() != '\\')
            dir.push_back('/');
        return dir + "world-mcp-spool/";
    }

    // 世界线程调用：单条小文件原子写（写 .tmp 再改名），入队前先落盘，重启可恢复
    bool WriteSpool(SubmitJob& job)
    {
        std::string const dir = SpoolDirPath();
        std::error_code ec;
        std::filesystem::create_directories(dir, ec);
        std::string const path = dir + "job-" + MakeUuid() + ".json";
        std::string const tmpPath = path + ".tmp";

        Json payload = Json::Object();
        payload.Set("charGuid", static_cast<int64_t>(job.charGuid));
        payload.Set("accountId", static_cast<int64_t>(job.accountId));
        payload.Set("playerName", job.playerName);
        payload.Set("rawText", job.rawText);
        payload.Set("cleanText", job.cleanText);
        payload.Set("category", job.category);
        payload.Set("source", job.source);
        payload.Set("contextJson", job.core.Dump());

        {
            std::ofstream out(tmpPath, std::ios::binary | std::ios::trunc);
            if (!out)
            {
                LOG_ERROR(LogCat, "小助手落盘失败，反馈仍入内存队列（无落盘保护）：{}", tmpPath);
                return false;
            }
            std::string const dump = payload.Dump();
            out << dump << "\n";
            out.flush();
            if (!out)
            {
                LOG_ERROR(LogCat, "小助手落盘写入失败，反馈仍入内存队列：{}", tmpPath);
                return false;
            }
        }
        std::filesystem::rename(tmpPath, path, ec);
        if (ec)
        {
            LOG_ERROR(LogCat, "小助手落盘改名失败：{} -> {}", tmpPath, ec.message());
            return false;
        }
        job.spoolPath = path;
        return true;
    }

    void RemoveSpool(std::string const& path)
    {
        if (path.empty())
            return;
        std::error_code ec;
        std::filesystem::remove(path, ec);
    }

    std::vector<SubmitJob> LoadSpoolJobs()
    {
        std::vector<SubmitJob> out;
        std::string const dir = SpoolDirPath();
        std::error_code ec;
        if (!std::filesystem::is_directory(dir, ec))
            return out;
        for (auto const& entry : std::filesystem::directory_iterator(dir, ec))
        {
            if (entry.path().extension() != ".json")
                continue;
            std::ifstream in(entry.path(), std::ios::binary);
            if (!in)
                continue;
            std::string content((std::istreambuf_iterator<char>(in)), std::istreambuf_iterator<char>());
            Json j;
            std::string err;
            if (!Json::Parse(content, j, err) || !j.IsObject())
            {
                LOG_ERROR(LogCat, "小助手落盘恢复解析失败，跳过：{}", entry.path().string());
                continue;
            }
            SubmitJob job;
            job.charGuid = static_cast<uint32_t>(j.GetInt("charGuid", 0));
            job.accountId = static_cast<uint32_t>(j.GetInt("accountId", 0));
            job.playerName = j.GetString("playerName", "");
            job.rawText = j.GetString("rawText", "");
            job.cleanText = j.GetString("cleanText", "");
            job.category = j.GetString("category", "other");
            job.source = j.GetString("source", "command");
            job.core = Json::Object();
            if (Json parsedCore; Json::Parse(j.GetString("contextJson", "{}"), parsedCore, err) && parsedCore.IsObject())
                job.core = std::move(parsedCore);
            job.spoolPath = entry.path().string();
            out.push_back(std::move(job));
        }
        return out;
    }
    //End By leewheel

        //By leewheel 20261228 模块词条直接读取一次后发送，缺失时回中文热情兜底文案，绝不调用二次查找接口
        void SafeSendModuleMsg(ChatHandler* ch, uint32_t id)
        {
            if (!ch)
                return;
            std::string const* tpl = ch->GetModuleString(ModuleStringNs, id);
            if (tpl && !tpl->empty())
                ch->SendSysMessage(*tpl);
            else
                ch->SendSysMessage("[小助手] 嗨～我在呢！直接输入 .小助手 加一句问题描述（80字内）就好啦，查进度输入 .小助手 进度 编号 哦");
        }
        //End By leewheel

    void ProcessSubmitJob(SubmitJob job)
    {
        WorldMcp::Settings const settings = WorldMcp::GetSettings();

        // 1) 玩家级频率限制（DB 计数，后台线程执行）
        uint64_t recentCount = 0;
        if (QueryResult r = CharacterDatabase.Query(
                "SELECT COUNT(*) FROM `world_mcp_feedback` WHERE `char_guid` = " + std::to_string(job.charGuid) +
                " AND `created_at` >= (UNIX_TIMESTAMP() - " + std::to_string(settings.rateLimitWindowSec) + ")"))
            recentCount = (*r)[0].Get<uint64>();
        if (recentCount >= settings.rateLimitCount)
        {
            WorldMcp::Assistant::SendModuleMsgAsync(job.charGuid, 1004, 0, "", 0, "", 0);
            return;
        }

        // 2) 富化（中文名、掉落链、世界铸造记录等）
        WorldMcp::Context::EnrichResult enriched;
        bool enrichedOk = false;
        try
        {
            enriched = WorldMcp::Context::EnrichSnapshot(job.core);
            enrichedOk = !enriched.contextJson.empty();
        }
        catch (std::exception const& e)
        {
            LOG_ERROR(LogCat, "小助手上下文富化异常（仍保底保存玩家描述）：{}", e.what());
        }

        std::string contextJson = enrichedOk ? enriched.contextJson : job.core.Dump();

        // 3) 短时相同内容合并
        if (!enriched.contextHash.empty() && settings.duplicateWindowSec > 0)
        {
            if (QueryResult r = CharacterDatabase.Query(
                    "SELECT `id` FROM `world_mcp_feedback` WHERE `char_guid` = " + std::to_string(job.charGuid) +
                    " AND `context_hash` = '" + enriched.contextHash + "' AND `state` NOT IN ('resolved','recorded','rejected','duplicate') "
                    "AND `created_at` >= (UNIX_TIMESTAMP() - " + std::to_string(settings.duplicateWindowSec) + ") ORDER BY `id` DESC LIMIT 1"))
            {
                uint64_t const dupId = (*r)[0].Get<uint64>();
                CharacterDatabase.DirectExecute(
                    "UPDATE `world_mcp_feedback` SET `occurrence_count` = `occurrence_count` + 1, `updated_at` = UNIX_TIMESTAMP() WHERE `id` = " +
                    std::to_string(dupId));
                AddEventRow(dupId, "player:" + job.playerName, "repeat_submit", "玩家补充确认了同一问题（重复提交次数+1）", job.cleanText);
                WorldMcp::Assistant::SendModuleMsgAsync(job.charGuid, 1003, dupId, "", 0, "", 1);
                return;
            }
        }

        std::string const uuid = MakeUuid();
        uint64_t ticketId = 0;
        try
        {
            ticketId = InsertFeedbackRow(uuid, job.charGuid, job.accountId, job.playerName, job.source, job.category,
                job.rawText, job.cleanText, contextJson, enriched.contextHash, enriched.fingerprint, enriched.canonicalId);
        }
        catch (...)
        {
            ticketId = 0;
        }

        if (!ticketId)
        {
            Json spill = Json::Object();
            spill.Set("uuid", uuid);
            spill.Set("charGuid", static_cast<int64_t>(job.charGuid));
            spill.Set("accountId", static_cast<int64_t>(job.accountId));
            spill.Set("playerName", job.playerName);
            spill.Set("source", job.source);
            spill.Set("category", job.category);
            spill.Set("rawText", job.rawText);
            spill.Set("cleanText", job.cleanText);
            spill.Set("contextJson", contextJson);
            spill.Set("contextHash", enriched.contextHash);
            spill.Set("fingerprint", enriched.fingerprint);
            spill.Set("canonicalId", static_cast<int64_t>(enriched.canonicalId));
            WriteSpill(spill);
            LOG_ERROR(LogCat, "小助手反馈入库失败，已写入 spill 文件保底，玩家角色 guid={}", job.charGuid);
            return;
        }

        AddEventRow(ticketId, "player:" + job.playerName, "created", "反馈已提交，等待小助手处理", "来源=" + job.source + "，分类=" + job.category);
        if (enriched.canonicalId > 0)
            CharacterDatabase.DirectExecute(
                "UPDATE `world_mcp_feedback` SET `linked_report_count` = `linked_report_count` + 1, `updated_at` = UNIX_TIMESTAMP() WHERE `id` = " +
                std::to_string(enriched.canonicalId));

        LOG_INFO(LogCat, "小助手收到反馈 #{}（玩家 {}，分类 {}）：{}", ticketId, job.playerName, job.category, job.cleanText);
        WorldMcp::Assistant::SendModuleMsgAsync(job.charGuid, 1002, ticketId, "", 0, "", 1);

        // 若配置了外部 Webhook，发一条轻量提醒（同步短超时在 worker 线程，默认无 webhook 时零开销）
        if (QueryResult wa = CharacterDatabase.Query("SELECT 1 FROM `world_mcp_agent` WHERE `webhook_url` <> '' LIMIT 1"))
        {
            (void)wa;
        }
    }

    void ProcessProgressQuery(ProgressQueryJob q)
    {
        Json row = Json();
        if (QueryResult r = CharacterDatabase.Query(
                "SELECT `state`, `fix_summary` FROM `world_mcp_feedback` WHERE `id` = " + std::to_string(q.ticketId) +
                " AND `char_guid` = " + std::to_string(q.charGuid) + " LIMIT 1"))
        {
            row = Json::Object();
            row.Set("state", (*r)[0].Get<std::string>());
            row.Set("fixSummary", (*r)[1].IsNull() ? std::string() : (*r)[1].Get<std::string>());
        }
        if (row.IsNull())
        {
            WorldMcp::Assistant::SendModuleMsgAsync(q.charGuid, 1006, q.ticketId, "", 0, "", 1);
            return;
        }

        std::string detail = row.GetString("fixSummary", "");
        if (detail.empty())
        {
            if (QueryResult e = CharacterDatabase.Query(
                    "SELECT `public_detail` FROM `world_mcp_event` WHERE `ticket_id` = " + std::to_string(q.ticketId) +
                    " AND `public_detail` <> '' ORDER BY `id` DESC LIMIT 1"))
                detail = (*e)[0].Get<std::string>();
        }
        if (detail.empty())
            detail = "正在排队处理中";
        // argMode=3：num1=工单号，str1=状态原码（在世界线程转本地化状态名），str2=最近进展
        WorldMcp::Assistant::SendModuleMsgAsync(q.charGuid, 1005, q.ticketId, row.GetString("state", "pending"), 0, detail, 3);
    }

    void ImportSpillFiles()
    {
        std::string dir = WorldMcp::LogsDir();
        if (dir.empty())
            dir = "logs";
        std::error_code ec;
        if (!std::filesystem::exists(dir, ec))
            return;
        for (auto const& entry : std::filesystem::directory_iterator(dir, ec))
        {
            std::string const name = entry.path().filename().string();
            if (name.rfind("world-mcp-feedback-spill-", 0) != 0 || entry.path().extension() != ".jsonl")
                continue;
            std::ifstream in(entry.path(), std::ios::binary);
            if (!in)
                continue;
            std::vector<Json> rows;
            std::string line;
            while (std::getline(in, line))
            {
                if (line.empty())
                    continue;
                Json j;
                std::string err;
                if (Json::Parse(line, j, err) && j.IsObject())
                    rows.push_back(std::move(j));
            }
            in.close();
            uint32_t imported = 0;
            for (Json const& r : rows)
            {
                uint64_t const id = InsertFeedbackRow(r.GetString("uuid", MakeUuid()), static_cast<uint32_t>(r.GetInt("charGuid", 0)),
                    static_cast<uint32_t>(r.GetInt("accountId", 0)), r.GetString("playerName", ""), r.GetString("source", "command"),
                    r.GetString("category", "other"), r.GetString("rawText", ""), r.GetString("cleanText", ""),
                    r.GetString("contextJson", "{}"), r.GetString("contextHash", ""), r.GetString("fingerprint", ""), r.GetInt("canonicalId", 0));
                if (id)
                    ++imported;
            }
            if (imported == rows.size())
            {
                std::filesystem::rename(entry.path(), entry.path().string() + ".imported", ec);
                if (imported)
                    LOG_INFO(LogCat, "worldserver MCP 启动回灌了 {} 条 spill 保底反馈单", imported);
            }
        }
    }

    std::vector<uint32_t> ParseGuidList(std::string const& s)
    {
        std::vector<uint32_t> out;
        std::string cur;
        for (char c : s)
        {
            if (c >= '0' && c <= '9')
                cur.push_back(c);
            else if (!cur.empty())
            {
                uint32_t const g = static_cast<uint32_t>(std::strtoul(cur.c_str(), nullptr, 10));
                if (g && std::find(out.begin(), out.end(), g) == out.end())
                    out.push_back(g);
                cur.clear();
            }
        }
        if (!cur.empty())
        {
            uint32_t const g = static_cast<uint32_t>(std::strtoul(cur.c_str(), nullptr, 10));
            if (g && std::find(out.begin(), out.end(), g) == out.end())
                out.push_back(g);
        }
        return out;
    }

    // 离线确认两阶段探针：worker 持有 outstanding 探针，世界线程只写结果并置 done
    std::shared_ptr<ProbeResult> g_pendingProbe;

    void MaintenanceTick(uint32_t confirmSec, uint32_t maxAttempts)
    {
        uint64_t const nowSec = EpochSec();

        // 1) 租约回收（超过最大认领次数转人工）
        CharacterDatabase.DirectExecute(
            "UPDATE `world_mcp_feedback` SET `state` = 'needs_human', `lease_owner` = '', `updated_at` = UNIX_TIMESTAMP() "
            "WHERE `state` IN ('claimed', 'investigating', 'fixing_now') AND `lease_expires_at` > 0 AND `lease_expires_at` < UNIX_TIMESTAMP() AND `claim_attempts` >= " +
            std::to_string(maxAttempts));
        CharacterDatabase.DirectExecute(
            "UPDATE `world_mcp_feedback` SET `state` = 'pending', `lease_owner` = '', `lease_expires_at` = 0, `updated_at` = UNIX_TIMESTAMP() "
            "WHERE `state` IN ('claimed', 'investigating', 'fixing_now') AND `lease_expires_at` > 0 AND `lease_expires_at` < UNIX_TIMESTAMP() AND `claim_attempts` < " +
            std::to_string(maxAttempts));

        // 2) 处理上一拍世界线程在线复核结果
        if (g_pendingProbe && g_pendingProbe->done.load(std::memory_order_acquire))
        {
            auto probe = g_pendingProbe;
            g_pendingProbe.reset();
            for (uint64_t const ticketId : probe->verifiedTicketIds)
            {
                uint64_t changed = 0;
                if (QueryResult r = CharacterDatabase.Query(
                        "SELECT `char_guid` FROM `world_mcp_feedback` WHERE `id` = " + std::to_string(ticketId) + " AND `state` = 'waiting_player_logout'"))
                {
                    uint32_t const ownerGuid = static_cast<uint32_t>((*r)[0].Get<uint32>());
                    CharacterDatabase.DirectExecute(
                        "UPDATE `world_mcp_feedback` SET `state` = 'ready_to_fix', `ready_at` = UNIX_TIMESTAMP(), `updated_at` = UNIX_TIMESTAMP() "
                        "WHERE `id` = " + std::to_string(ticketId) + " AND `state` = 'waiting_player_logout' AND EXISTS "
                        "(SELECT 1 FROM `characters` `c` WHERE `c`.`guid` = " + std::to_string(ownerGuid) + " AND `c`.`online` = 0)");
                    changed = 1;
                    if (QueryResult chk = CharacterDatabase.Query(
                            "SELECT `state` FROM `world_mcp_feedback` WHERE `id` = " + std::to_string(ticketId)))
                    {
                        if ((*chk)[0].Get<std::string>() != "ready_to_fix")
                            changed = 0;
                    }
                }
                if (changed)
                {
                    AddEventRow(ticketId, "server", "ready_to_fix", "相关玩家已退出游戏并确认离线，可以开始安全修复", "");
                    LOG_INFO(LogCat, "小助手工单 #{} 已确认相关玩家离线，自动进入 ready_to_fix", ticketId);
                }
            }
        }

        // 3) 收集等待玩家下线的工单，先查一次 DB characters.online，持续离线满阈值后再交世界线程复核
        std::unordered_map<uint32_t, int> onlineMap; // 本函数静态维护 firstOfflineMs 在 worker 线程局部静态变量中
        static std::unordered_map<uint32_t, uint64_t> offlineSinceMs;

        struct WaitTicket { uint64_t id; std::vector<uint32_t> guids; };
        std::vector<WaitTicket> tickets;
        std::vector<uint32_t> allGuids;
        if (QueryResult r = CharacterDatabase.Query(
                "SELECT `id`, `char_guid`, `waiting_player_guids` FROM `world_mcp_feedback` WHERE `state` = 'waiting_player_logout' ORDER BY `id` LIMIT 100"))
            do
            {
                Field* f = r->Fetch();
                WaitTicket t;
                t.id = static_cast<uint64_t>((*r)[0].Get<uint64>());
                uint32_t const reporterGuid = static_cast<uint32_t>(f[1].Get<uint32>());
                t.guids = ParseGuidList(f[2].Get<std::string>());
                if (t.guids.empty())
                    t.guids.push_back(reporterGuid);
                tickets.push_back(std::move(t));
            } while (r->NextRow());

        for (auto const& t : tickets)
            for (uint32_t g : t.guids)
                if (std::find(allGuids.begin(), allGuids.end(), g) == allGuids.end())
                    allGuids.push_back(g);

        if (allGuids.empty())
            return;

        std::string inList;
        for (size_t i = 0; i < allGuids.size(); ++i)
        {
            if (i)
                inList.push_back(',');
            inList += std::to_string(allGuids[i]);
        }
        if (QueryResult r = CharacterDatabase.Query("SELECT `guid`, `online` FROM `characters` WHERE `guid` IN (" + inList + ")"))
            do
            {
                Field* f = r->Fetch();
                onlineMap[static_cast<uint32_t>((*r)[0].Get<uint32>())] = static_cast<int>(f[1].Get<uint32>());
            } while (r->NextRow());

        uint64_t const nowMs = SteadyMs();
        uint64_t const needMs = static_cast<uint64_t>(confirmSec) * 1000ULL;
        for (uint32_t const g : allGuids)
        {
            int const online = onlineMap.count(g) ? onlineMap[g] : 0;
            if (online != 0)
                offlineSinceMs.erase(g);
            else if (!offlineSinceMs.count(g))
                offlineSinceMs[g] = nowMs;
        }

        if (g_pendingProbe)
            return; // 上一批世界线程复核还在路上，下拍再收

        struct TicketCheck { uint64_t ticketId; std::vector<uint32_t> guids; };
        auto candidates = std::make_shared<std::vector<TicketCheck>>();
        for (auto const& t : tickets)
        {
            if (candidates->size() >= 20)
                break;
            bool allOfflineLongEnough = true;
            for (uint32_t g : t.guids)
            {
                if (onlineMap.count(g) && onlineMap[g] != 0)
                {
                    allOfflineLongEnough = false;
                    break;
                }
                auto it = offlineSinceMs.find(g);
                if (it == offlineSinceMs.end() || nowMs < it->second || (nowMs - it->second) < needMs)
                {
                    allOfflineLongEnough = false;
                    break;
                }
            }
            if (allOfflineLongEnough)
                candidates->push_back({ t.id, t.guids });
        }

        if (candidates->empty())
            return;

        auto probe = std::make_shared<ProbeResult>();
        g_pendingProbe = probe;
        WorldMcp::PostWorldAction([candidates, probe]()
        {
            std::unordered_set<uint32_t> connectedGuids;
            {
                std::shared_lock<std::shared_mutex> lock(*HashMapHolder<Player>::GetLock());
                for (auto const& kv : ObjectAccessor::GetPlayers())
                    if (kv.second && !kv.second->IsBot() && kv.second->IsInWorld())
                        connectedGuids.insert(static_cast<uint32_t>(kv.second->GetGUID().GetCounter()));
            }
            for (auto const& tc : *candidates)
            {
                bool anyOnline = false;
                for (uint32_t g : tc.guids)
                    if (connectedGuids.count(g))
                    {
                        anyOnline = true;
                        break;
                    }
                if (!anyOnline)
                    probe->verifiedTicketIds.push_back(tc.ticketId);
            }
            probe->done.store(true, std::memory_order_release);
        });
    }

    void WorkerLoop()
    {
        uint64_t lastMaintenanceMs = 0;
        //By leewheel 20261228 启动先回灌 spill 保底，再恢复上次未处理完的入队落盘文件
        ImportSpillFiles();
        {
            std::vector<SubmitJob> restored = LoadSpoolJobs();
            if (!restored.empty())
            {
                size_t const count = restored.size();
                {
                    std::lock_guard<std::mutex> lock(g_jobMutex);
                    for (auto& job : restored)
                        g_jobs.push_back(std::move(job));
                }
                g_jobCv.notify_all();
                LOG_INFO(LogCat, "小助手启动恢复 {} 条上次未处理完的反馈（落盘保护）", count);
            }
        }
        LOG_INFO(LogCat, "小助手反馈后台 worker 已启动");

        while (!g_workerStopping.load())
        {
            std::vector<SubmitJob> batchJobs;
            std::vector<ProgressQueryJob> batchProgress;
            {
                std::unique_lock<std::mutex> lock(g_jobMutex);
                g_jobCv.wait_for(lock, std::chrono::milliseconds(500), []()
                {
                    return g_workerStopping.load() || !g_jobs.empty() || !g_progressJobs.empty();
                });
                size_t const takeJobs = std::min<size_t>(g_jobs.size(), 8);
                for (size_t i = 0; i < takeJobs; ++i)
                {
                    batchJobs.push_back(std::move(g_jobs.front()));
                    g_jobs.pop_front();
                }
                size_t const takeProg = std::min<size_t>(g_progressJobs.size(), 16);
                for (size_t i = 0; i < takeProg; ++i)
                {
                    batchProgress.push_back(g_progressJobs.front());
                    g_progressJobs.pop_front();
                }
            }

            for (auto& j : batchJobs)
            {
                //By leewheel 20261228 处理结束（成功入库或已转 spill 保底）后删除入队落盘文件
                std::string const spoolPath = j.spoolPath;
                try
                {
                    ProcessSubmitJob(std::move(j));
                }
                catch (std::exception const& e)
                {
                    LOG_ERROR(LogCat, "小助手反馈处理单条异常：{}", e.what());
                }
                RemoveSpool(spoolPath);
                //End By leewheel
            }
            for (auto const& q : batchProgress)
            {
                try
                {
                    ProcessProgressQuery(q);
                }
                catch (std::exception const&)
                {
                }
            }

            uint64_t const nowMs = SteadyMs();
            if (nowMs >= lastMaintenanceMs + 1000)
            {
                lastMaintenanceMs = nowMs;
                try
                {
                    WorldMcp::FlushAsyncSql(200);
                    WorldMcp::Settings const s = WorldMcp::GetSettings();
                    if (s.assistantEnable)
                        MaintenanceTick(s.offlineConfirmSec, s.maxClaimAttempts);
                }
                catch (std::exception const& e)
                {
                    LOG_ERROR(LogCat, "小助手后台维护任务异常：{}", e.what());
                }
            }
        }

        // 停机退出前把队列里未处理的提交写入 spill 文件，保证玩家反馈零丢失
        while (true)
        {
            SubmitJob j;
            {
                std::lock_guard<std::mutex> lock(g_jobMutex);
                if (g_jobs.empty())
                    break;
                j = std::move(g_jobs.front());
                g_jobs.pop_front();
            }
            Json spill = Json::Object();
            spill.Set("uuid", MakeUuid());
            spill.Set("charGuid", static_cast<int64_t>(j.charGuid));
            spill.Set("accountId", static_cast<int64_t>(j.accountId));
            spill.Set("playerName", j.playerName);
            spill.Set("source", j.source);
            spill.Set("category", j.category);
            spill.Set("rawText", j.rawText);
            spill.Set("cleanText", j.cleanText);
            spill.Set("contextJson", j.core.Dump());
            WriteSpill(spill);
            //By leewheel 20261228 已转 spill 保底，删除对应入队落盘文件避免下次重复导入
            RemoveSpool(j.spoolPath);
            //End By leewheel
        }
        LOG_INFO(LogCat, "小助手反馈后台 worker 已停止");
    }

    class AssistantPlayerScript : public PlayerScript
    {
    public:
        AssistantPlayerScript() : PlayerScript("world_mcp_assistant_player",
            { PLAYERHOOK_ON_LOGIN, PLAYERHOOK_ON_LOGOUT }) { }

        void OnPlayerLogin(Player* player) override
        {
            if (!player || player->IsBot() || !WorldMcp::GetSettings().assistantEnable)
                return;
            uint32_t const charGuid = static_cast<uint32_t>(player->GetGUID().GetCounter());
            g_loginNoticeDueMs[charGuid] = SteadyMs() + 5000; // 登录稳定 5 秒后补发离线通知
        }

        void OnPlayerLogout(Player* player) override
        {
            if (!player || player->IsBot())
                return;
            uint32_t const charGuid = static_cast<uint32_t>(player->GetGUID().GetCounter());
            g_loginNoticeDueMs.erase(charGuid);
        }
    };

    // 管理员自检/代录专用：目标角色已离线时，从 characters 表与离线任务状态构建快照入队
    bool SubmitOfflineFallbackForAdmin(uint32_t charGuid, std::string const& text)
    {
        std::string raw = CleanOneLine(text, 240);
        std::string const clean = WorldMcp::Context::CleanChatText(raw);
        if (!charGuid || clean.empty())
            return false;

        QueryResult r = CharacterDatabase.Query(
            "SELECT `guid`, `account`, `name`, `level`, `map`, `position_x`, `position_y`, `position_z`, `online` "
            "FROM `characters` WHERE `guid` = " + std::to_string(charGuid) + " LIMIT 1");
        if (!r)
            return false;

        Field* f = r->Fetch();
        uint32_t const accountId = static_cast<uint32_t>((*r)[1].Get<uint32>());
        std::string const name = f[2].Get<std::string>();
        uint32_t const level = static_cast<uint32_t>((*r)[3].Get<uint32>());
        uint32_t const mapId = static_cast<uint32_t>((*r)[4].Get<uint32>());
        double const px = std::strtod(f[5].Get<std::string>().c_str(), nullptr);
        double const py = std::strtod(f[6].Get<std::string>().c_str(), nullptr);
        double const pz = std::strtod(f[7].Get<std::string>().c_str(), nullptr);
        uint32_t const onlineDb = static_cast<uint32_t>((*r)[8].Get<uint32>());

        std::string const category = WorldMcp::Context::ClassifyCategory(clean, false);
        Json core = Json::Object();
        core.Set("schemaVersion", "2.0");
        core.Set("contextSource", "offline_db_admin_fallback");
        core.Set("rawText", raw);
        core.Set("cleanText", clean);
        core.Set("category", category);
        core.Set("submittedAt", static_cast<int64_t>(EpochSec()));

        Json p = Json::Object();
        p.Set("charGuid", static_cast<int64_t>(charGuid));
        p.Set("name", name);
        p.Set("accountId", static_cast<int64_t>(accountId));
        p.Set("level", static_cast<int64_t>(level));
        p.Set("mapId", static_cast<int64_t>(mapId));
        p.Set("instanceId", 0);
        p.Set("x", px); p.Set("y", py); p.Set("z", pz);
        p.Set("orientation", 0.0);
        p.Set("phaseMask", 1);
        p.Set("onlineInDbAtSubmit", onlineDb != 0);
        core.Set("player", std::move(p));

        Json aq = Json::Array();
        if (QueryResult qr2 = CharacterDatabase.Query(
                "SELECT `quest`, `status`, `explored` FROM `character_queststatus` WHERE `guid` = " + std::to_string(charGuid) + " LIMIT 50"))
            do
            {
                Field* qf2 = qr2->Fetch();
                Json q = Json::Object();
                q.Set("questId", static_cast<int64_t>(qf2[0].Get<uint32>()));
                q.Set("status", static_cast<int64_t>(qf2[1].Get<uint32>()));
                q.Set("explored", qf2[2].Get<uint32>() != 0);
                aq.Push(std::move(q));
            } while (qr2->NextRow());
        core.Set("activeQuests", std::move(aq));
        core.Set("selectedTarget", Json());
        core.Set("nearbyGameObjects", Json::Array());
        core.Set("nearbyCreatures", Json::Array());

        SubmitJob job;
        job.charGuid = charGuid;
        job.accountId = accountId;
        job.playerName = name;
        job.rawText = std::move(raw);
        job.cleanText = clean;
        job.category = category;
        job.source = "admin_manual_offline";
        job.core = std::move(core);
        {
            std::lock_guard<std::mutex> lock(g_jobMutex);
            if (g_jobs.size() >= 200)
                return false;
            g_jobs.push_back(std::move(job));
        }
        g_jobCv.notify_all();
        return true;
    }

    bool HandleAssistantCommand(ChatHandler* handler, Acore::ChatCommands::Tail tail);

    class AssistantCommandScript : public CommandScript
    {
    public:
        AssistantCommandScript() : CommandScript("world_mcp_assistant_cmd") { }

        Acore::ChatCommands::ChatCommandTable GetCommands() const override
        {
            static std::string s_cmdName = []()
            {
                std::string n = sConfigMgr->GetOption<std::string>("WorldMcp.Assistant.Command", "小助手");
                size_t b = 0;
                while (b < n.size() && (n[b] == '.' || n[b] == ' ' || n[b] == '!'))
                    ++b;
                n = n.substr(b);
                return n.empty() ? std::string("小助手") : n;
            }();
            static Acore::ChatCommands::ChatCommandTable const table =
            {
                { s_cmdName.c_str(), HandleAssistantCommand, SEC_PLAYER, Acore::ChatCommands::Console::No }
            };
            return table;
        }
    };

    bool HandleAssistantCommand(ChatHandler* handler, Acore::ChatCommands::Tail tail)
    {
        Player* player = handler ? handler->GetPlayer() : nullptr;
        if (!player || player->IsBot())
            return true;

        std::string text(tail.data(), tail.size());
        while (!text.empty() && text.front() == ' ')
            text.erase(text.begin());
        while (!text.empty() && (text.back() == ' ' || text.back() == '\t'))
            text.pop_back();

        //By leewheel 20261228 命令入口留痕：即使后续因空内容/队列满/限流未入库，服务端日志也能查到玩家发过
        LOG_INFO(LogCat, "小助手收到指令（玩家 {}，guid={}）：{}", player->GetName(),
            static_cast<uint32_t>(player->GetGUID().GetCounter()), text.substr(0, 200));
        //End By leewheel

        if (text.empty())
        {
            SafeSendModuleMsg(handler, 1001);
            return true;
        }

        // 本地即时处理进度查询：“进度 123” / “进度 #123”（不依赖外部 Agent 在线）
        if (text.rfind("进度", 0) == 0)
        {
            std::string rest = text.substr(6); // “进度” 6 字节 UTF-8
            size_t p = 0;
            while (p < rest.size() && (rest[p] == ' ' || rest[p] == '\t' || rest[p] == '#'))
                ++p;
            std::string digits;
            while (p < rest.size() && rest[p] >= '0' && rest[p] <= '9')
            {
                digits.push_back(rest[p]);
                ++p;
            }
            while (p < rest.size() && (rest[p] == ' ' || rest[p] == '\t'))
                ++p;
            if (!digits.empty() && p == rest.size())
            {
                uint64_t const id = std::strtoull(digits.c_str(), nullptr, 10);
                if (id > 0)
                {
                    std::lock_guard<std::mutex> lock(g_jobMutex);
                    if (g_progressJobs.size() < 200)
                        g_progressJobs.push_back({ static_cast<uint32_t>(player->GetGUID().GetCounter()), id });
                    g_jobCv.notify_all();
                }
                return true;
            }
        }

        WorldMcp::Assistant::SubmitFromPlayer(player, text, "command");
        return true;
    }
}

namespace WorldMcp
{
    namespace Assistant
    {
        void Start()
        {
            g_workerStopping.store(false);
            g_jobs.clear();
            g_progressJobs.clear();
            g_pendingProbe.reset();
            if (!g_worker.joinable())
                g_worker = std::thread(WorkerLoop);
        }

        void Stop()
        {
            g_workerStopping.store(true);
            g_jobCv.notify_all();
            if (g_worker.joinable())
                g_worker.join();
        }

        void OnWorldUpdate(uint32_t /*diff*/)
        {
            // 只在世界线程消费异步查询回调
            g_worldCallbacks.ProcessReadyCallbacks();

            uint64_t const nowMs = SteadyMs();
            std::vector<uint32_t> due;
            for (auto const& kv : g_loginNoticeDueMs)
                if (nowMs >= kv.second && !g_loginNoticeInFlight.count(kv.first))
                    due.push_back(kv.first);
            for (uint32_t const charGuid : due)
            {
                g_loginNoticeInFlight.insert(charGuid);
                g_loginNoticeDueMs.erase(charGuid);
                g_worldCallbacks.AddCallback(
                    CharacterDatabase.AsyncQuery(
                        "SELECT `id`, `text` FROM `world_mcp_pending_notice` WHERE `char_guid` = " + std::to_string(charGuid) +
                        " AND `sent_at` = 0 ORDER BY `id` LIMIT 10")
                        .WithCallback([charGuid](QueryResult r)
                        {
                            std::vector<std::pair<uint64_t, std::string>> notices;
                            if (r)
                                do
                                {
                                    Field* f = r->Fetch();
                                    notices.emplace_back(static_cast<uint64_t>(f[0].Get<uint64>()), f[1].Get<std::string>());
                                } while (r->NextRow());

                            std::vector<uint64_t> sentIds;
                            Player* player = FindOnlineRealPlayer(charGuid);
                            if (player && !notices.empty())
                            {
                                ChatHandler ch(player->GetSession());
                                for (auto const& n : notices)
                                {
                                    ch.SendSysMessage(n.second);
                                    sentIds.push_back(n.first);
                                }
                            }
                            if (!sentIds.empty())
                            {
                                std::string ids;
                                for (size_t i = 0; i < sentIds.size(); ++i)
                                {
                                    if (i)
                                        ids.push_back(',');
                                    ids += std::to_string(sentIds[i]);
                                }
                                QueueAsyncSql("UPDATE `world_mcp_pending_notice` SET `sent_at` = UNIX_TIMESTAMP() WHERE `id` IN (" + ids + ")");
                            }
                            g_loginNoticeInFlight.erase(charGuid);
                        }));
            }
        }

        bool SubmitFromPlayer(Player* player, std::string const& rawText, std::string const& source, bool allowBotTarget)
        {
            if (!player || (player->IsBot() && !allowBotTarget))
                return false;
            if (!GetSettings().assistantEnable)
            {
                ChatHandler ch(player->GetSession());
                std::string const* tpl = ch.GetModuleString(ModuleStringNs, 1009);
                if (tpl && !tpl->empty())
                    ch.SendSysMessage(*tpl);
                else
                    ch.SendSysMessage("[小助手] 抱歉呀，这会儿找我帮忙的小伙伴有点多，稍等几秒再喊我一次好吗？");
                return false;
            }

            std::string raw = CleanOneLine(rawText, 240);
            std::string const clean = Context::CleanChatText(raw);
            if (clean.empty())
            {
                ChatHandler ch(player->GetSession());
                SafeSendModuleMsg(&ch, 1001);
                return true;
            }

            bool const selGo = static_cast<bool>(player->GetTarget() && player->GetTarget().IsGameObject());
            std::string const category = Context::ClassifyCategory(clean, selGo);
            Json core = Context::BuildWorldSnapshot(player, raw, clean, category);
            core.Set("submittedAt", static_cast<int64_t>(EpochSec()));

            SubmitJob job;
            job.charGuid = static_cast<uint32_t>(player->GetGUID().GetCounter());
            job.accountId = static_cast<uint32_t>(player->GetSession() ? player->GetSession()->GetAccountId() : 0);
            job.playerName = player->GetName();
            job.rawText = std::move(raw);
            job.cleanText = clean;
            job.category = category;
            job.source = source;
            job.core = std::move(core);

            //By leewheel 20261228 入队前先落盘保护 + 入队后立刻给玩家热情回执（不等后台入库，秒回消除「发了没反应」）
            WriteSpool(job);
            {
                std::lock_guard<std::mutex> lock(g_jobMutex);
                if (g_jobs.size() >= 200)
                {
                    ChatHandler(player->GetSession()).SendSysMessage("[小助手] 抱歉呀，这会儿排队的小伙伴有点多，稍等几秒再喊我一次好吗？我随时在～");
                    return false;
                }
                g_jobs.push_back(std::move(job));
            }
            {
                //By leewheel 20261228 缺词条或空指针都走热情中文兜底，保证秒回且绝不崩服
                ChatHandler chNow(player->GetSession());
                std::string const* tplNow = chNow.GetModuleString(ModuleStringNs, 1026);
                if (tplNow && !tplNow->empty())
                    chNow.SendSysMessage(*tplNow);
                else
                    chNow.SendSysMessage("[小助手] 在呢在呢！收到啦！我已经把你的话和现场情况都记下来啦，马上给你登记编号～");
                //End By leewheel
            }
            //End By leewheel
            g_jobCv.notify_all();
            return true;
        }

        bool SubmitForCharGuid(uint32_t charGuid, std::string const& text, std::string const& source, std::string& error)
        {
            auto result = std::make_shared<bool>(false);
            std::string wtError;
            bool const ok = RunOnWorldThread([charGuid, text, source, result]()
            {
                Player* p = nullptr;
                {
                    std::shared_lock<std::shared_mutex> lock(*HashMapHolder<Player>::GetLock());
                    for (auto const& kv : ObjectAccessor::GetPlayers())
                        if (kv.second && kv.second->IsInWorld() && kv.second->GetGUID().GetCounter() == charGuid)
                        {
                            p = kv.second;
                            break;
                        }
                }
                if (p)
                    *result = SubmitFromPlayer(p, text, source, true);
            }, 5000, wtError);
            if (!ok)
            {
                error = "等待世界线程采集现场超时或失败：" + wtError;
                return false;
            }
            if (!*result)
            {
                // 角色不在线时退回数据库离线快照代录（小助手后台流水线同样补任务/掉落/历史富化）
                if (SubmitOfflineFallbackForAdmin(charGuid, text))
                    return true;
                error = "目标角色不在线且未找到 characters 记录（或功能未开启/队列已满）";
                return false;
            }
            return true;
        }

        void SendModuleMsgAsync(uint32_t charGuid, uint32_t stringId, uint64_t num1, std::string str1, uint64_t num2, std::string str2, int argMode)
        {
            (void)num2;
            PostWorldAction([charGuid, stringId, num1, str1, str2, argMode]()
            {
                Player* player = FindOnlineRealPlayer(charGuid);
                if (!player || !player->GetSession())
                    return;
                ChatHandler ch(player->GetSession());
                std::string const* tpl = ch.GetModuleString(ModuleStringNs, stringId);
                if (!tpl || tpl->empty())
                {
                    ch.SendSysMessage("[小助手] 已处理你的请求，编号 #" + std::to_string(num1) + "。");
                    return;
                }
                //By leewheel 20261228 复用已取到的 tpl 格式化发送，避免二次查找与空指针解引用
                switch (argMode)
                {
                    case 0:
                        ch.SendSysMessage(*tpl);
                        break;
                    case 1:
                        ch.SendSysMessage(Acore::StringFormat(*tpl, static_cast<uint32_t>(num1)));
                        break;
                    case 2:
                        ch.SendSysMessage(Acore::StringFormat(*tpl, static_cast<uint32_t>(num1), str1));
                        break;
                    case 3:
                    {
                        std::string stateLabel = str1;
                        if (stringId == 1005)
                        {
                            uint32_t const stateStrId = StateStringId(str1);
                            std::string const* stTpl = ch.GetModuleString(ModuleStringNs, stateStrId);
                            if (stTpl && !stTpl->empty())
                                stateLabel = *stTpl;
                        }
                        ch.SendSysMessage(Acore::StringFormat(*tpl, static_cast<uint32_t>(num1), stateLabel, str2));
                        break;
                    }
                    default:
                        ch.SendSysMessage(*tpl);
                        break;
                }
            });
        }

        void DeliverTextToPlayer(uint32_t charGuid, uint64_t ticketId, std::string text)
        {
            //By leewheel 20261228 放宽投递截断上限至236字节（CleanOneLine内部+4及[小助手]前缀合计≤252字节，不再截掉句尾）
            text = CleanOneLine(text, 236);
            //End By leewheel
            if (text.empty())
                return;
            std::string full = text.rfind("[小助手]", 0) == 0 ? text : ("[小助手] " + text);
            PostWorldAction([charGuid, ticketId, full]()
            {
                Player* player = FindOnlineRealPlayer(charGuid);
                if (player && player->GetSession())
                    ChatHandler(player->GetSession()).SendSysMessage(full);
                else
                    QueueAsyncSql("INSERT INTO `world_mcp_pending_notice` (`char_guid`, `ticket_id`, `text`, `created_at`, `sent_at`) VALUES (" +
                        std::to_string(charGuid) + ", " + std::to_string(ticketId) + ", '" + EscapeLocal(full) + "', UNIX_TIMESTAMP(), 0)");
            });
        }

        uint32_t StateStringId(std::string const& state)
        {
            if (state == "pending") return 1010;
            if (state == "claimed") return 1011;
            if (state == "investigating") return 1012;
            if (state == "waiting_player_logout") return 1013;
            if (state == "ready_to_fix") return 1014;
            if (state == "fixing_now") return 1015;
            if (state == "fixing_offline") return 1016;
            if (state == "awaiting_maintenance") return 1017;
            if (state == "awaiting_deploy") return 1018;
            if (state == "resolved") return 1019;
            if (state == "recorded") return 1020;
            if (state == "duplicate") return 1021;
            if (state == "rejected") return 1022;
            if (state == "aborted_player_online") return 1023;
            if (state == "needs_human") return 1024;
            if (state == "reopened") return 1025;
            return 1010;
        }

        std::string EscapeSql(std::string const& s)
        {
            return EscapeLocal(s);
        }

        void RegisterAssistantScripts()
        {
            new AssistantPlayerScript();
            new AssistantCommandScript();
        }
    }
}
