/*
 * Copyright 2026 Leewheel
 *
 * 鱼桶 —— 自动钓鱼的渔获收纳容器（creature entry 18，木桶外观）
 * By leewheel 2026年12月13日
 *
 * 设计要点（老大 2026-12-13 需求）：
 *   1. 不占 spell.dbc：玩家学会钓鱼后，服务端 hot-patch 往客户端推一个木桶图标按钮，
 *      点它即召唤鱼桶；另提供 /鱼桶 命令兜底。学会钓鱼 = 自动获得召唤能力。
 *   2. 开启自动钓鱼时，鱼桶自动召唤到玩家身旁，不用手动点。
 *   3. 容量 2000 格，界面按下 8x8 = 64 格一页、共 32 页的背包式网格显示。
 *   4. 只有自动钓鱼的拾取流程会写入鱼桶；玩家没有任何把物品放进来的入口，
 *      手动钓上来的鱼照旧进背包。
 *   5. 非战斗、任意地点都能召唤取鱼；取出的物品只进背包，背包放不下就不取。
 *   6. 任务物品（ITEM_CLASS_QUEST）一律不进桶，避免任务被卡死。
 */
#include "CoAFishBucket.h"

#include "AscensionClientLua.h"
#include "Chat.h"
#include "CommandScript.h"
#include "Creature.h"
#include "DatabaseEnv.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "ObjectMgr.h"
#include "PassiveAI.h"
#include "Player.h"
#include "PlayerScript.h"
#include "ScriptMgr.h"
#include "ScriptedGossip.h"
#include "SharedDefines.h"
#include "StringConvert.h"
#include "StringFormat.h"
#include "Log.h"
#include "TemporarySummon.h"
#include "Timer.h"
#include "Tokenize.h"
#include "WorldPacket.h"
#include "WorldSession.h"

#include <algorithm>
#include <array>
#include <string>
#include <string_view>
#include <unordered_map>
#include <vector>

namespace
{
    using namespace Acore::ChatCommands;   // ChatCommandTable / Console::No 位于此命名空间（By leewheel 2026-12-13 编译修复）

    // ==================== 常量 ====================

    constexpr uint32 GOSSIP_TEXT_ID = 9990700;              // npc_text，与 gossip_menu 9997300 对应
    constexpr float SUMMON_DISTANCE = 1.6f;                // 召唤在玩家身旁的距离
    constexpr float FOLLOW_DISTANCE = 2.0f;                // 自动钓鱼期间：鱼桶与玩家允许的最大距离
    constexpr float FOLLOW_OFFSET = 1.2f;                  // 跟随 / 重新放置时的落点距离（保证 < 2 码）
    constexpr float MAX_KEEP_DISTANCE = 100.0f;            // 玩家离超过 100 码，鱼桶自动消失
    constexpr uint32 DISTANCE_CHECK_MS = 2000;             // 距离检查间隔

    constexpr uint32 WINDOW_REQUIREMENT_TYPE = 27;         // 与便携派对拼盘同一通道
    constexpr uint32 WINDOW_REQUIREMENT_ROW = 16267;
    constexpr char WINDOW_TOKEN[] = "COA_FISH_BUCKET_WINDOW";
    constexpr char TRAY_TOKEN[] = "COA_FISH_TRAY";           // 鱼桶 + 自动钓鱼共用的可拖动工具条
    constexpr char BUTTON_TOKEN[] = "COA_FISH_BUCKET_BUTTON";

    constexpr char ADDON_PREFIX[] = "COAFISH";
    constexpr uint16 PAGE_SIZE = 64;                       // 8 x 8

    constexpr uint32 FISHING_SKILL_ID = 356;
    constexpr uint32 FISHING_SPELLS[] = { 51294, 33095, 18248, 7732, 7731, 7620 };

    // 对话菜单动作
    constexpr uint32 ACTION_OPEN = 0;
    constexpr uint32 ACTION_PUT_AWAY = 1;
    constexpr uint32 ACTION_TAKE_BASE = 100;      // 文字兜底：100 + 格子序号

    // ==================== 存储 ====================

    struct BucketSlot
    {
        uint32 Entry = 0;   // 0 表示空格
        uint32 Count = 0;
    };

    struct BucketData
    {
        std::vector<BucketSlot> Slots;
        uint16 Used = 0;
        bool Loaded = false;
    };

    std::unordered_map<ObjectGuid, BucketData> g_bucketData;
    std::unordered_map<ObjectGuid, ObjectGuid> g_summoned;     // 玩家 -> 自己那只鱼桶
    // 玩家 -> 跟随截止时间。自动钓鱼每 10 秒续一次，30 秒没有续就自动失效：
    // 这样即使自动钓鱼被死亡/断线中断、没走到 StopAutoFish，鱼桶也不会一直吊在玩家身上。
    std::unordered_map<ObjectGuid, uint32> g_followUntil;
    constexpr uint32 FOLLOW_TTL_MS = 30 * 1000;

    bool IsFollowing(ObjectGuid guid)
    {
        auto itr = g_followUntil.find(guid);
        return itr != g_followUntil.end() && itr->second > getMSTime();
    }
    std::unordered_map<ObjectGuid, uint32> g_lastFullWarn;      // 桶满提示节流
    std::unordered_map<ObjectGuid, bool> g_buttonKnown;         // 客户端按钮显示状态
    std::unordered_map<ObjectGuid, uint32> g_distanceTimer;     // 距离检查节流
    std::unordered_map<ObjectGuid, uint32> g_buttonTimer;       // 按钮重推节流

    BucketData& GetBucket(Player* player);

    void LoadBucket(Player* player, BucketData& data)
    {
        data.Slots.assign(CoAFishBucket::MaxSlots, BucketSlot{});
        data.Used = 0;
        data.Loaded = true;

        QueryResult result = CharacterDatabase.Query(Acore::StringFormat(
            "SELECT `slot`, `item_entry`, `count` FROM `coa_fish_bucket` WHERE `guid` = {}",
            player->GetGUID().GetCounter()));
        if (!result)
            return;

        do
        {
            Field* fields = result->Fetch();
            uint16 const slot = fields[0].Get<uint16>();
            if (slot >= CoAFishBucket::MaxSlots)
                continue;

            uint32 const entry = fields[1].Get<uint32>();
            if (!entry)
                continue;

            data.Slots[slot].Entry = entry;
            data.Slots[slot].Count = std::max<uint32>(fields[2].Get<uint32>(), 1);
            ++data.Used;
        } while (result->NextRow());
    }

