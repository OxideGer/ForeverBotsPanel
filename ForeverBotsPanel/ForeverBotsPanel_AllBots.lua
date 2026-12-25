-- ForeverBots Panel: All Bots (ForeverBots Remote, group orders: GROUP_* in ForeverBotsPanel_Remote.lua).
--
-- "All Bots" are your own bots logged in as bots in your current party or raid (all subgroups), your other characters played as
-- bots too (Distribute Gear and Share Quest Items leave those out); never players, your own character or other players' bots. Left: what they carry in their bags, one line per item (GROUP_INV_REQ). "Select Items"
-- picks lines for "Sell All", "Give to Me" (trade) and "Mail to Me". Right: the orders the server offers (GROUP_CAPS: Sell All, Distribute Gear, Share Quest Items),
-- first as a preview of exactly what would happen (GROUP_PLAN), then, after "Confirm", the run with its progress (GROUP_STATUS,
-- EVENT_PUSH group). The server checks everything again when it runs; a preview lives 60 seconds and runs once.

local ADDON, ns = ...
local K = ns.Manager and ns.Manager.Kit
if not (K and ns.Remote and ns.Manager.AddSection) then return end
local R = ns.Remote
local T, I = K.T, K.I

local ROW_H, LIST_TOP, RIGHT_TOP = 26, 130, 140
local FLAG_NOT_GREY, FLAG_SOULBOUND, FLAG_BOE = 1, 2, 4

local ACTION_LABEL = { SELL_ALL = "Sell All", SELL_ONE = "Sell", GEAR_SHARE = "Distribute Gear", QUEST_SHARE = "Share Quest Items",
                       GET_ITEMS = "Get Items" }
local STATE_LABEL = { planned = "planned", moving = "moving", working = "working", done = "done", skipped = "skipped",
                      failed = "failed", cancelled = "cancelled" }