    BucketData& GetBucket(Player* player)
    {
        BucketData& data = g_bucketData[player->GetGUID()];
        if (!data.Loaded)
            LoadBucket(player, data);
        return data;
    }

    void SaveSlot(ObjectGuid guid, uint16 slot, BucketSlot const& data)
    {
        if (!data.Entry || !data.Count)
        {
            CharacterDatabase.Execute(Acore::StringFormat(
                "DELETE FROM `coa_fish_bucket` WHERE `guid` = {} AND `slot` = {}",
                guid.GetCounter(), uint32(slot)));
            return;
        }

        CharacterDatabase.Execute(Acore::StringFormat(
            "REPLACE INTO `coa_fish_bucket` (`guid`, `slot`, `item_entry`, `count`) VALUES ({}, {}, {}, {})",
            guid.GetCounter(), uint32(slot), data.Entry, data.Count));
    }

    std::string ItemName(uint32 entry)
    {
        ItemTemplate const* proto = sObjectMgr->GetItemTemplate(entry);
        if (!proto)
            return Acore::StringFormat("未知物品 #{}", entry);

        if (ItemLocale const* locale = sObjectMgr->GetItemLocale(entry))
        {
            size_t const index = size_t(LOCALE_zhCN);
            if (locale->Name.size() > index && !locale->Name[index].empty())
                return locale->Name[index];
        }
        return proto->Name1;
    }

    // ==================== 客户端通信 ====================

    void SendAddonRaw(Player* player, char const* prefix, std::string const& body)
    {
        if (!player || !player->GetSession())
            return;

        WorldPacket packet;
        ChatHandler::BuildChatPacket(packet, CHAT_MSG_WHISPER, LANG_ADDON, player, player,
            std::string(prefix) + "\t" + body);
        player->SendDirectMessage(&packet);
    }

    void SendAddon(Player* player, std::string const& body)
    {
        SendAddonRaw(player, ADDON_PREFIX, body);
    }

    void SendChat(Player* player, std::string const& text)
    {
        if (!player || !player->GetSession())
            return;

        ChatHandler chat(player->GetSession());
        chat.PSendSysMessage("|cff8b5a2b[鱼桶]|r {}", text);
    }

    // ==================== 窗口界面（热补丁推送到客户端，不落任何客户端文件） ====================

    constexpr char WINDOW_LUA[] = R"lua(
local PREFIX = "COAFISH"
local BUCKET_ENTRY = 18
local PER_PAGE = 64
local COLS, ROWS = 8, 8
local CELL, GAP = 36, 4

local f = CoAFishBucketFrame
local rows = CoAFishBucketRows or {}
CoAFishBucketRows = rows
local currentPage, totalPages = 0, 1

local function send(message)
    SendAddonMessage(PREFIX, message, "WHISPER", UnitName("player"))
end

local function NpcEntry()
    local guid = UnitGUID("npc")
    if not guid or strlen(guid) < 18 then
        return nil
    end
    return tonumber(strsub(guid, 7, 12), 16)
end

if not f then
    f = CreateFrame("Frame", "CoAFishBucketFrame", UIParent)
    f:SetSize(372, 474)
    f:SetPoint("CENTER", 0, 20)
    f:SetFrameStrata("DIALOG")
    f:SetToplevel(true)
    f:EnableMouse(true)
    f:SetMovable(true)
    f:SetClampedToScreen(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    f:SetBackdrop({
        bgFile = "Interface\\AchievementFrame\\UI-Achievement-Parchment-Horizontal",
        edgeFile = "Interface\\AchievementFrame\\UI-Achievement-WoodBorder",
        tile = false, edgeSize = 64,
        insets = { left = 18, right = 18, top = 18, bottom = 18 },
    })
    f:Hide()
    tinsert(UISpecialFrames, "CoAFishBucketFrame")

    local header = f:CreateTexture(nil, "ARTWORK")
    header:SetTexture("Interface\\DialogFrame\\UI-DialogBox-Header")
    header:SetSize(320, 64)
    header:SetPoint("TOP", 0, 14)

    local title = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    title:SetPoint("TOP", header, "TOP", 0, -14)
    title:SetText("鱼桶")
    f.title = title

    local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", -10, -10)

    local cells = {}
    for index = 1, PER_PAGE do
        local column = (index - 1) % COLS
        local row = math.floor((index - 1) / COLS)

        local cell = CreateFrame("Button", nil, f)
        cell:SetSize(CELL, CELL)
        cell:SetPoint("TOPLEFT", f, "TOPLEFT", 24 + column * (CELL + GAP), -(52 + row * (CELL + GAP)))
        cell:SetNormalTexture("Interface\\Buttons\\UI-Quickslot2")
        local border = cell:GetNormalTexture()
        border:SetAllPoints(cell)
        border:SetVertexColor(0.75, 0.62, 0.42)

        local icon = cell:CreateTexture(nil, "ARTWORK")
        icon:SetPoint("TOPLEFT", 2, -2)
        icon:SetPoint("BOTTOMRIGHT", -2, 2)
        cell.icon = icon

        local count = cell:CreateFontString(nil, "OVERLAY", "NumberFontNormalSmall")
        count:SetPoint("BOTTOMRIGHT", 3, -3)
        cell.count = count

        cell:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
        cell:SetScript("OnEnter", function(self)
            if not self.entry then
                return
            end
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetHyperlink("item:" .. self.entry)
            if self.stack and self.stack > 1 then
                GameTooltip:AddLine("数量：" .. self.stack, 1, 1, 1)
            end
            GameTooltip:AddLine("点击取出到背包", 0.6, 0.8, 1)
            GameTooltip:Show()
        end)
        cell:SetScript("OnLeave", function()
            GameTooltip:Hide()
        end)
        cell:SetScript("OnClick", function(self)
            if self.entry then
                send("TAKE " .. self.slot)
            end
        end)

        cells[index] = cell
    end
    f.cells = cells

    local prev = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    prev:SetSize(70, 22)
    prev:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 26, 16)
    prev:SetText("上一页")
    prev:SetScript("OnClick", function()
        if currentPage > 0 then
            send("PAGE " .. (currentPage - 1))
        end
    end)

    local next = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    next:SetSize(70, 22)
    next:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -26, 16)
    next:SetText("下一页")
    next:SetScript("OnClick", function()
        if currentPage + 1 < totalPages then
            send("PAGE " .. (currentPage + 1))
        end
    end)

    local pageText = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    pageText:SetPoint("BOTTOM", f, "BOTTOM", 0, 22)
    f.pageText = pageText

    f:SetScript("OnHide", function()
        if GossipFrame:IsShown() then
            CloseGossip()
        end
    end)

    local events = CreateFrame("Frame")
    events:RegisterEvent("CHAT_MSG_ADDON")
    events:RegisterEvent("GET_ITEM_INFO_RECEIVED")
    events:RegisterEvent("GOSSIP_SHOW")
    events:RegisterEvent("GOSSIP_CLOSED")
    events:SetScript("OnEvent", function(_, event, ...)
        if event == "GET_ITEM_INFO_RECEIVED" then
            if f:IsShown() then
                f:Refresh()
            end
            return
        end

        if event == "GOSSIP_SHOW" then
            if NpcEntry() == BUCKET_ENTRY then
                f:Show()
                send("PAGE 0")
            end
            return
        end

        if event == "GOSSIP_CLOSED" then
            if f:IsShown() then
                f:Hide()
            end
            return
        end

        local prefix, text, channel, sender = ...
        if prefix ~= PREFIX or channel ~= "WHISPER" or sender ~= UnitName("player") then
            return
        end

        -- 服务端每发一页都先来一条 BEGIN：先把这一页的旧格子清空，再用后面的 ROW 填。
        -- 不这么做的话，取走物品后服务端不再为那一格发 ROW，客户端会把已经空掉的格子
        -- 一直画着，点下去才提示"这一格是空的"。By leewheel 2026-12-14
        if strsub(text, 1, 5) == "BEGIN" then
            local _, page = strsplit("\t", text)
            page = tonumber(page) or 0
            for index = 0, PER_PAGE - 1 do
                rows[page * PER_PAGE + index] = nil
            end
            return
        end

        if strsub(text, 1, 4) == "ROW\t" then
            local _, slot, entry, count = strsplit("\t", text)
            slot = tonumber(slot)
            entry = tonumber(entry)
            count = tonumber(count)
            if slot and entry and entry > 0 then
                rows[slot] = { entry = entry, count = count or 1 }
            elseif slot then
                rows[slot] = nil
            end
            return
        end

        if strsub(text, 1, 4) == "PAGE" then
            local _, page, pages, used, max = strsplit("\t", text)
            currentPage = tonumber(page) or 0
            totalPages = math.max(tonumber(pages) or 1, 1)
            f:Refresh()
            f.pageText:SetText(string.format("第 %d / %d 页　已存 %s / %s 格",
                currentPage + 1, totalPages, tostring(used), tostring(max)))
            return
        end

        if strsub(text, 1, 4) == "MSG\t" then
            local _, body = strsplit("\t", text)
            DEFAULT_CHAT_FRAME:AddMessage("|cff8b5a2b[鱼桶]|r " .. tostring(body))
            return
        end

        if text == "CLOSE" then
            f:Hide()
        end
    end)

    f.Refresh = function(self)
        for index = 1, PER_PAGE do
            local cell = self.cells[index]
            local slot = currentPage * PER_PAGE + (index - 1)
            local data = rows[slot]
            cell.slot = slot

            if data then
                local name, _, _, _, _, _, _, _, _, texture = GetItemInfo(data.entry)
                cell.entry = data.entry
                cell.stack = data.count
                cell.icon:SetTexture(texture or "Interface\\Icons\\INV_Misc_QuestionMark")
                cell.icon:Show()
                if data.count > 1 then
                    cell.count:SetText(data.count)
                else
                    cell.count:SetText("")
                end
            else
                cell.entry = nil
                cell.stack = nil
                cell.icon:SetTexture(nil)
                cell.icon:Hide()
                cell.count:SetText("")
            end
        end
    end

    f:SetScript("OnShow", function(self)
        self:Refresh()
    end)
end

f:Show()
)lua";

    // 客户端工具条：鱼桶 + 自动钓鱼两个图标放进同一个可拖动框架，一起移动。
    // 拖动方式 Shift + 右键；松手后把位置报给服务端存进角色库（coa_fish_tray），下次登录原样复原。
    // 服务端会在脚本开头拼一行 `local SAVED_X, SAVED_Y = <x>, <y>`。
    // By leewheel 2026-12-14
    constexpr char TRAY_LUA[] = R"lua(
local BUCKET_PREFIX = "COAFISH"
local FISH_PREFIX = "COAAF"
local FISHING_SPELLS = { 51294, 33095, 18248, 7732, 7731, 7620 }

local function Send(prefix, body)
    SendAddonMessage(prefix, body, "WHISPER", UnitName("player"))
end

local tray = CoAFishTray