-- why a copy is kept back or a task ended (the server's reason codes)
local REASON = {
    sell = "sells", need = "your bot's quest needs it", quest = "quest item", place = "not in the bags", container = "a bag",
    trade = "in a trade", loot = "being looted", locked = "locked", noprice = "no sell price", reserved = "in another order",
    upgrade = "an upgrade for one of your bots", off = "selling is off", changed = "moved or changed", novendor = "no vendor near",
    left = "left the group", busy = "busy with another order", order = "your order goes first", room = "no room in the bags",
    bound = "soulbound", far = "too far apart", refused = "the game refused it", mismatch = "not as expected (see the log)",
    noupgrade = "no upgrade any more", own = "its own upgrade", equip = "could not put it on", logout = "you logged out",
    dead = "dead", combat = "in combat", flight = "on a flight", timeout = "took too long", vendor = "no vendor near",
    amount = "wrong amount", nothing = "nothing to do", nomail = "cannot be mailed", mails = "too many mails at once",
    postage = "the bot cannot pay the postage", yourroom = "no room in your bags", declined = "you did not accept the trade",
}
function ns.GroupReason(code)
    code = tostring(code or "")
    local base, rest = code:match("^([^:]+):?(.*)$")
    if base == "partial" then
        local n, why = rest:match("^(%d+):(.+)$")
        return T("partly: %s"):format(ns.GroupReason(why or rest))
    end
    local key = REASON[base or code]
    return key and T(key) or code
end

local ab = { search = "", amount = 0, caps = nil, inv = nil, fail = nil, asking = false, select = false, picked = {}, leftOff = 0,
             plan = nil, planAt = 0, planFail = nil, planning = false, status = nil, statusId = 0, rightOff = 0, msg = nil, msgColor = nil }

local function UI() return K.UI() end
local function Frame() local w = K.Win(); return w and w.full and w.full.allbots end
local function LeftW() return K.FULL_W - K.PANE_W - 12 end
local function LeftRows() return math.floor((K.FULL_H - LIST_TOP - 18) / ROW_H) end
local function RightRows() return math.floor((K.FULL_H - RIGHT_TOP - 40) / ROW_H) end

local function ItemName(entry)
    local name = C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(entry)
    if not name and GetItemInfo then name = GetItemInfo(entry) end
    if not name and C_Item and C_Item.RequestLoadItemDataByID then pcall(C_Item.RequestLoadItemDataByID, entry) end
    return name or T("Item %s"):format(tostring(entry))
end
local function BotName(id) return id and id ~= 0 and R.BotName(id) or "?" end

local Refresh   -- below

local function Say(text, color) ab.msg, ab.msgColor = text, color end

local function PickedIds()
    local ids = {}
    for entry, on in pairs(ab.picked) do if on then ids[#ids + 1] = entry end end
    table.sort(ids)
    return ids
end

-- Get Items: the picked items, "amount" of each (0 = all), by trade or by mail
local function GetArgs(mode)
    local parts = {}
    for _, e in ipairs(PickedIds()) do parts[#parts + 1] = ab.amount > 0 and (e .. ":" .. ab.amount) or tostring(e) end
    return { table.concat(parts, ","), mode }
end

local function Request()
    R.GroupCaps(function(c)
        if c then
            ab.caps = c
            if c.actions.GO_LOOT then R.GroupLoot("state", function() Refresh() end) end
        end
        Refresh()
    end)
    if ab.asking then return end
    ab.asking = true
    R.GroupInventory(function(d, why)
        ab.asking = false
        if d then ab.inv, ab.fail = d, nil else ab.fail = why end
        -- a picked item no bot carries any more is no longer picked
        if ab.inv then
            local have = {}
            for _, it in ipairs(ab.inv.items) do have[it.entry] = true end
            for entry in pairs(ab.picked) do if not have[entry] then ab.picked[entry] = nil end end
        end
        Refresh()
    end)
end

local function RequestStatus()
    if ab.statusId == 0 then return end
    R.GroupStatus(ab.statusId, function(st) if st then ab.status = st end; Refresh() end)
end

local function Preview(action, args)
    if ab.planning then return end
    ab.planning, ab.plan, ab.planFail, ab.status, ab.rightOff = true, nil, nil, nil, 0
    Say(T("Asking the server..."), UI().THEME.muted)
    Refresh()
    R.GroupPlan(action, args, function(plan, why)
        ab.planning = false
        if plan then
            ab.plan, ab.planAt = plan, (GetTime and GetTime() or 0)
            Say(nil)
        else
            ab.planFail = why
            Say(R.AnswerText(why), UI().THEME.bad)
        end
        Refresh()
    end)
end

local function Confirm()
    local plan = ab.plan
    if not plan then return end
    R.GroupRun(plan.id, function(answer, tasks)
        if R.IsOk(answer) then
            ab.statusId, ab.plan = plan.id, nil
            ab.status = { id = plan.id, action = plan.action, job = "running", tasks = {} }
            Say(T("Started: %d orders."):format(tasks or 0), UI().THEME.ok)
            RequestStatus()
        else
            Say(R.AnswerText(answer), UI().THEME.bad)
        end
        Refresh()
    end)
end

local function Stop()
    R.GroupCancel(ab.statusId, function(answer, stopped)
        Say(R.IsOk(answer) and T("Stopped: %d orders."):format(stopped or 0) or R.AnswerText(answer),
            R.IsOk(answer) and UI().THEME.ok or UI().THEME.bad)
        RequestStatus()
        Refresh()
    end)
end

-- progress pushes: the status again (at most once a second), and the bags when a run has ended
local lastStatusAsk = 0
R.onGroupEvent = function(e)
    local now = GetTime and GetTime() or 0
    local plan, task = (e.step or ""):match("^(%d+):([^:]+)")
    if tonumber(plan) ~= ab.statusId then return end
    if task == "end" then K.After(1.0, Request) end
    if now - lastStatusAsk >= 1 then lastStatusAsk = now; RequestStatus() end
end

---------------------------------------------------------------------------------------------------- rows
local function MakeRow(parent, w)
    local th = UI().THEME
    local r = CreateFrame("Button", nil, parent)
    r:SetSize(w, ROW_H - 2)
    r.bg = UI().Tex(r, "BACKGROUND", th.btn)
    r.bg:SetAllPoints()
    r.bg:SetAlpha(0)
    r.mark = UI().Tex(r, "ARTWORK", th.gold)
    r.mark:SetPoint("TOPLEFT")
    r.mark:SetPoint("BOTTOMLEFT")
    r.mark:SetWidth(3)
    r.icon = r:CreateTexture(nil, "ARTWORK")
    r.icon:SetSize(20, 20)
    r.icon:SetPoint("LEFT", r, "LEFT", 7, 0)
    r.name = UI().NewText(r, 10, th.text)
    r.name:SetPoint("TOPLEFT", r.icon, "TOPRIGHT", 6, 2)
    r.name:SetWidth(w - 110)
    r.name:SetJustifyH("LEFT")
    r.name:SetWordWrap(false)
    r.sub = UI().NewText(r, 8, th.muted)
    r.sub:SetPoint("BOTTOMLEFT", r.icon, "BOTTOMRIGHT", 6, -2)
    r.sub:SetWidth(w - 110)
    r.sub:SetJustifyH("LEFT")
    r.sub:SetWordWrap(false)
    r.right = UI().NewText(r, 10, th.gold)
    r.right:SetPoint("RIGHT", r, "RIGHT", -6, 0)
    r.right:SetWidth(96)
    r.right:SetJustifyH("RIGHT")
    r.right:SetWordWrap(false)
    r:SetScript("OnEnter", function(self)
        self.bg:SetAlpha(0.5)
        if self.tip then UI().ShowTip(self, self.tip[1], self.tip[2], th.gold) end
    end)
    r:SetScript("OnLeave", function(self)
        self.bg:SetAlpha(self.on and 1 or 0)
        if GameTooltip then GameTooltip:Hide() end
    end)
    return r
end

local function SetRow(r, entry, quality, name, sub, right, on, tip)
    local qc = K.QualityColor(quality) or UI().THEME.text
    r.icon:SetTexture(entry and K.ItemIcon(entry) or nil)
    r.name:SetText(name or "")
    r.name:SetTextColor(qc[1], qc[2], qc[3])
    r.sub:SetText(sub or "")
    r.right:SetText(right or "")
    r.on, r.tip = on, tip
    r.bg:SetAlpha(on and 1 or 0)
    r.mark:SetShown(on and true or false)
    r:Show()
end

---------------------------------------------------------------------------------------------------- build
local function Build(p)
    local th = UI().THEME
    local lw = LeftW()

    -- left: what the group bots carry
    local left = CreateFrame("Frame", nil, p)
    left:SetPoint("TOPLEFT", p, "TOPLEFT", 0, 0)
    left:SetSize(lw, K.FULL_H)
    K.Section(left, 0, "IN YOUR GROUP BOTS' BAGS", th.gold)
    local hw = math.floor((lw - 4) / 2)
    p.selectBtn = K.IconButton(left, hw, 22, "Select Items", th.gold, I .. "INV_Misc_Note_01",
        "Click lines to pick them, up to 32 different items. Then sell them or have them brought to you.", function()
            ab.select = not ab.select
            Refresh()
        end)
    p.selectBtn.isSegment = true
    p.selectBtn:SetPoint("TOPLEFT", left, "TOPLEFT", 0, -20)
    p.clearBtn = K.Button(left, lw - hw - 4, 22, "Clear", th.gold, "Unpicks every line.", function()
        ab.picked = {}
        Refresh()
    end)
    p.clearBtn:SetPoint("TOPLEFT", p.selectBtn, "TOPRIGHT", 4, 0)
    p.sellAll = K.IconButton(left, lw, 22, "Sell All", UI().AMBER, I .. "INV_Misc_Coin_02",
        "A preview of selling every free copy of the picked items on all your group bots. Nothing is sold without your OK.",
        function()
            local ids = PickedIds()
            if #ids == 0 then return end
            local parts = {}
            for _, e in ipairs(ids) do parts[#parts + 1] = tostring(e) end
            Preview("SELL_ALL", { table.concat(parts, ",") })
        end)
    p.sellAll:SetPoint("TOPLEFT", left, "TOPLEFT", 0, -46)
    p.give = K.IconButton(left, hw, 22, "Give to Me", UI().GREEN, I .. "INV_Misc_Bag_08",
        "A preview: the bots come to you one after the other and open a trade with the picked items. You accept each trade.",
        function() if #PickedIds() > 0 then Preview("GET_ITEMS", GetArgs("trade")) end end)
    p.give:SetPoint("TOPLEFT", left, "TOPLEFT", 0, -72)
    p.mail = K.IconButton(left, lw - hw - 4, 22, "Mail to Me", UI().TEAL, I .. "INV_Letter_15",
        "A preview: the bots mail you the picked items from where they stand. Each stack costs the bot 30 copper.",
        function() if #PickedIds() > 0 then Preview("GET_ITEMS", GetArgs("mail")) end end)
    p.mail:SetPoint("TOPLEFT", p.give, "TOPRIGHT", 4, 0)
    local function Input(w, x, letters, hint, onText)
        local box = K.Box(left, th.bg)
        box:SetSize(w, 22)
        box:SetPoint("TOPLEFT", left, "TOPLEFT", x, -98)
        local eb = CreateFrame("EditBox", nil, box)
        eb:SetPoint("TOPLEFT", 6, 0)
        eb:SetPoint("BOTTOMRIGHT", -6, 0)
        eb:SetFontObject("ChatFontNormal")
        eb:SetAutoFocus(false)
        eb:SetMaxLetters(letters)
        local ph = K.Static(UI().NewText(box, 10, th.muted), hint)
        ph:SetPoint("LEFT", box, "LEFT", 7, 0)
        eb:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
        eb:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
        eb:SetScript("OnEditFocusGained", function() UI().SetTex(box.bd, th.gold) end)
        eb:SetScript("OnEditFocusLost", function() UI().SetTex(box.bd, th.border) end)
        eb:SetScript("OnTextChanged", function(self)
            local text = strtrim(self:GetText() or "")
            ph:SetShown(self:GetText() == "")
            onText(text)
            Refresh()
        end)
        box.eb = eb
        return box
    end
    local aw = 74
    p.search = Input(lw - aw - 4, 0, 30, "Search item", function(text) ab.search = text; ab.leftOff = 0 end)
    p.amount = Input(aw, lw - aw, 5, "Amount", function(text) ab.amount = math.floor(tonumber(text) or 0) end)
    p.amount.eb:SetNumeric(true)
    p.amount.eb:SetScript("OnEnter", function(self)
        UI().ShowTip(self, T("Amount"), T("How many of each picked item come to you. Empty: all of them."), th.gold)
    end)
    p.amount.eb:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)
    left:EnableMouseWheel(true)
    left:SetScript("OnMouseWheel", function(_, delta) ab.leftOff = math.max(0, ab.leftOff - delta); Refresh() end)
    p.items = {}
    for i = 1, LeftRows() do
        local r = MakeRow(left, lw)
        r.name:SetWidth(lw - 80)   -- only "x<count>" stands on the right here
        r.sub:SetWidth(lw - 80)
        r.right:SetWidth(44)
        r:SetPoint("TOPLEFT", left, "TOPLEFT", 0, -LIST_TOP - (i - 1) * ROW_H)
        r:SetScript("OnClick", function(self)
            if not (ab.select and self.entry) then return end
            local n = #PickedIds()
            if ab.picked[self.entry] then ab.picked[self.entry] = nil
            elseif n < (ab.caps and ab.caps.maxIds or R.GROUP_MAX_IDS) then ab.picked[self.entry] = true
            else Say(R.AnswerText("toomany"), UI().THEME.bad) end
            Refresh()
        end)
        p.items[i] = r
    end
    p.leftNote = UI().NewText(left, 10, th.muted)
    p.leftNote:SetPoint("TOPLEFT", left, "TOPLEFT", 0, -LIST_TOP - 4)
    p.leftNote:SetWidth(lw)
    p.leftNote:SetJustifyH("LEFT")
    p.leftCount = UI().NewText(left, 9, th.muted)
    p.leftCount:SetPoint("BOTTOMLEFT", left, "BOTTOMLEFT", 0, 0)

    local line = UI().Tex(p, "ARTWORK", th.border)
    line:SetWidth(1)
    line:SetPoint("TOPLEFT", left, "TOPRIGHT", 5, 0)
    line:SetPoint("BOTTOMLEFT", left, "BOTTOMRIGHT", 5, 0)

    -- right: orders, preview, progress
    local right = CreateFrame("Frame", nil, p)
    right:SetPoint("TOPLEFT", left, "TOPRIGHT", 12, 0)
    right:SetSize(K.PANE_W, K.FULL_H)
    K.Section(right, 0, "ORDERS FOR ALL BOTS", th.gold)
    p.botsPill = K.Pill(right)
    p.botsPill:SetPoint("TOPLEFT", right, "TOPLEFT", 0, -22)
    local bw = math.floor((K.PANE_W - 4) / 2)
    p.gear = K.IconButton(right, bw, 26, "Distribute Gear", UI().GREEN, I .. "INV_Chest_Chain_04",
        "A preview: spare gear in your bots' bags goes to the worst equipped bot that can really use it, one piece after the other.",
        function() Preview("GEAR_SHARE", {}) end)
    p.gear:SetPoint("TOPLEFT", right, "TOPLEFT", 0, -46)
    p.quest = K.IconButton(right, K.PANE_W - bw - 4, 26, "Share Quest Items", UI().TEAL, I .. "INV_Misc_Note_02",
        "A preview: quest items one bot has beyond its own quests go to bots that still need them.", function()
            Preview("QUEST_SHARE", {})
        end)
    p.quest:SetPoint("TOPLEFT", p.gear, "TOPRIGHT", 4, 0)
    p.loot = K.IconButton(right, bw, 26, "Go Loot", UI().GREEN, I .. "INV_Misc_Bag_10",
        "Once: each bot runs to a corpse of its own around you and takes what the group's loot rules let it take.",
        function() R.GoLoot("once") end)
    p.loot:SetPoint("TOPLEFT", p.gear, "BOTTOMLEFT", 0, -4)
    p.lootOn = K.IconButton(right, K.PANE_W - bw - 4, 26, "Go Loot: off", UI().TEAL, I .. "INV_Misc_Bag_08",
        "Keeps it on: your bots loot every corpse around you after each fight, until you switch it off or log out.",
        function() R.GoLoot("toggle") end)
    p.lootOn:SetPoint("TOPLEFT", p.loot, "TOPRIGHT", 4, 0)
    p.lootOn.isSegment = true
    p.head = UI().NewText(right, 10, th.text)
    p.head:SetPoint("TOPLEFT", right, "TOPLEFT", 0, -110)
    p.head:SetWidth(K.PANE_W)
    p.head:SetJustifyH("LEFT")
    p.head:SetWordWrap(false)
    p.warn = UI().NewText(right, 9, UI().AMBER)
    p.warn:SetPoint("TOPLEFT", p.head, "BOTTOMLEFT", 0, -3)
    p.warn:SetWidth(K.PANE_W)
    p.warn:SetJustifyH("LEFT")
    p.warn:SetWordWrap(false)
    right:EnableMouseWheel(true)
    right:SetScript("OnMouseWheel", function(_, delta) ab.rightOff = math.max(0, ab.rightOff - delta); Refresh() end)
    p.lines = {}
    for i = 1, RightRows() do
        local r = MakeRow(right, K.PANE_W)
        r:SetPoint("TOPLEFT", right, "TOPLEFT", 0, -RIGHT_TOP - (i - 1) * ROW_H)
        p.lines[i] = r
    end
    p.msg = UI().NewText(right, 9, th.muted)
    p.msg:SetPoint("BOTTOMLEFT", right, "BOTTOMLEFT", 0, 34)
    p.msg:SetWidth(K.PANE_W)
    p.msg:SetJustifyH("LEFT")
    p.msg:SetWordWrap(false)
    local cw = math.floor((K.PANE_W - 4) / 2)
    p.confirm = K.IconButton(right, cw, 28, "Confirm", UI().GREEN, I .. "Spell_ChargePositive",
        "Runs exactly this preview. The server checks every line again first.", Confirm)
    p.confirm:SetPoint("BOTTOMLEFT", right, "BOTTOMLEFT", 0, 0)
    p.discard = K.IconButton(right, K.PANE_W - cw - 4, 28, "Discard", UI().GREY, I .. "Spell_ChargeNegative",
        "Drops the preview; nothing happens.", function()
            ab.plan, ab.planFail = nil, nil
            Say(nil)
            Refresh()
        end)
    p.discard:SetPoint("BOTTOMLEFT", p.confirm, "BOTTOMRIGHT", 4, 0)
    p.stop = K.IconButton(right, K.PANE_W - cw - 4, 28, "Stop", UI().AMBER, I .. "Spell_Holy_Silence",
        "Stops the running orders. What is done stays done; the rest of the items stay where they are.", Stop)
    p.stop:SetPoint("BOTTOMLEFT", p.confirm, "BOTTOMRIGHT", 4, 0)
end

---------------------------------------------------------------------------------------------------- refresh
local function ItemsView()
    local list = {}
    local want = ab.search:lower()
    for _, it in ipairs(ab.inv and ab.inv.items or {}) do
        if want == "" or ItemName(it.entry):lower():find(want, 1, true) then list[#list + 1] = it end
    end
    table.sort(list, function(a, b)
        if (a.quality or 0) ~= (b.quality or 0) then return (a.quality or 0) > (b.quality or 0) end
        return ItemName(a.entry) < ItemName(b.entry)
    end)
    return list
end

local function PlanLineRow(l, action)
    local name = ItemName(l.entry)
    local who = BotName(l.bot)
    if action == "GET_ITEMS" then who = l.run and (who .. " -> " .. T("Me")) or who
    elseif l.target and l.target ~= 0 then who = who .. " -> " .. BotName(l.target) end
    local sub, right = who, ""
    if not l.run then
        sub = who .. "  ·  " .. ns.GroupReason(l.reason)
    elseif action == "SELL_ALL" or action == "SELL_ONE" then
        right = K.Money(l.value or 0)
    elseif action == "GEAR_SHARE" then
        local before, after = (l.variant or ""):match(">?:?(%d+%.?%d*)>(%d+%.?%d*)$")
        if before then sub = who .. "  ·  " .. T("average item level %s -> %s"):format(before, after) end
        right = "+" .. tostring(l.value or 0)
    end
    local warn = {}
    if (l.flags or 0) % 2 == 1 then warn[#warn + 1] = T("better than grey") end
    if math.floor((l.flags or 0) / FLAG_SOULBOUND) % 2 == 1 then warn[#warn + 1] = T("soulbound") end
    if math.floor((l.flags or 0) / FLAG_BOE) % 2 == 1 then warn[#warn + 1] = T("binds when equipped") end
    if #warn > 0 and l.run then sub = sub .. "  ·  " .. table.concat(warn, ", ") end
    return name .. ((l.count or 0) > 1 and (" x" .. l.count) or ""), sub, right
end

function Refresh()
    local p = Frame()
    if not p or ns.Manager.section ~= "allbots" then return end
    local th = UI().THEME
    local caps = ab.caps
    local can = caps and caps.state == "ok" and caps.actions or {}

    -- left
    p.selectBtn.active = ab.select
    UI().Paint(p.selectBtn)
    local nPicked = #PickedIds()
    p.clearBtn:SetShown(ab.select)
    K.Enable(p.clearBtn, nPicked > 0)
    p.sellAll:SetShown(can.SELL_ALL and true or false)
    K.Enable(p.sellAll, nPicked > 0 and not ab.planning)
    K.SetLabel(p.sellAll, nPicked > 0 and T("Sell All (%d)"):format(nPicked) or "Sell All")
    local get = can.GET_ITEMS and true or false
    p.selectBtn:SetShown(get or (can.SELL_ALL and true or false))
    p.give:SetShown(get)
    p.mail:SetShown(get)
    p.amount:SetShown(get)
    K.Enable(p.give, nPicked > 0 and not ab.planning)
    K.Enable(p.mail, nPicked > 0 and not ab.planning)
    local list = ItemsView()
    local rows = LeftRows()
    local max = math.max(0, #list - rows)
    if ab.leftOff > max then ab.leftOff = max end
    for i, r in ipairs(p.items) do
        local it = list[i + ab.leftOff]
        r.entry = it and it.entry or nil
        if it then
            local reasons = {}
            for code in pairs(it.reasons) do reasons[#reasons + 1] = ns.GroupReason(code) end
            table.sort(reasons)
            local sub = T("%d on %d bots"):format(it.total, it.holders)
            local free = {}   -- in the tooltip: the row is too narrow for it
            if get then free[#free + 1] = T("%d for you"):format(it.givable or 0) end
            if can.SELL_ALL then free[#free + 1] = T("%d free to sell"):format(it.sellable) end
            local who = {}
            for _, h in ipairs(it.perBot) do who[#who + 1] = BotName(h.bot) .. " x" .. h.count end
            local text = T("Carried by: %s"):format(table.concat(who, ", "))
            if #free > 0 then text = text .. "\n" .. table.concat(free, "  ·  ") end
            if #reasons > 0 then text = text .. "\n" .. T("Kept back: %s"):format(table.concat(reasons, ", ")) end
            local tip = { ItemName(it.entry), text }
            SetRow(r, it.entry, it.quality, ItemName(it.entry), sub, "x" .. it.total, ab.select and ab.picked[it.entry], tip)
        else
            r:Hide()
        end
    end
    local note
    if not ab.inv then
        note = ab.fail and R.AnswerText(ab.fail) or T("Asking the server...")
    elseif #(ab.inv.bots or {}) == 0 then
        note = R.AnswerText("nogroup")
    elseif #list == 0 then
        note = T("Nothing here.")
    end
    p.leftNote:SetText(note or "")
    p.leftNote:SetShown(note ~= nil)
    p.leftCount:SetText(#list > rows and ((ab.leftOff + 1) .. "-" .. math.min(#list, ab.leftOff + rows) .. " / " .. #list) or tostring(#list))

    -- right: what the server offers
    if caps and caps.state == "ok" then
        p.botsPill:Set(T("All Bots: %d in your group"):format(caps.bots), caps.bots > 0 and th.ok or th.bad)
    else
        p.botsPill:Set(caps and R.AnswerText(caps.state) or T("Asking the server..."), th.bad)
    end
    p.gear:SetShown(can.GEAR_SHARE and true or false)
    p.quest:SetShown(can.QUEST_SHARE and true or false)
    local loot = can.GO_LOOT and true or false
    p.loot:SetShown(loot)
    p.lootOn:SetShown(loot)
    p.lootOn.active = R.goLoot.on
    K.SetLabel(p.lootOn, R.goLoot.on and "Go Loot: on" or "Go Loot: off")
    UI().Paint(p.lootOn)
    K.Enable(p.gear, not ab.planning)
    K.Enable(p.quest, not ab.planning)

    local shown, head, warn = {}, "", ""
    local plan, st = ab.plan, ab.status
    if plan then
        local now = GetTime and GetTime() or 0
        local left = math.max(0, math.floor((plan.validMs or 0) / 1000 - (now - ab.planAt)))
        local runs, copper, nGrey, nBound, nBoe = 0, 0, 0, 0, 0
        for _, l in ipairs(plan.lines) do
            if l.run then
                runs = runs + 1
                copper = copper + (l.value or 0)
                if (l.flags or 0) % 2 == 1 then nGrey = nGrey + 1 end
                if math.floor((l.flags or 0) / FLAG_SOULBOUND) % 2 == 1 then nBound = nBound + 1 end
                if math.floor((l.flags or 0) / FLAG_BOE) % 2 == 1 then nBoe = nBoe + 1 end
            end
            shown[#shown + 1] = { PlanLineRow(l, plan.action) }
            shown[#shown].entry, shown[#shown].run = l.entry, l.run
        end
        head = T("Preview: %s, %d lines, valid %d s"):format(T(ACTION_LABEL[plan.action] or plan.action), runs, left)
        if plan.action == "SELL_ALL" then head = head .. "  ·  " .. K.Money(copper) end
        local w = {}
        if nGrey > 0 then w[#w + 1] = T("%d better than grey"):format(nGrey) end
        if nBound > 0 then w[#w + 1] = T("%d soulbound"):format(nBound) end
        if nBoe > 0 then w[#w + 1] = T("%d bind when equipped"):format(nBoe) end
        warn = #w > 0 and (T("Check: %s"):format(table.concat(w, ", "))) or ""
    elseif st then
        local copper, done = 0, 0
        for _, t in ipairs(st.tasks or {}) do
            copper = copper + (t.copper or 0)
            if t.state == "done" then done = done + 1 end
            local who = BotName(t.bot) .. ((t.partner or 0) ~= 0 and (" -> " .. BotName(t.partner)) or "")
            local sub = who .. "  ·  " .. T(STATE_LABEL[t.state] or t.state)
            if t.reason ~= "" then sub = sub .. ": " .. ns.GroupReason(t.reason) end
            shown[#shown + 1] = { ItemName(t.entry) .. " " .. t.done .. "/" .. t.planned, sub, (t.copper or 0) > 0 and K.Money(t.copper) or "" }
            shown[#shown].entry, shown[#shown].run = t.entry, t.state == "done"
        end
        head = T("%s: %s, %d of %d done"):format(T(ACTION_LABEL[st.action] or st.action or "?"), T(st.job or "?"), done, #(st.tasks or {}))
        if copper > 0 then head = head .. "  ·  " .. K.Money(copper) end
    else
        head = T("Pick an order above: you see a preview first.")
    end
    p.head:SetText(head)
    p.warn:SetText(warn)
    local rrows = RightRows()
    local rmax = math.max(0, #shown - rrows)
    if ab.rightOff > rmax then ab.rightOff = rmax end
    for i, r in ipairs(p.lines) do
        local s = shown[i + ab.rightOff]
        if s then SetRow(r, s.entry, nil, s[1], s[2], s[3], false, nil); r.name:SetTextColor(s.run and 1 or 0.6, s.run and 1 or 0.6, s.run and 1 or 0.6)
        else r:Hide() end
    end
    local c = ab.msgColor or th.muted
    p.msg:SetText(ab.msg or "")
    p.msg:SetTextColor(c[1], c[2], c[3])
    p.confirm:SetShown(plan ~= nil)
    p.discard:SetShown(plan ~= nil)
    p.stop:SetShown(plan == nil and st ~= nil and st.job == "running")
    if plan then
        local runs = 0
        for _, l in ipairs(plan.lines) do if l.run then runs = runs + 1 end end
        K.Enable(p.confirm, runs > 0)
    end
end

ns.AllBots = { state = ab, Refresh = function() Refresh() end, Request = Request, ItemsView = ItemsView, PlanLineRow = PlanLineRow }

ns.Manager.AddSection("allbots", {
    every = 5,
    build = Build,
    refresh = function() Refresh() end,
    request = function()
        Request()
        if ab.status and ab.status.job == "running" then RequestStatus() end
    end,
}, "All Bots", I .. "INV_Misc_GroupNeedMore",
    "Your bots logged in as bots in your party or raid: what they carry, Give to Me, Mail to Me, Sell All, Distribute Gear, Share Quest Items.")