if not tray then
    tray = CreateFrame("Frame", "CoAFishTray", UIParent)
    tray:SetSize(64, 30)
    tray:SetFrameStrata("MEDIUM")
    tray:SetMovable(true)
    tray:SetClampedToScreen(true)

    if SAVED_X and SAVED_Y then
        tray:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", SAVED_X, SAVED_Y)
    else
        -- 默认落在小地图左边缘外侧，让开各家插件图标挤的那一列
        tray:SetPoint("TOPRIGHT", Minimap, "TOPLEFT", -46, 0)
    end

    local function StartDrag()
        tray.moving = true
        tray:StartMoving()
    end

    local function FinishDrag()
        if not tray.moving then
            return
        end
        tray.moving = false
        tray:StopMovingOrSizing()

        local left, bottom = tray:GetLeft(), tray:GetBottom()
        if not left or not bottom then
            return
        end

        -- 统一锚到屏幕左下角，换分辨率也不会跑偏
        left, bottom = math.floor(left + 0.5), math.floor(bottom + 0.5)
        tray:ClearAllPoints()
        tray:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", left, bottom)
        Send(BUCKET_PREFIX, "POS\t" .. left .. "\t" .. bottom)
    end

    -- 右键松手可能落在别的框架上，收不到 OnMouseUp，这里兜底收尾
    tray:SetScript("OnUpdate", function(self)
        if self.moving and not IsMouseButtonDown("RightButton") then
            FinishDrag()
        end
    end)

    local function MakeIcon(index, texture)
        local button = CreateFrame("Button", nil, tray)
        button:SetSize(30, 30)
        button:SetPoint("BOTTOMLEFT", tray, "BOTTOMLEFT", (index - 1) * 34, 0)
        button:SetNormalTexture(texture)
        local normal = button:GetNormalTexture()
        if normal then
            normal:SetAllPoints(button)
        end
        button:SetPushedTexture("Interface\\Buttons\\UI-Quickslot-Depress")
        button:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
        button:RegisterForClicks("LeftButtonUp")
        button:SetScript("OnMouseDown", function(_, mouseButton)
            if mouseButton == "RightButton" and IsShiftKeyDown() then
                StartDrag()
            end
        end)
        button:SetScript("OnMouseUp", function()
            FinishDrag()
        end)
        button:SetScript("OnLeave", function()
            GameTooltip:Hide()
        end)
        return button
    end

    local bucket = MakeIcon(1, "Interface\\Icons\\INV_Misc_Fish_03")
    bucket:SetScript("OnClick", function()
        Send(BUCKET_PREFIX, "SUMMON")
    end)
    bucket:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:AddLine("鱼桶")
        GameTooltip:AddLine("左键：召唤鱼桶并打开", 1, 1, 1)
        GameTooltip:AddLine("Shift+右键拖动可换位置", 0.7, 0.7, 0.7)
        GameTooltip:Show()
    end)
    tray.bucket = bucket

    local fishing = MakeIcon(2, "Interface\\Icons\\Trade_Fishing")
    local activeBorder = fishing:CreateTexture(nil, "OVERLAY")
    activeBorder:SetTexture("Interface\\Buttons\\UI-Quickslot2")
    activeBorder:SetAllPoints(fishing)
    activeBorder:SetVertexColor(0.2, 1, 0.2)
    activeBorder:Hide()
    fishing.activeBorder = activeBorder

    fishing:SetScript("OnClick", function(self)
        if self.ready then
            Send(FISH_PREFIX, "TOGGLE")
        end
    end)
    fishing:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:AddLine("自动钓鱼")
        if self.active then
            GameTooltip:AddLine("运行中：点一下关闭", 0.2, 1, 0.2)
        elseif self.ready then
            GameTooltip:AddLine("就绪：点一下开始", 1, 1, 1)
        else
            GameTooltip:AddLine("条件不足：需要学会钓鱼、带着鱼竿、非战斗非死亡", 1, 0.35, 0.35)
        end
        GameTooltip:AddLine("Shift+右键拖动可换位置", 0.7, 0.7, 0.7)
        GameTooltip:Show()
    end)
    tray.fishing = fishing

    local function HasFishingSpell()
        for index = 1, #FISHING_SPELLS do
            if IsSpellKnown(FISHING_SPELLS[index]) then
                return true
            end
        end
        return false
    end

    local function IsFishingPoleLink(link)
        if not link then
            return false
        end
        local _, _, _, _, _, classID, subClassID = GetItemInfo(link)
        return classID == 2 and subClassID == 20
    end

    local function HasFishingPole()
        for bag = 0, 4 do
            for slot = 1, GetContainerNumSlots(bag) do
                if IsFishingPoleLink(GetContainerItemLink(bag, slot)) then
                    return true
                end
            end
        end
        return IsFishingPoleLink(GetInventoryItemLink("player", 16))
    end

    local function Refresh()
        local active = (tray.active == true)
        local ready = HasFishingSpell() and HasFishingPole()
            and not UnitAffectingCombat("player") and not UnitIsDeadOrGhost("player")

        fishing.active = active
        fishing.ready = active or ready
        fishing:SetAlpha((active or ready) and 1 or 0.4)

        if active then
            activeBorder:Show()
        else
            activeBorder:Hide()
        end
    end
    tray.Refresh = Refresh

    local events = CreateFrame("Frame")
    events:RegisterEvent("PLAYER_ENTERING_WORLD")
    events:RegisterEvent("PLAYER_REGEN_DISABLED")
    events:RegisterEvent("PLAYER_REGEN_ENABLED")
    events:RegisterEvent("BAG_UPDATE")
    events:RegisterEvent("SPELLS_CHANGED")
    events:RegisterEvent("CHAT_MSG_ADDON")
    events:SetScript("OnEvent", function(_, event, ...)
        if event == "CHAT_MSG_ADDON" then
            local prefix, text, channel, sender = ...
            if prefix ~= FISH_PREFIX or channel ~= "WHISPER" or sender ~= UnitName("player") then
                return
            end
            if text == "STATE 1" then
                tray.active = true
                Refresh()
            elseif text == "STATE 0" then
                tray.active = false
                Refresh()
            end
            return
        end
        Refresh()
    end)

    local ticker = CreateFrame("Frame")
    ticker:SetScript("OnUpdate", function(self, elapsed)
        self.acc = (self.acc or 0) + elapsed
        if self.acc < 1 then
            return
        end
        self.acc = 0
        Refresh()
    end)
end

tray:Show()
if tray.Refresh then
    tray.Refresh()
end
)lua";

    constexpr char HIDE_TRAY_LUA[] = R"lua(
if CoAFishTray then
    CoAFishTray:Hide()
end
)lua";

    // 旧版是三个独立图标（鱼桶 / 自动钓鱼 / 运行状态），老会话里还挂着，升级后一起收掉
    constexpr char HIDE_OLD_BUCKET_BUTTON_LUA[] = R"lua(
if CoAFishBucketButton then
    CoAFishBucketButton:Hide()
end
)lua";

    constexpr char HIDE_OLD_AUTOFISH_UI_LUA[] = R"lua(
if CoAAutoFishButton then
    CoAAutoFishButton:Hide()
end
if CoAAutoFishState then
    CoAAutoFishState:Hide()
end
)lua";

    void PushWindowLua(Player* player)
    {
        RunAscensionClientLua(player, { WINDOW_REQUIREMENT_TYPE, WINDOW_REQUIREMENT_ROW, WINDOW_TOKEN, WINDOW_LUA });
    }

    // ==================== 工具条位置存档 ====================
    // 存在角色库 coa_fish_tray 里，跟着角色走：换机器、换分辨率都原样复原。
    // 表不存在时只用默认位置，不报错、不影响运行。

    struct TrayLayout
    {
        bool Loaded = false;
        bool HasSaved = false;
        int32 X = 0;
        int32 Y = 0;
    };

    std::unordered_map<ObjectGuid, TrayLayout> g_trayLayout;

    bool HasTrayTable()
    {
        static int8 cached = -1;
        if (cached < 0)
        {
            cached = CharacterDatabase.Query(
                "SELECT 1 FROM information_schema.TABLES WHERE TABLE_SCHEMA = DATABASE() "
                "AND TABLE_NAME = 'coa_fish_tray'") ? 1 : 0;
            if (!cached)
                LOG_WARN("coa", "Character table coa_fish_tray is missing: fishing tray position will not persist");
        }
        return cached == 1;
    }

    TrayLayout& GetTrayLayout(Player* player)
    {
        TrayLayout& layout = g_trayLayout[player->GetGUID()];
        if (layout.Loaded)
            return layout;

        layout.Loaded = true;
        if (!HasTrayTable())
            return layout;

        if (QueryResult result = CharacterDatabase.Query(Acore::StringFormat(
                "SELECT `pos_x`, `pos_y` FROM `coa_fish_tray` WHERE `guid` = {}",
                player->GetGUID().GetCounter())))
        {
            Field* fields = result->Fetch();
            layout.X = fields[0].Get<int32>();
            layout.Y = fields[1].Get<int32>();
            layout.HasSaved = true;
        }
        return layout;
    }

    void SaveTrayLayout(Player* player, int32 x, int32 y)
    {
        TrayLayout& layout = GetTrayLayout(player);
        layout.HasSaved = true;
        layout.X = x;
        layout.Y = y;

        if (!HasTrayTable())
            return;

        CharacterDatabase.Execute(Acore::StringFormat(
            "REPLACE INTO `coa_fish_tray` (`guid`, `pos_x`, `pos_y`) VALUES ({}, {}, {})",
            player->GetGUID().GetCounter(), x, y));
    }

    // force = true 时无条件下发一次：客户端 /reload 会清掉热补丁注入的界面，靠它把工具条补回来
    void UpdateButton(Player* player, bool force = false)
    {
        if (!player || !player->GetSession())
            return;

        bool const unlocked = CoAFishBucket::IsUnlocked(player);
        bool& known = g_buttonKnown[player->GetGUID()];

        // 没解锁就保证工具条是隐藏的，不清状态也不反复下发
        if (!unlocked)
        {
            if (!known)
                return;
            known = false;
            RunAscensionClientLua(player, { WINDOW_REQUIREMENT_TYPE, WINDOW_REQUIREMENT_ROW, TRAY_TOKEN,
                HIDE_TRAY_LUA });
            return;
        }

        if (!force && known)
            return;
        known = true;
        CoAFishBucket::PushTray(player);
    }

    // ==================== 页面数据 ====================

    void SendPage(Player* player, uint16 page)
    {
        BucketData& data = GetBucket(player);

        uint32 const totalPages = std::max<uint32>((data.Used + PAGE_SIZE - 1) / PAGE_SIZE, 1);
        if (page >= totalPages)
            page = uint16(totalPages - 1);

        // BEGIN 让客户端先清空这一页的旧格子再填 ROW。
        // 只发"有东西的格子"是不够的：取走物品后那一格不再出现在 ROW 里，
        // 客户端会把图标一直留着，点下去才发现是空的。By leewheel 2026-12-14
        SendAddon(player, Acore::StringFormat("BEGIN\t{}", uint32(page)));

        for (uint16 index = 0; index < PAGE_SIZE; ++index)
        {
            uint16 const slot = page * PAGE_SIZE + index;
            if (slot >= CoAFishBucket::MaxSlots)
                break;

            BucketSlot const& item = data.Slots[slot];
            if (!item.Entry || !item.Count)
                continue;

            // 物品名不带：客户端用 GetItemInfo 自己取，带上只会让这条包更长（插件消息上限 255 字节）
            SendAddon(player, Acore::StringFormat("ROW\t{}\t{}\t{}",
                uint32(slot), item.Entry, item.Count));
        }

        SendAddon(player, Acore::StringFormat("PAGE\t{}\t{}\t{}\t{}",
            uint32(page), totalPages, uint32(data.Used), uint32(CoAFishBucket::MaxSlots)));
    }

    // ==================== 取物 ====================

    void Reply(Player* player, bool useAddon, std::string const& text)
    {
        if (useAddon)
            SendAddon(player, "MSG\t" + text);
        else
            SendChat(player, text);
    }

    // useAddon = true 走窗口界面（带页面刷新）；false 走 gossip 文字兜底
    void TakeSlot(Player* player, uint16 slot, bool useAddon)
    {
        if (slot >= CoAFishBucket::MaxSlots)
            return;

        BucketData& data = GetBucket(player);
        BucketSlot& item = data.Slots[slot];
        if (!item.Entry || !item.Count)
        {
            Reply(player, useAddon, "这一格是空的。");
            return;
        }

        ItemTemplate const* proto = sObjectMgr->GetItemTemplate(item.Entry);
        if (!proto)
        {
            Reply(player, useAddon, Acore::StringFormat("物品 #{} 已不存在，请联系管理员。", item.Entry));
            return;
        }

        // 背包必须整堆放得下才取，避免半堆残留
        ItemPosCountVec dest;
        uint32 noSpace = 0;
        InventoryResult result = player->CanStoreNewItem(NULL_BAG, NULL_SLOT, dest, item.Entry, item.Count, &noSpace);
        if (result != EQUIP_ERR_OK || noSpace > 0)
        {
            Reply(player, useAddon, Acore::StringFormat("背包放不下 {} 个{}，先清一下背包。", item.Count, ItemName(item.Entry)));
            return;
        }

        Item* newItem = player->StoreNewItem(dest, item.Entry, true, 0);
        if (!newItem)
        {
            Reply(player, useAddon, "取出失败，请再试一次。");
            return;
        }

        player->SendNewItem(newItem, item.Count, true, false);
        Reply(player, useAddon, Acore::StringFormat("取出 {} x{}。", ItemName(item.Entry), item.Count));

        item.Entry = 0;
        item.Count = 0;
        if (data.Used)
            --data.Used;

        SaveSlot(player->GetGUID(), slot, item);

        if (useAddon)
            SendPage(player, uint16(slot / PAGE_SIZE));
    }

    // ==================== 召唤 ====================

    Creature* FindSummon(Player* player)
    {
        auto itr = g_summoned.find(player->GetGUID());
        if (itr == g_summoned.end())
            return nullptr;

        Creature* creature = player->GetMap()->GetCreature(itr->second);
        if (!creature)
        {
            g_summoned.erase(itr);
            return nullptr;
        }
        return creature;
    }

    // 把鱼桶挪到玩家身边（自动钓鱼期间由距离检查每 2 秒纠正一次）
    void MoveBucketNextTo(Player* player, Creature* creature)
    {
        if (!player || !creature)
            return;

        float x, y, z;
        player->GetClosePoint(x, y, z, 0.0f, FOLLOW_OFFSET);
        player->UpdateGroundPositionZ(x, y, z);

        creature->NearTeleportTo(x, y, z, creature->GetOrientation());
        creature->SetHomePosition(x, y, z, creature->GetOrientation());
    }

    void OpenWindow(Player* player, Creature* creature)
    {
        if (!player || !creature)
            return;

        PushWindowLua(player);
        SendGossipMenuFor(player, GOSSIP_TEXT_ID, creature->GetGUID());
    }

    // ==================== 对话脚本 ====================

    class npc_coa_fish_bucket : public CreatureScript
    {
    public:
        npc_coa_fish_bucket() : CreatureScript("npc_coa_fish_bucket") { }

        // 鱼桶只是个容器，站着不动、不还手
        CreatureAI* GetAI(Creature* creature) const override
        {
            return new PassiveAI(creature);
        }

        bool OnGossipHello(Player* player, Creature* creature) override
        {
            if (creature->GetOwnerGUID() != player->GetGUID())
            {
                SendChat(player, "这不是你的鱼桶。");
                CloseGossipMenuFor(player);
                return true;
            }

            if (!CoAFishBucket::IsUnlocked(player))
            {
                SendChat(player, "要先学会钓鱼才能用鱼桶。");
                CloseGossipMenuFor(player);
                return true;
            }

            ClearGossipMenuFor(player);
            AddGossipItemFor(player, GOSSIP_ICON_CHAT, "打开鱼桶", GOSSIP_SENDER_MAIN, ACTION_OPEN);
            AddGossipItemFor(player, GOSSIP_ICON_CHAT, "收起来", GOSSIP_SENDER_MAIN, ACTION_PUT_AWAY);

            // 客户端拿不到热补丁界面时，用文字菜单兜底，保证玩家总能把鱼取出来
            bool const hotPatch = GetAscensionClientLuaRoute(player->GetSession()->GetAccountId())
                == AscensionClientLuaRoute::HotPatch;
            if (!hotPatch)
            {
                BucketData& data = GetBucket(player);
                uint16 shown = 0;
                for (uint16 slot = 0; slot < CoAFishBucket::MaxSlots && shown < 8; ++slot)
                {
                    BucketSlot const& item = data.Slots[slot];
                    if (!item.Entry || !item.Count)
                        continue;

                    std::string text = Acore::StringFormat("取出　{}　x{}", ItemName(item.Entry), item.Count);
                    if (text.size() > 72)
                        text = text.substr(0, 72);
                    AddGossipItemFor(player, GOSSIP_ICON_MONEY_BAG, text, GOSSIP_SENDER_MAIN,
                        ACTION_TAKE_BASE + slot);
                    ++shown;
                }
                if (data.Used > shown)
                    AddGossipItemFor(player, GOSSIP_ICON_CHAT, "……还有更多，取走一些再来看",
                        GOSSIP_SENDER_MAIN, ACTION_OPEN);
            }

            OpenWindow(player, creature);
            return true;
        }

        bool OnGossipSelect(Player* player, Creature* creature, uint32 /*sender*/, uint32 action) override
        {
            CloseGossipMenuFor(player);

            if (creature->GetOwnerGUID() != player->GetGUID())
                return true;

            // 文字兜底菜单：直接按格子取，取完重新列一次
            if (action >= ACTION_TAKE_BASE)
            {
                TakeSlot(player, uint16(action - ACTION_TAKE_BASE), false);
                return OnGossipHello(player, creature);
            }

            if (action == ACTION_OPEN)
            {
                OpenWindow(player, creature);
                return true;
            }

            if (action == ACTION_PUT_AWAY)
            {
                CoAFishBucket::Despawn(player);
                SendAddon(player, "CLOSE");
                SendChat(player, "鱼桶已收起。");
            }
            return true;
        }
    };

    // ==================== 玩家脚本 ====================

    class CoAFishBucketPlayerScript : public PlayerScript
    {
    public:
        CoAFishBucketPlayerScript() : PlayerScript("coa_fish_bucket_player",
            { PLAYERHOOK_ON_LOGIN, PLAYERHOOK_ON_LOGOUT, PLAYERHOOK_CAN_PLAYER_USE_PRIVATE_CHAT,
              PLAYERHOOK_ON_UPDATE, PLAYERHOOK_ON_UPDATE_FISHING_SKILL })
        {
        }

        void OnPlayerUpdate(Player* player, uint32 diff) override
        {
            if (player->GetSession()->IsHeadlessBot())
                return;

            ObjectGuid const guid = player->GetGUID();

            // 学会钓鱼后客户端要有一个召唤按钮；/reload 会清掉热补丁注入的界面，所以每 60 秒补推一次
            uint32& buttonTimer = g_buttonTimer[guid];
            buttonTimer += diff;
            if (buttonTimer >= 60 * 1000)
            {
                buttonTimer = 0;
                UpdateButton(player, true);
            }

            if (g_summoned.find(guid) == g_summoned.end())
            {
                g_distanceTimer.erase(guid);
                return;
            }

            uint32& timer = g_distanceTimer[guid];
            timer += diff;
            if (timer < DISTANCE_CHECK_MS)
                return;
            timer = 0;

            Creature* creature = FindSummon(player);
            if (!creature)
                return;

            // 自动钓鱼期间：鱼桶跟着玩家走，超过 2 码就拉回身边，不会因为走远而消失
            if (IsFollowing(guid))
            {
                if (player->GetDistance(creature) > FOLLOW_DISTANCE)
                    MoveBucketNextTo(player, creature);
                return;
            }

            // 手动召唤的鱼桶固定原地不动；玩家一走远它就消失
            if (player->GetDistance(creature) > MAX_KEEP_DISTANCE)
            {
                creature->DespawnOrUnsummon();
                g_summoned.erase(guid);
                SendChat(player, "你已离开鱼桶超过 100 码，它自行消失了。需要时再召唤一个。");
            }
        }

        void OnPlayerLogin(Player* player) override
        {
            if (player->GetSession()->IsHeadlessBot())
                return;

            UpdateButton(player);
        }

        void OnPlayerLogout(Player* player) override
        {
            ObjectGuid const guid = player->GetGUID();

            if (Creature* creature = FindSummon(player))
                creature->DespawnOrUnsummon();
            g_summoned.erase(guid);
            g_bucketData.erase(guid);
            g_lastFullWarn.erase(guid);
            g_buttonKnown.erase(guid);
            g_distanceTimer.erase(guid);
            g_buttonTimer.erase(guid);
            g_followUntil.erase(guid);
            g_trayLayout.erase(guid);
        }

        bool OnPlayerUpdateFishingSkill(Player* player, int32 /*skill*/, int32 /*zone_skill*/,
            int32 /*chance*/, int32 /*roll*/) override
        {
            if (!player->GetSession()->IsHeadlessBot())
                UpdateButton(player);
            return true;
        }

        bool OnPlayerCanUseChat(Player* player, uint32 type, uint32 language, std::string& message,
            Player* receiver) override
        {
            std::string const prefix = std::string(ADDON_PREFIX) + "\t";
            if (type != CHAT_MSG_WHISPER || language != LANG_ADDON || receiver != player ||
                message.compare(0, prefix.size(), prefix) != 0)
                return true;

            HandleAddon(player, message.substr(prefix.size()));
            return false;
        }

    private:
        static void HandleAddon(Player* player, std::string const& body)
        {
            // 空格或制表符都当分隔：POS 那条用 \t 分隔三个字段，别的命令仍是 "ACTION ARG"
            std::size_t const space = body.find_first_of(" \t");
            std::string const action = body.substr(0, space);
            std::string const argument = space == std::string::npos ? std::string() : body.substr(space + 1);

            if (action == "SUMMON")
            {
                CoAFishBucket::SummonNear(player);
                return;
            }

            // 工具条拖完上报位置：POS<tab>x<tab>y（相对屏幕左下角），存角色库
            if (action == "POS")
            {
                std::vector<std::string_view> parts = Acore::Tokenize(argument, '\t', false);
                if (parts.size() == 2)
                {
                    int32 const x = std::clamp(Acore::StringTo<int32>(parts[0]).value_or(0), -4000, 4000);
                    int32 const y = std::clamp(Acore::StringTo<int32>(parts[1]).value_or(0), -4000, 4000);
                    SaveTrayLayout(player, x, y);
                }
                return;
            }

            if (action == "PAGE")
            {
                SendPage(player, uint16(Acore::StringTo<uint32>(argument).value_or(0)));
                return;
            }

            if (action == "TAKE")
            {
                TakeSlot(player, uint16(Acore::StringTo<uint32>(argument).value_or(CoAFishBucket::MaxSlots)), true);
                return;
            }
        }
    };

    // ==================== 命令（兜底） ====================
    class CoAFishBucketCommandScript : public CommandScript
    {
    public:
        CoAFishBucketCommandScript() : CommandScript("coa_fish_bucket_command") { }

        ChatCommandTable GetCommands() const override
        {
            static ChatCommandTable commands =
            {
                { "鱼桶", HandleFishBucket, SEC_PLAYER, Console::No },
            };
            return commands;
        }

        static bool HandleFishBucket(ChatHandler* handler)
        {
            Player* player = handler->GetPlayer();
            if (!player)
                return false;

            CoAFishBucket::SummonNear(player);
            return true;
        }
    };
}

// ==================== 对外实现 ====================

namespace CoAFishBucket
{
    bool IsUnlocked(Player* player)
    {
        if (!player)
            return false;
        if (player->GetSkillValue(FISHING_SKILL_ID) > 0)
            return true;
        for (uint32 spell : FISHING_SPELLS)
            if (player->HasSpell(spell))
                return true;
        return false;
    }

    bool TryStoreCatch(Player* player, uint32 itemEntry, uint32 count, uint32& stored)
    {
        stored = 0;
        if (!player || !itemEntry || !count)
            return false;

        ItemTemplate const* proto = sObjectMgr->GetItemTemplate(itemEntry);
        if (!proto)
            return false;

        // 任务物品必须留在背包，进了桶会让任务卡死
        if (proto->Class == ITEM_CLASS_QUEST)
            return false;

        BucketData& data = GetBucket(player);
        uint32 const maxStack = proto->Stackable ? proto->Stackable : 1;

        // 先试算总容量：整堆放得下才动数据，避免半堆残留
        uint32 capacity = 0;
        for (uint16 slot = 0; slot < MaxSlots && capacity < count; ++slot)
        {
            BucketSlot const& item = data.Slots[slot];
            if (!item.Entry)
                capacity += maxStack;
            else if (item.Entry == itemEntry && item.Count < maxStack)
                capacity += maxStack - item.Count;
        }

        if (capacity < count)
        {
            uint32 const now = getMSTime();
            uint32& lastWarn = g_lastFullWarn[player->GetGUID()];
            if (!lastWarn || getMSTimeDiff(lastWarn, now) > 60 * 1000)
            {
                lastWarn = now;
                SendChat(player, "鱼桶已满（2000 格），多的渔获只能进背包。");
            }
            return false;
        }

        // 先把已有的堆叠补满
        uint32 remaining = count;
        for (uint16 slot = 0; slot < MaxSlots && remaining; ++slot)
        {
            BucketSlot& item = data.Slots[slot];
            if (item.Entry != itemEntry || item.Count >= maxStack)
                continue;

            uint32 const add = std::min(maxStack - item.Count, remaining);
            item.Count += add;
            remaining -= add;
            SaveSlot(player->GetGUID(), slot, item);
        }

        // 再占新格子
        for (uint16 slot = 0; slot < MaxSlots && remaining; ++slot)
        {
            BucketSlot& item = data.Slots[slot];
            if (item.Entry)
                continue;

            uint32 const add = std::min(maxStack, remaining);
            item.Entry = itemEntry;
            item.Count = add;
            remaining -= add;
            ++data.Used;
            SaveSlot(player->GetGUID(), slot, item);
        }

        stored = count - remaining;
        return remaining == 0;
    }

    void SummonNear(Player* player, bool openWindow)
    {
        if (!player || !player->IsInWorld())
            return;

        if (!IsUnlocked(player))
        {
            SendChat(player, "要先学会钓鱼才能用鱼桶。");
            return;
        }

        if (player->isDead())
        {
            SendChat(player, "死亡状态下不能召唤鱼桶。");
            return;
        }

        if (player->IsInCombat())
        {
            SendChat(player, "战斗中不能召唤鱼桶。");
            return;
        }

        // 已经有鱼桶：离得近就直接打开，离太远就让旧的消失后重新放一个
        // （鱼桶固定在原地不动，不跟着玩家跑）
        if (Creature* existing = FindSummon(player))
        {
            if (player->GetDistance(existing) <= MAX_KEEP_DISTANCE)
            {
                if (openWindow)
                    OpenWindow(player, existing);
                else
                    SendChat(player, "鱼桶就在旁边，右键它就能取鱼。");
                return;
            }

            existing->DespawnOrUnsummon();
            g_summoned.erase(player->GetGUID());
        }

        float x, y, z;
        // 自动钓鱼期间必须落在 2 码内，用更近的跟随落点；手动召唤保持原来的手感
        float const distance = IsFollowing(player->GetGUID()) ? FOLLOW_OFFSET : SUMMON_DISTANCE;
        player->GetClosePoint(x, y, z, 0.0f, distance);
        player->UpdateGroundPositionZ(x, y, z);

        // 不设自动消失时间：靠"离开 100 码"和"玩家登出"两处收尾，
        // 这样长时间挂自动钓鱼时鱼桶一直留在旁边
        TempSummon* summon = player->SummonCreature(CreatureEntry, x, y, z, player->GetOrientation(),
            TEMPSUMMON_MANUAL_DESPAWN, 0);
        if (!summon)
        {
            SendChat(player, "召唤鱼桶失败，换个位置再试。");
            return;
        }

        summon->SetOwnerGUID(player->GetGUID());
        g_summoned[player->GetGUID()] = summon->GetGUID();

        if (openWindow)
            OpenWindow(player, summon);
        else
            SendChat(player, "鱼桶已放在你身边，随时右键打开取鱼。");
    }

    void Despawn(Player* player)
    {
        if (!player)
            return;

        if (Creature* creature = FindSummon(player))
            creature->DespawnOrUnsummon();
        g_summoned.erase(player->GetGUID());
        g_followUntil.erase(player->GetGUID());
    }

    void SetFollowing(Player* player, bool following)
    {
        if (!player)
            return;

        if (following)
            g_followUntil[player->GetGUID()] = getMSTime() + FOLLOW_TTL_MS;
        else
            g_followUntil.erase(player->GetGUID());
    }

    void EnsureSummon(Player* player)
    {
        if (!player || !player->IsInWorld() || player->isDead())
            return;

        // 自动钓鱼期间鱼桶必须一直在、而且在手边：先打上跟随标记，
        // 之后的 2 秒距离检查会负责把它拉回 2 码内，不再"走远就消失"。
        SetFollowing(player, true);

        if (Creature* existing = FindSummon(player))
        {
            if (player->GetDistance(existing) > FOLLOW_DISTANCE)
                MoveBucketNextTo(player, existing);
            return;
        }

        // 新建要走战斗检查：战斗中不放新桶（旧桶这会儿还在跟着）
        if (player->IsInCombat())
            return;

        SummonNear(player, false);
    }

    void SendAutoFishState(Player* player, bool active)
    {
        if (!player || !player->GetSession())
            return;

        // 工具条监听 COAAF 前缀：STATE 1 点亮自动钓鱼图标，STATE 0 熄灭
        SendAddonRaw(player, "COAAF", active ? "STATE 1" : "STATE 0");
    }

    void PushTray(Player* player)
    {
        if (!player || !player->GetSession())
            return;

        if (!IsUnlocked(player))
            return;

        TrayLayout& layout = GetTrayLayout(player);
        std::string script;
        if (layout.HasSaved)
            script = Acore::StringFormat("local SAVED_X, SAVED_Y = {}, {}\n", layout.X, layout.Y);
        else
            script = "local SAVED_X, SAVED_Y = nil, nil\n";
        script += TRAY_LUA;

        RunAscensionClientLua(player, { WINDOW_REQUIREMENT_TYPE, WINDOW_REQUIREMENT_ROW, TRAY_TOKEN, script });

        // 老会话里还挂着旧版那几个独立图标，顺手收掉（新登录本来就没有）
        RunAscensionClientLua(player, { WINDOW_REQUIREMENT_TYPE, WINDOW_REQUIREMENT_ROW,
            "COA_FISH_BUCKET_BUTTON", HIDE_OLD_BUCKET_BUTTON_LUA });
        RunAscensionClientLua(player, { WINDOW_REQUIREMENT_TYPE, WINDOW_REQUIREMENT_ROW,
            "COA_AUTOFISH_UI", HIDE_OLD_AUTOFISH_UI_LUA });
    }
}

void AddSC_CoAFishBucket()
{
    new npc_coa_fish_bucket();
    new CoAFishBucketPlayerScript();
    new CoAFishBucketCommandScript();
}
//End By leewheel
