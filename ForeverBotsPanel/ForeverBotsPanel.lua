-- ForeverBots Panel — movable bot orders panel, v2.2.0 (formerly FBPanelEN).
-- Companion addon for ForeverBots on WoW Forever servers (PlayerbotV2).
-- Credits: Tempritscher
--
-- How it works:
--   * Group orders (pull, follow, formation ...) go out as a hidden addon message with the
--     "FBOTS" prefix on the party/raid channel, like ForeverBots does (nothing appears in
--     chat; addon messages are NOT blocked in combat).
--   * If the addon message could not be sent, the order goes as a regular line to
--     party/raid chat. In combat the client blocks chat sent from addon code, so the line
--     is placed into the chat box — just press Enter (no order lost).
--   * "Whisper" orders (mount, sit, interrupt ...) are whispered to your TARGET, which must
--     be a member of your group (so you never whisper a stranger by accident).
--   * The panel is a normal (non-secure) frame: it can be moved and pinned any time.
--   * The panel does not spam chat: the last order is quietly shown in the header.
--     Chat confirmations can be enabled separately: /fbp echo on (off by default).
--
-- Languages: the last tab (flag / code on the right) lists every language of the WoW client:
--   enUS, enGB, deDE, esES, esMX, frFR, itIT, koKR, ptBR, ruRU, zhCN, zhTW. Click one and the whole
--   panel switches. Only the TEXT changes: the words sent to the server (pull, follow, ...) are always
--   the English ones. The first start uses the client's own language (English if it is not supported);
--   the choice is saved. The translations live in ForeverBotsPanel_Locales.lua (key = the English text).
--
-- Discord: the Discord button in the header (and in the language tab) opens a small window with the
--   invite link; press Ctrl+C to copy it (an addon cannot open a web page by itself).
--
-- UI: flat dark panel, six tabs (ORDERS / UTILITY / GROUP / TANKS / BOT / language), colour-coded
-- sections, stance / formation / spacing switches, follow-distance slider, raid-icon assign
-- row. Colours, sections and buttons live in THEME / PAGES below — easy to tweak.
--
-- Commands: /fbp — show/hide; /fbp lock | unlock; /fbp collapse; /fbp reset;
--           /fbp scale 0.6-1.5; /fbp echo on|off; /fbp lang <code>; /fbp help

local ADDON_NAME = ...

local PREFIX  = "FBOTS"          -- same prefix as ForeverBots (ForeverBots.lua:300)
local VERSION = "2.2.0"
local CREDITS = "Tempritscher"

local DB
local DEFAULTS = {
    locked = false, scale = 0.9, echo = false, shown = true, collapsed = false,
    stance = 1, page = 1, distance = 8, markRole = 1, pos = nil, lang = nil,
    -- formation / spacing start empty: the panel can't know the server-side state
}

---------------------------------------------------------------------------------------------------- theme
local THEME = {
    bg      = { 0.055, 0.063, 0.082, 0.95 },   -- panel background
    border  = { 0.170, 0.190, 0.240, 1 },      -- 1px outlines
    header  = { 0.085, 0.095, 0.125, 1 },      -- title bar
    btn     = { 0.115, 0.130, 0.165, 1 },      -- button fill
    text    = { 0.900, 0.920, 0.950 },
    muted   = { 0.520, 0.560, 0.630 },
    gold    = { 0.830, 0.640, 0.300 },
    ok      = { 0.360, 0.780, 0.520 },
    bad     = { 0.880, 0.340, 0.340 },
    info    = "9fd4ff",                        -- colour of order hints / last order (hex)
}

local RED    = { 0.880, 0.360, 0.330 }
local BLUE   = { 0.330, 0.600, 0.920 }
local AMBER  = { 0.940, 0.640, 0.240 }
local GREEN  = { 0.380, 0.760, 0.550 }
local VIOLET = { 0.690, 0.560, 0.920 }
local TEAL   = { 0.330, 0.750, 0.800 }
local GREY   = { 0.620, 0.650, 0.720 }
local DISCORD = { 0.345, 0.396, 0.949 }
local DISCORD_URL = "https://discord.gg/XQQFeCHJJR"
local DISCORD_TIP = "Join the project Discord. A window opens with the invite link: press Ctrl+C to copy it, then paste it into your browser."
local LANG_TIP = "Choose the language of the panel. Only the panel's text changes: the orders sent to the server stay in English."

---------------------------------------------------------------------------------------------------- languages
-- Every text of the panel is written in English in this file. For another language the English text is looked up in
-- FBP_LOCALES[<translation>] (file ForeverBotsPanel_Locales.lua, key = the English text); a text that is missing there is
-- simply shown in English. The words that are SENT to the server (pull, follow, ...) never go through T().
-- The translations are first drafts made without a native proofreader: please correct them in that file.
local LANGS = {   -- order = order in the language tab. code = WoW client locale; tr = translation table it uses
    { code = "enUS", name = "English (US)",   short = "EN", flag = "us" },
    { code = "enGB", name = "English (UK)",   short = "GB", flag = "gb" },
    { code = "deDE", name = "Deutsch",        short = "DE", flag = "de", tr = "deDE" },
    { code = "esES", name = "Español (ES)",   short = "ES", flag = "es", tr = "esES" },
    { code = "esMX", name = "Español (MX)",   short = "MX", flag = "mx", tr = "esES" },
    { code = "frFR", name = "Français",       short = "FR", flag = "fr", tr = "frFR" },
    { code = "itIT", name = "Italiano",       short = "IT", flag = "it", tr = "itIT" },
    { code = "koKR", name = "한국어",          short = "KO", flag = "kr", tr = "koKR" },
    { code = "ptBR", name = "Português (BR)", short = "BR", flag = "br", tr = "ptBR" },
    { code = "ruRU", name = "Русский",        short = "RU", flag = "ru", tr = "ruRU" },
    { code = "zhCN", name = "简体中文",        short = "CN", flag = "cn", tr = "zhCN" },
    { code = "zhTW", name = "繁體中文",        short = "TW", flag = "tw", tr = "zhTW" },
}
local LANG_BY_CODE = {}
for _, l in ipairs(LANGS) do LANG_BY_CODE[l.code] = l end

local lang = "enUS"                   -- current language code (DB.lang)
local LOCALES = FBP_LOCALES or {}

local function T(s)
    local l = LANG_BY_CODE[lang]
    local tbl = l and l.tr and LOCALES[l.tr]
    return (tbl and tbl[s]) or s
end

-- /fbp lang <x>: x may be a full code (dede), a short code (de, mx, br, cn ...) or a common name
local LANG_ALIASES = {
    us = "enUS", en = "enUS", english = "enUS", uk = "enGB", gb = "enGB",
    de = "deDE", german = "deDE", deutsch = "deDE", es = "esES", spanish = "esES", mx = "esMX",
    fr = "frFR", french = "frFR", it = "itIT", italian = "itIT", ko = "koKR", kr = "koKR", korean = "koKR",
    pt = "ptBR", br = "ptBR", ru = "ruRU", russian = "ruRU", cn = "zhCN", zh = "zhCN", chinese = "zhCN", tw = "zhTW",
}
local function FindLang(s)
    if not s or s == "" then return nil end
    s = s:lower()
    if LANG_ALIASES[s] then return LANG_ALIASES[s] end
    for _, l in ipairs(LANGS) do
        if l.code:lower() == s then return l.code end
    end
    return nil
end

---------------------------------------------------------------------------------------------------- content
-- O(word, label, tip [, span [, whisper]])
--   word    the exact word sent (see the Bot Commands Cheat Sheet) — never translated
--   label   button text (English; translated through RU)
--   span    grid columns the button takes (default 1, grid has 4 columns)
--   whisper true = whispered to your targeted bot instead of sent to the group
--   chat    true = sent as a normal party/raid chat line (words the server does not take as an addon message)
local function O(word, label, tip, span, whisper, chat)
    return { word = word, label = label, tip = tip, span = span, whisper = whisper, chat = chat }
end

-- three-way stance switch
local STANCES = {
    { word = "defensive",  label = "Defensive",  color = BLUE, tip = "Defensive (normal): bots don't start fights — they fight what you pull and whatever attacks the group." },
    { word = "aggressive", label = "Aggressive", color = RED,  tip = "Aggressive: bots also attack any enemy within about 10 yd of you." },
    { word = "passive",    label = "Passive",    color = GREY, tip = "Passive: bots start nothing and only defend themselves. For taming beasts and crowd control." },
}

local MARK_ROLES = {
    { word = "tank", label = "Tank", tip = "Assign the icon as a tank mark." },
    { word = "cc",   label = "CC",   tip = "Assign the icon as a crowd-control mark." },
    { word = "kill", label = "Kill", tip = "Assign the icon as a kill mark." },
}
local ICONS       = { "star", "circle", "diamond", "triangle", "moon", "square", "cross", "skull" }
local ICON_LABELS = { "Star", "Circle", "Diamond", "Triangle", "Moon", "Square", "Cross", "Skull" }

-- Tabs → sections → content.  kind: nil/"buttons" | "segments" | "slider" | "icons" | "target" | "languages" | "discord"
local PAGES = {
    { label = "ORDERS", sections = {
        { name = "COMBAT", color = RED, items = {
            O("pull",      "Pull",      "Tanks open the fight on your target; the rest join in once it starts."),
            O("pull back", "Pull Back", "Tanks open the fight on your target and pull it back to the rally point; the rest join in."),
            O("attack",    "Attack",    "Bots attack your current target."),
            O("disengage", "Stop",      "Stop attacking and return to normal mode."),
        } },
        { name = "POSITION", color = BLUE, items = {
            O("follow", "Follow", "Bots follow you and only defend themselves; they don't attack on their own until you press Resume."),
            O("stay",   "Stay",   "Bots hold the spot where they stand."),
            O("hold",   "Hold",   "Like Stay, but the bots still fight whatever attacks them."),
            O("come",   "To Me",  "Bots teleport to you."),
        } },
        { name = "REGROUP", color = AMBER, items = {
            O("rally here", "Rally",   "Set a rally point where you stand (Retreat and pulling back are based on it)."),
            O("fall back",  "Retreat", "Everyone drops combat and runs to the rally point, then regroups (tanks in front, healers behind)."),
            O("resume",     "Resume",  "Bots act on their own again (after Follow, Stay or Retreat)."),
            O("flee",       "Flee",    "Drop combat and run to you."),
            O("release",    "Release (after a wipe)", "After a wipe: dead bots release, run to their bodies and rejoin the fight. Living bots ignore it.", 4),
        } },
        { name = "DUNGEON LEAD", color = GREEN, items = {
            O("lead on",    "Tank Leads", "Your tank bot leads the dungeon: it walks the route, pulls pack by pack and waits for mana and for you. In a raid it stops before every boss. Also picks the lead up again after Pause."),
            O("lead pause", "Pause",      "The leading tank holds where it stands (it still fights what comes)."),
            O("go",         "Go",         "The tank waits before a raid boss or the lead is paused: go on (the tank pulls the boss).", nil, nil, true),
            O("lead off",   "Lead Off",   "You lead again; the bots follow you."),
        } },
        { name = "IGNORE", color = GREY, items = {
            O("ignore target", "Ignore Target", "None of your bots attacks your selected mob, even when it attacks (e.g. a beast you tame). Press again on the same mob to undo. Up to 8 mobs, each for 30 minutes.", 2),
            O("ignore clear",  "Clear Ignore",  "Empties the ignore list: your bots attack those mobs again.", 2),
        } },
        { name = "STANCE", color = THEME.gold, kind = "segments", key = "stance", tipPrefix = "Stance: ", options = STANCES },
    } },

    { label = "UTILITY", sections = {
        { name = "LOOT & VENDOR", color = GREEN, items = {
            O("repair",    "Repair",    "Bots repair their armor & weapons at a vendor. If the vendor is far away the bot walks over — say it again."),
            O("sell grey", "Sell Grey", "Bots sell grey items to the vendor you've selected or one nearby. If it's far away the bot walks over — say it again."),
            O("loot",      "Loot",      "Bots loot (need before greed)."),
            O("loot all",  "Loot All",  "Bot rolls for itself and takes everything, resets when you relog."),
        } },
        { name = "QUESTS", color = VIOLET, items = {
            O("quests",     "Quests",     "Quest command: the bots report on their quests (answers arrive as whispers)."),
            O("accept",     "Accept",     "The bot takes the quests the quest givers next to it offer (for the next 45 seconds)."),
            O("accept all", "Accept All", "Bots accept all quests on offer."),
            O("turn in",    "Turn In",    "The bot hands in its finished quests at the quest giver in reach."),
            O("share",      "Share Quest", "Share quests within the group.", 4),
        } },
        { name = "BOT INFO", color = TEAL, items = {
            O("who",    "Who",    "The bots introduce themselves (answers arrive as whispers)."),
            O("stats",  "Stats",  "The bots whisper their stats."),
            O("gear",   "Gear",   "The bots whisper what they wear."),
            O("summon", "Summon", "Bring the bot to you."),
        } },
    } },

    { label = "GROUP", sections = {
        { name = "FORMATION", color = TEAL, kind = "segments", key = "formation", tipPrefix = "Formation: ", options = {
            { word = "formation circle", label = "Circle", tip = "Bots stand around you in a circle." },
            { word = "formation arrow",  label = "Arrow",  tip = "Bots form an arrow." },
            { word = "formation line",   label = "Line",   tip = "Bots line up." },
            { word = "formation none",   label = "None",   tip = "No formation." },
        } },
        { name = "SPACING", color = TEAL, kind = "segments", key = "spacing", tipPrefix = "Spacing: ", options = {
            { word = "spacing tight",  label = "Tight",  tip = "Bots stay very close together." },
            { word = "spacing close",  label = "Close",  tip = "Bots stay close." },
            { word = "spacing spread", label = "Spread", tip = "Bots spread out." },
        } },
        { name = "FOLLOW DISTANCE", color = TEAL, kind = "slider" },
    } },

    { label = "TANKS", sections = {
        { name = "TARGET", color = THEME.gold, kind = "target" },
        { name = "TANK ROLE", color = BLUE, items = {
            O("main tank",    "Main Tank",    "Set the main tank. Without a name it is your target (raids only).", 2),
            O("clear tanks",  "Clear Tanks",  "Remove all tank assignments.", 2),
            O("assign list",  "Assign List",  "Show who has which raid icon.", 2),
            O("assign clear", "Assign Clear", "Remove the raid-icon assignments.", 2),
        } },
        { name = "ASSIGN: ROLE", color = RED, kind = "segments", key = "markRole", localOnly = true, tipPrefix = "Role: ", options = MARK_ROLES },
        { name = "ASSIGN: ICON (TARGET)", color = RED, kind = "icons" },
        { name = "CROWD CONTROL", color = VIOLET, items = {
            O("cc on",    "CC On",    "All your bots may use crowd control again, Fear included."),
            O("cc off",   "CC Off",   "None of your bots uses crowd control (sheep, sap, trap, fear ...). Stuns and interrupts stay."),
            O("yes fear", "Fear On",  "Your bots may use Fear again. It is off by default: a feared mob can run into the next pack.", nil, nil, true),
            O("no fear",  "Fear Off", "Your bots use no Fear spells.", nil, nil, true),
        } },
    } },

    { label = "BOT", sections = {
        { name = "TARGET", color = THEME.gold, kind = "target" },
        { name = "MOVE", color = BLUE, items = {
            O("mount",    "Mount",    "Your targeted bot mounts up.", nil, true),
            O("dismount", "Dismount", "Your targeted bot dismounts.", nil, true),
            O("sit",      "Sit",      "Your targeted bot sits down.", nil, true),
            O("stand",    "Stand",    "Your targeted bot stands up.", nil, true),
        } },
        { name = "FIGHT", color = RED, items = {
            O("interrupt", "Interrupt", "Your targeted bot interrupts.", nil, true),
            O("cc",        "CC",        "Your targeted bot uses crowd control.", nil, true),
            O("aoe on",    "AoE On",    "Allow area-of-effect abilities for your targeted bot.", nil, true),
            O("aoe off",   "AoE Off",   "Forbid area-of-effect abilities for your targeted bot.", nil, true),
        } },
        { name = "PLAY STYLE", color = AMBER, items = {
            O("max dps",   "Max DPS",   "Burn mode: your targeted bot uses its big cooldowns in every fight.", nil, true),
            O("save mana", "Save Mana", "Your targeted bot saves mana; healers use efficient heals.", nil, true),
            O("normal",    "Normal",    "Back to normal (ends Max DPS and Save Mana).", nil, true),
        } },
        { name = "GATHER", color = GREEN, items = {
            O("gather on",      "Gather On",  "Your targeted bot picks herbs and ore near it while it follows you (with its own Herbalism / Mining) and skins what the group kills once you have looted it.", nil, true),
            O("gather off",     "Gather Off", "Your targeted bot leaves herbs, ore and skins to you again (the default).", nil, true),
            O("gather_all on",  "All On",     "Gathering on for every bot in your group (sent through your targeted bot).", nil, true),
            O("gather_all off", "All Off",    "Gathering off for every bot in your group (sent through your targeted bot).", nil, true),
        } },
        { name = "MISC", color = GREEN, items = {
            O("hearth", "Hearth", "Your targeted bot goes home.", nil, true),
            O("rc",     "Ready",  "Ready check.", nil, true),
            O("gear",   "Gear",   "Your targeted bot whispers what it wears.", nil, true),
            O("stats",  "Stats",  "Your targeted bot whispers its stats.", nil, true),
        } },
    } },

    -- last tab: language list + Discord. Its tab shows the code of the current language instead of a name.
    { label = "LANG", isLang = true, sections = {
        { name = "LANGUAGE", color = THEME.gold, kind = "languages" },
        { name = "COMMUNITY", color = DISCORD, kind = "discord" },
    } },
}

-- Layout constants (pixels, before panel scale).
local COLS, BTN_W, BTN_H, GAP = 4, 63, 24, 3
local PAD, HEAD_H, TAB_H, LABEL_H, SEC_GAP, SEG_H = 9, 24, 22, 10, 9, 22
local INNER_W = COLS * BTN_W + (COLS - 1) * GAP     -- 261
local PANEL_W = INNER_W + 2 * PAD                    -- 279

-- panel frames and state (declared here so Say(), RefreshStatus() etc. see them as upvalues)
local panel, body, tabBar
local titleFS, lastFS
local lastWord                 -- last order sent (shown in the header)
local pages, tabs = {}, {}
local allButtons   = {}        -- every button, for dimming when an order can't be sent
local segs         = {}        -- segment buttons by state key (stance, formation, spacing, markRole)
local targetLabels = {}        -- "Target: ..." texts
local texts        = {}        -- every font string: its font follows the language (Cyrillic needs another font)
local sectionTexts = {}        -- { fs, englishKey } of every section heading
local langHooks    = {}        -- extra functions to run when the language changes
local langCells    = {}        -- the buttons of the language tab
local discordFrame         -- the small window with the invite link

---------------------------------------------------------------------------------------------------- helpers
local function Print(msg)
    if DEFAULT_CHAT_FRAME then
        DEFAULT_CHAT_FRAME:AddMessage("|cffd4a24eForeverBots Panel:|r " .. tostring(msg))
    end
end

-- translated chat line; extra arguments go into the format
local function PrintT(key, ...)
    if select("#", ...) > 0 then Print(T(key):format(...)) else Print(T(key)) end
end

local function Channel()
    if IsInRaid and IsInRaid() then return "RAID" end
    if (IsInGroup and IsInGroup()) or (GetNumPartyMembers and GetNumPartyMembers() > 0) then return "PARTY" end
    return nil
end

-- name of your target if it is a member of your group (= one of your bots), else nil
local function ValidBotName()
    if UnitExists and UnitExists("target") and not UnitIsUnit("target", "player")
        and (UnitInParty("target") or UnitInRaid("target")) then
        return (UnitName("target"))
    end
    return nil
end

-- header status + dimming of buttons that can't be used right now
local function RefreshStatus()
    if not panel then return end
    local inGroup = Channel() ~= nil
    local bot = ValidBotName()
    if not inGroup then lastWord = nil end
    if panel.dot then
        local c = inGroup and THEME.ok or THEME.bad
        panel.dot:SetColorTexture(c[1], c[2], c[3], 1)
    end
    if lastFS then
        if lastWord then
            lastFS:SetText("|cff4b5563/|r  |cff" .. THEME.info .. lastWord .. "|r")
        elseif inGroup then
            lastFS:SetText("|cff6b7280" .. T("ready") .. "|r")
        else
            lastFS:SetText("|cffe05555" .. T("no group") .. "|r")
        end
    end
    for _, b in ipairs(allButtons) do
        local usable = true
        if b.needsGroup then usable = inGroup
        elseif b.needsBot then usable = bot ~= nil end
        b.label:SetAlpha(usable and 1 or 0.5)
        if b.icon then b.icon:SetAlpha(usable and 1 or 0.45) end
    end
    for _, fs in ipairs(targetLabels) do
        if bot then fs:SetText("|cff5cc78a" .. bot .. "|r")
        else fs:SetText("|cffe05555" .. T("no bot targeted") .. "|r") end
    end
end

-- quiet feedback: the last order goes to the panel header, not to chat
local function ShowLast(word)
    lastWord = word
    RefreshStatus()
end

-- group order. Returns true when it went out (or was placed in the chat box in combat).
-- chatOnly: skip the addon message. The server reads addon messages through a fixed word list; a few owner words
-- ("yes fear", "no fear", "go") are only understood as a real party/raid chat line.
local function Say(word, chatOnly)
    local ch = Channel()
    if not ch then
        Print("|cffff4040" .. T("not in a group: add a bot first (/fb).") .. "|r")
        return false
    end
    -- 1) hidden addon message (the same path ForeverBots uses for group orders).
    --    Not blocked in combat, invisible in chat.
    local send = not chatOnly and (C_ChatInfo and C_ChatInfo.SendAddonMessage or SendAddonMessage)
    if send then
        local ok, res = pcall(send, PREFIX, word, ch)
        local sent = ok and (res == nil or res == true or res == 0
            or (Enum and Enum.SendAddonMessageResult and res == Enum.SendAddonMessageResult.Success))
        if sent then
            ShowLast(word)
            if DB.echo then PrintT('order "%s" sent.', word) end
            return true
        end
    end
    -- 2) regular chat. In combat SendChatMessage from addon code is blocked: the line
    --    is placed into the chat box, Enter will send it as your own (as ForeverBots does too).
    if InCombatLockdown and InCombatLockdown() then
        if ChatFrame_OpenChat then
            ChatFrame_OpenChat((ch == "RAID" and "/raid " or "/party ") .. word)
            PrintT('in combat: press Enter to send "%s".', word)
        else
            PrintT("in combat, type the order in %s: %s", T(ch == "RAID" and "raid chat" or "party chat"), word)
        end
        return true
    end
    SendChatMessage(word, ch)
    ShowLast(word)
    if DB.echo then PrintT('order "%s" sent.', word) end
    return true
end

-- target must be one of your group members; warns otherwise
local function TargetBot()
    local name = ValidBotName()
    if not name then
        Print("|cffff4040" .. T("target one of your bots first.") .. "|r")
    end
    return name
end

-- whisper order to your targeted bot. Returns true when sent / placed in the chat box.
local function Whisper(word)
    local name = TargetBot()
    if not name then return false end
    if InCombatLockdown and InCombatLockdown() then
        if ChatFrame_OpenChat then
            ChatFrame_OpenChat("/w " .. name .. " " .. word)
            PrintT('in combat: press Enter to whisper "%s" to %s.', word, name)
        else
            PrintT("in combat, whisper it yourself: /w %s %s", name, word)
        end
        return true
    end
    SendChatMessage(word, "WHISPER", nil, name)
    ShowLast(word)
    if DB.echo then PrintT('whispered "%s" to %s.', word, name) end
    return true
end

---------------------------------------------------------------------------------------------------- widgets
-- Fonts: the normal game font lacks Cyrillic, Korean and Chinese letters on most clients, so a language that needs them uses the
-- font the client ships for it. The first font file that loads wins (SetFont returns false for a missing file); on a client whose
-- own language is the wanted one, the game's standard font is tried first.
local FONT_CHAINS = {
    ruRU = { "Fonts\\FRIZQT___CYR.TTF", "Fonts\\ARIALN.TTF" },
    koKR = { "Fonts\\2002.TTF", "Fonts\\K_Damage.TTF", "Fonts\\ARIALN.TTF" },
    zhCN = { "Fonts\\ARKai_T.ttf", "Fonts\\ARHei.ttf", "Fonts\\ARKai_C.ttf" },
    zhTW = { "Fonts\\bLEI00D.ttf", "Fonts\\bKAI00M.ttf", "Fonts\\bHEI00M.ttf" },
}

local function ApplyFont(fs)
    local size = fs.fbSize or 10
    local code = fs.fbLang or lang          -- fbLang: a text that always shows one language (the names in the language tab)
    local l = LANG_BY_CODE[code]
    local chain = l and l.tr and FONT_CHAINS[l.tr]
    local own = STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF"
    if chain then
        if GetLocale and GetLocale() == code and fs:SetFont(own, size, "") ~= false then return end
        for _, path in ipairs(chain) do
            if fs:SetFont(path, size, "") ~= false then return end
        end
    end
    if fs:SetFont(own, size, "") == false then fs:SetFont("Fonts\\FRIZQT__.TTF", size, "") end
end

local function Tex(parent, layer, c, a)
    local t = parent:CreateTexture(nil, layer)
    t:SetColorTexture(c[1], c[2], c[3], a or c[4] or 1)
    return t
end

local function SetTex(t, c, a)
    t:SetColorTexture(c[1], c[2], c[3], a or c[4] or 1)
end

-- base + (target - base) * t
local function Mix(target, base, t)
    return {
        base[1] + (target[1] - base[1]) * t,
        base[2] + (target[2] - base[2]) * t,
        base[3] + (target[3] - base[3]) * t,
        1,
    }
end

local function NewText(parent, size, c)
    local fs = parent:CreateFontString(nil, "OVERLAY")
    fs.fbSize = size
    ApplyFont(fs)
    fs:SetTextColor(c[1], c[2], c[3])
    texts[#texts + 1] = fs
    return fs
end

local function ShowTip(owner, title, text, color)
    if not GameTooltip then return end
    local c = color or THEME.gold
    GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
    GameTooltip:SetText(title, c[1], c[2], c[3], 1, true)
    if text then GameTooltip:AddLine(text, 1, 1, 1, true) end
    GameTooltip:Show()
end

local function SavePos()
    if not panel then return end
    local pt, rel, rpt, x, y = panel:GetPoint(1)
    local relName = (type(rel) == "table" and rel.GetName and rel:GetName()) or "UIParent"
    DB.pos = { pt = pt, rel = relName, rpt = rpt, x = math.floor(x + 0.5), y = math.floor(y + 0.5) }
end

-- repaint a flat button according to its state (hover is a separate overlay)
local function Paint(b)
    local fill = THEME.btn
    if b.active then fill = Mix(b.color, THEME.btn, 0.30) end
    if b.down then fill = Mix(fill, { 0, 0, 0 }, 0.70) end
    SetTex(b.fill, fill)
    if b.isSegment then
        b.strip:SetAlpha(b.active and 1 or 0)
        local lc = b.active and THEME.text or THEME.muted
        b.label:SetTextColor(lc[1], lc[2], lc[3])
    elseif b.noStrip then
        b.strip:SetAlpha(0)
    else
        b.strip:SetAlpha(0.9)
    end
    b.label:ClearAllPoints()
    if b.leftLabel then
        b.label:SetPoint("LEFT", b, "LEFT", 32, b.down and -1 or 0)
    else
        b.label:SetPoint("CENTER", (b.isSegment or b.noStrip) and 0 or 1, b.down and -1 or 0)
    end
end

-- short accent flash after a click
local function Flash(b)
    b.flashT = 0
    b.flash:SetAlpha(0.55)
    b:SetScript("OnUpdate", function(self, elapsed)
        self.flashT = self.flashT + elapsed
        local a = 0.55 * (1 - self.flashT / 0.30)
        if a <= 0 then
            self.flash:SetAlpha(0)
            self:SetScript("OnUpdate", nil)
        else
            self.flash:SetAlpha(a)
        end
    end)
end

-- flat button: 1px outline, accent strip on the left, hover tint, press + flash feedback.
-- Set b.action (function) for the click, b.tipFn (or b.tipTitle / b.tipText) for the tooltip,
-- b.labelKey = the English label (re-translated on a language change).
local function MakeButton(parent, w, h, text, color)
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(w, h)
    b.color = color

    b.bd = Tex(b, "BACKGROUND", THEME.border)
    b.bd:SetAllPoints()
    b.fill = Tex(b, "BORDER", THEME.btn)
    b.fill:SetPoint("TOPLEFT", 1, -1)
    b.fill:SetPoint("BOTTOMRIGHT", -1, 1)
    b.hover = Tex(b, "ARTWORK", color)
    b.hover:SetAllPoints(b.fill)
    b.hover:SetAlpha(0)
    b.flash = Tex(b, "ARTWORK", color)
    b.flash:SetAllPoints(b.fill)
    b.flash:SetAlpha(0)
    b.strip = Tex(b, "ARTWORK", color)
    b.strip:SetPoint("TOPLEFT", 1, -1)
    b.strip:SetPoint("BOTTOMLEFT", 1, 1)
    b.strip:SetWidth(2)

    b.label = NewText(b, 10, THEME.text)
    b.labelKey = text
    b.label:SetText(T(text))
    Paint(b)

    b:SetScript("OnEnter", function(self)
        self.hover:SetAlpha(0.15)
        SetTex(self.bd, self.color, 0.75)
        if self.tipFn then self.tipFn(self)
        elseif self.tipTitle then ShowTip(self, self.tipTitle, self.tipText, self.color) end
    end)
    b:SetScript("OnLeave", function(self)
        self.hover:SetAlpha(0)
        SetTex(self.bd, THEME.border)
        self.down = false
        Paint(self)
        if GameTooltip then GameTooltip:Hide() end
    end)
    b:SetScript("OnMouseDown", function(self) self.down = true; Paint(self) end)
    b:SetScript("OnMouseUp",   function(self) self.down = false; Paint(self) end)
    b:SetScript("OnClick", function(self)
        Flash(self)
        if self.action then self.action(self) end
    end)
    return b
end

-- small square header button (lock / collapse); caller adds its icon and tooltip
local function MakeIconButton(parent, size)
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(size, size)
    b.hl = Tex(b, "BACKGROUND", THEME.text)
    b.hl:SetAllPoints()
    b.hl:SetAlpha(0)
    b:SetScript("OnEnter", function(self)
        self.hl:SetAlpha(0.10)
        if self.tipFn then self.tipFn(self) end
    end)
    b:SetScript("OnLeave", function(self)
        self.hl:SetAlpha(0)
        if GameTooltip then GameTooltip:Hide() end
    end)
    return b
end

-- section heading: coloured tick + small caps label + hairline to the right edge
local function MakeSection(parent, y, name, color)
    local sec = CreateFrame("Frame", nil, parent)
    sec:SetHeight(LABEL_H)
    sec:SetPoint("TOPLEFT", parent, "TOPLEFT", PAD, y)
    sec:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -PAD, y)
    local tick = Tex(sec, "ARTWORK", color)
    tick:SetSize(3, 8)
    tick:SetPoint("LEFT", sec, "LEFT", 0, 0)
    local fs = NewText(sec, 9, THEME.muted)
    fs:SetPoint("LEFT", tick, "RIGHT", 5, 0)
    fs:SetText(T(name))
    sectionTexts[#sectionTexts + 1] = { fs = fs, key = name }
    local line = Tex(sec, "ARTWORK", THEME.border)
    line:SetHeight(1)
    line:SetPoint("LEFT", fs, "RIGHT", 6, 0)
    line:SetPoint("RIGHT", sec, "RIGHT", 0, 0)
    return sec
end

-- Flags drawn from coloured rectangles (no texture files). Each flag is a function pix(x, y) -> colour key on an 18 x 14
-- grid; DrawFlag turns the rows into as few rectangles as possible.
local FLAG_COLORS = {
    w = { 0.96, 0.96, 0.96 }, r = { 0.80, 0.14, 0.20 }, b = { 0.12, 0.26, 0.60 }, nb = { 0.24, 0.23, 0.43 },
    k = { 0.08, 0.08, 0.08 }, y = { 0.98, 0.80, 0.12 }, g = { 0.00, 0.55, 0.27 }, br = { 0.45, 0.25, 0.12 },
}
local FLAG_PIX = {
    us = function(x, y)
        if x < 8 and y < 8 then
            if x % 2 == 1 and y % 2 == 1 and x <= 5 and y <= 5 then return "w" end
            return "nb"
        end
        return (math.floor(y / 2) % 2 == 0) and "r" or "w"
    end,
    gb = function(x, y)
        if (x >= 8 and x <= 9) or (y >= 6 and y <= 7) then return "r" end
        if (x >= 7 and x <= 10) or (y >= 5 and y <= 8) then return "w" end
        local d1 = math.abs(x * 13 / 17 - y)
        local d2 = math.abs((17 - x) * 13 / 17 - y)
        local d = math.min(d1, d2)
        if d <= 0.55 then return "r" end
        if d <= 1.5 then return "w" end
        return "b"
    end,
    de = function(x, y) if y < 5 then return "k" elseif y < 9 then return "r" end return "y" end,
    es = function(x, y) if y < 4 or y >= 10 then return "r" end return "y" end,
    mx = function(x, y)
        if x >= 8 and x <= 9 and y >= 5 and y <= 8 then return "br" end
        if x < 6 then return "g" elseif x < 12 then return "w" end
        return "r"
    end,
    fr = function(x, y) if x < 6 then return "b" elseif x < 12 then return "w" end return "r" end,
    it = function(x, y) if x < 6 then return "g" elseif x < 12 then return "w" end return "r" end,
    kr = function(x, y)
        if x >= 6 and x <= 11 and y >= 3 and y <= 10 then return (y <= 6) and "r" or "b" end
        local cx = (x <= 3) or (x >= 14)
        if cx and (y == 1 or y == 3 or y == 10 or y == 12) then return "k" end
        return "w"
    end,
    br = function(x, y)
        if (x - 8.5) ^ 2 + (y - 6.5) ^ 2 <= 6.2 then return "b" end
        if math.abs(x - 8.5) / 8 + math.abs(y - 6.5) / 5.5 <= 1 then return "y" end
        return "g"
    end,
    ru = function(x, y) if y < 5 then return "w" elseif y < 9 then return "b" end return "r" end,
    cn = function(x, y)
        if (x >= 3 and x <= 4 and y >= 1 and y <= 6) or (y >= 3 and y <= 4 and x >= 1 and x <= 6) then return "y" end
        if (x == 8 and (y == 1 or y == 7)) or (x == 9 and (y == 3 or y == 5)) then return "y" end
        return "r"
    end,
    tw = function(x, y)
        if x < 9 and y < 7 then
            if ((x == 3 or x == 4) and (y >= 2 and y <= 3)) or ((x == 2 or x == 5) and (y >= 2 and y <= 3))
                or ((y == 1 or y == 4) and (x == 3 or x == 4)) then return "w" end
            return "b"
        end
        return "r"
    end,
}

local function DrawFlag(parent, code, ox, oy)
    local pix = FLAG_PIX[code]
    if not pix then return end
    local function Rect(col, x, y, w, h)
        local c = FLAG_COLORS[col]
        local tx = parent:CreateTexture(nil, "ARTWORK")
        tx:SetColorTexture(c[1], c[2], c[3], 1)
        tx:SetSize(w, h)
        tx:SetPoint("TOPLEFT", parent, "TOPLEFT", ox + x, -(oy + y))
    end
    local rows = {}
    for y = 0, 13 do
        local runs, cur, start = {}, nil, 0
        for x = 0, 17 do
            local c = pix(x, y)
            if c ~= cur then
                if cur then runs[#runs + 1] = { cur, start, x - start } end
                cur, start = c, x
            end
        end
        runs[#runs + 1] = { cur, start, 18 - start }
        local sig = {}
        for _, r in ipairs(runs) do sig[#sig + 1] = r[1] .. ":" .. r[2] .. ":" .. r[3] end
        rows[y] = { runs = runs, sig = table.concat(sig, ",") }
    end
    local y = 0
    while y <= 13 do
        local y2 = y
        while y2 < 13 and rows[y2 + 1].sig == rows[y].sig do y2 = y2 + 1 end
        for _, r in ipairs(rows[y].runs) do Rect(r[1], r[2], y, r[3], y2 - y + 1) end
        y = y2 + 1
    end
    -- thin outline around the flag
    local function Line(x, y, w, h)
        local tx = parent:CreateTexture(nil, "ARTWORK")
        tx:SetColorTexture(0.35, 0.38, 0.45, 1)
        tx:SetSize(w, h)
        tx:SetPoint("TOPLEFT", parent, "TOPLEFT", ox + x, -(oy + y))
    end
    Line(-1, -1, 20, 1)
    Line(-1, 14, 20, 1)
    Line(-1, 0, 1, 14)
    Line(18, 0, 1, 14)
end

-- small window with the invite link: an addon can't open a web page, so the link is in a text box, already selected
local function ShowDiscord()
    if not discordFrame then
        local f = CreateFrame("Frame", "ForeverBotsPanelDiscord", UIParent)
        f:SetSize(330, 124)
        f:SetPoint("CENTER", UIParent, "CENTER", 0, 80)
        f:SetFrameStrata("DIALOG")
        f:SetClampedToScreen(true)
        f:SetMovable(true)
        f:EnableMouse(true)
        f:RegisterForDrag("LeftButton")
        f:SetScript("OnDragStart", f.StartMoving)
        f:SetScript("OnDragStop", f.StopMovingOrSizing)
        local bd = Tex(f, "BACKGROUND", THEME.border)
        bd:SetAllPoints()
        local bg = Tex(f, "BORDER", THEME.bg)
        bg:SetPoint("TOPLEFT", 1, -1)
        bg:SetPoint("BOTTOMRIGHT", -1, 1)
        local bar = Tex(f, "ARTWORK", THEME.header)
        bar:SetPoint("TOPLEFT", 1, -1)
        bar:SetPoint("TOPRIGHT", -1, -1)
        bar:SetHeight(24)
        local line = Tex(f, "OVERLAY", DISCORD, 0.8)
        line:SetHeight(1)
        line:SetPoint("TOPLEFT", 1, -25)
        line:SetPoint("TOPRIGHT", -1, -25)
        local title = NewText(f, 11, DISCORD)
        title:SetPoint("TOPLEFT", f, "TOPLEFT", 12, -8)
        title:SetText("Discord")
        local hint = NewText(f, 10, THEME.muted)
        hint:SetPoint("TOPLEFT", f, "TOPLEFT", 12, -36)
        hint:SetWidth(306)
        hint:SetJustifyH("LEFT")
        f.hint = hint
        local ebBg = Tex(f, "ARTWORK", THEME.btn)
        ebBg:SetPoint("TOPLEFT", f, "TOPLEFT", 12, -62)
        ebBg:SetSize(306, 24)
        local eb = CreateFrame("EditBox", nil, f)
        eb:SetPoint("TOPLEFT", f, "TOPLEFT", 12, -62)
        eb:SetSize(306, 24)
        eb:SetFontObject("ChatFontNormal")
        eb:SetTextInsets(7, 7, 0, 0)
        eb:SetAutoFocus(false)
        eb:SetText(DISCORD_URL)
        eb:SetScript("OnEscapePressed", function() f:Hide() end)
        eb:SetScript("OnEnterPressed", function() f:Hide() end)
        eb:SetScript("OnEditFocusGained", function(self) self:HighlightText() end)
        eb:SetScript("OnTextChanged", function(self)       -- the link can't be edited by accident
            if self:GetText() ~= DISCORD_URL then
                self:SetText(DISCORD_URL)
                self:HighlightText()
            end
        end)
        f.edit = eb
        local close = MakeButton(f, 90, 22, "Close", THEME.gold)
        close:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -12, 10)
        close.action = function() f:Hide() end
        allButtons[#allButtons + 1] = close
        f:SetScript("OnShow", function(self)
            self.edit:SetText(DISCORD_URL)
            self.edit:SetFocus()
            self.edit:HighlightText()
        end)
        if UISpecialFrames then tinsert(UISpecialFrames, "ForeverBotsPanelDiscord") end   -- Esc closes it
        discordFrame = f
    end
    discordFrame.hint:SetText(T("Press Ctrl+C to copy the link, then paste it into your browser."))
    discordFrame:Show()
end

-- round-ish chat-bubble icon for the header
local function MakeDiscordIcon(parent)
    local b = MakeIconButton(parent, 18)
    local face = Tex(b, "ARTWORK", DISCORD)
    face:SetSize(14, 10)
    face:SetPoint("CENTER", 0, 1)
    local tail = Tex(b, "ARTWORK", DISCORD)
    tail:SetSize(4, 2)
    tail:SetPoint("TOP", face, "BOTTOM", 0, 0)
    local e1 = Tex(b, "OVERLAY", { 1, 1, 1 })
    e1:SetSize(2, 3)
    e1:SetPoint("CENTER", -2, 2)
    local e2 = Tex(b, "OVERLAY", { 1, 1, 1 })
    e2:SetSize(2, 3)
    e2:SetPoint("CENTER", 2, 2)
    b.tipFn = function(self) ShowTip(self, "Discord", T(DISCORD_TIP), DISCORD) end
    b:SetScript("OnClick", function() ShowDiscord() end)
    return b
end

local function ApplyLock()
    if not (panel and panel.lockTex) then return end
    panel.lockTex:SetTexture(DB.locked
        and "Interface\\Buttons\\LockButton-Locked-Up"
        or "Interface\\Buttons\\LockButton-Unlocked-Up")
    local c = DB.locked and THEME.gold or THEME.muted
    panel.lockTex:SetVertexColor(c[1], c[2], c[3])
end

-- highlight the active option of a segment switch (DB[key] = index of the active segment)
local function ApplySegments(key)
    local list = segs[key]
    if not list then return end
    for _, b in ipairs(list) do
        b.active = (DB[key] == b.index)
        Paint(b)
    end
end

local function ApplyAllSegments()
    for key in pairs(segs) do ApplySegments(key) end
end

-- collapse = header only. keepTop: re-anchor so the top edge stays where it is.
local function ApplyCollapse(keepTop)
    if not (panel and body) then return end
    local c = DB.collapsed
    if c then body:Hide(); tabBar:Hide() else body:Show(); tabBar:Show() end
    if panel.vbar then
        if c then panel.vbar:Show() else panel.vbar:Hide() end
    end
    local newH = c and (HEAD_H + 2) or panel.fullH
    if keepTop then
        local oldH = panel:GetHeight()
        local pt, rel, rpt, x, y = panel:GetPoint(1)
        if pt then
            local dh = oldH - newH
            local shift = 0
            if pt:find("BOTTOM") then shift = dh
            elseif not pt:find("TOP") then shift = dh / 2 end
            panel:SetHeight(newH)
            panel:ClearAllPoints()
            panel:SetPoint(pt, rel or UIParent, rpt or pt, x or 0, (y or 0) + shift)
            SavePos()
            return
        end
    end
    panel:SetHeight(newH)
end

-- switch tab: shows that page, fits the panel height to it
local function SetPage(i, keepTop)
    if not pages[i] then i = 1 end
    DB.page = i
    for k, f in ipairs(pages) do
        if k == i then f:Show() else f:Hide() end
    end
    for k, t in ipairs(tabs) do
        local on = (k == i)
        t.ul:SetAlpha(on and 1 or 0)
        local c = on and THEME.text or THEME.muted
        t.label:SetTextColor(c[1], c[2], c[3])
    end
    panel.fullH = pages[i].fullH
    ApplyCollapse(keepTop)
    RefreshStatus()
end

-- re-applies the language to everything that shows text: fonts first, then every label
local function ApplyLanguage()
    for _, fs in ipairs(texts) do ApplyFont(fs) end
    for _, b in ipairs(allButtons) do
        if b.labelKey then b.label:SetText(T(b.labelKey)) end
    end
    for _, s in ipairs(sectionTexts) do s.fs:SetText(T(s.key)) end
    for i, t in ipairs(tabs) do
        t.label:SetText(PAGES[i].isLang and LANG_BY_CODE[lang].short or T(PAGES[i].label))
    end
    if titleFS then titleFS:SetText(T("BOT ORDERS")) end
    for _, fn in ipairs(langHooks) do fn() end
    for _, b in ipairs(langCells) do
        b.active = (b.code == lang)
        Paint(b)
    end
    RefreshStatus()
end

local function SetLang(code, quiet)
    if not LANG_BY_CODE[code] then return end
    lang = code
    DB.lang = code
    ApplyLanguage()
    if not quiet then PrintT("language: %s", LANG_BY_CODE[code].name) end
end

---------------------------------------------------------------------------------------------------- build the panel
-- builds one section's content at offset y inside page frame f; returns the height it used
local function BuildContent(f, y, sec)
    local kind = sec.kind or "buttons"

    if kind == "buttons" then
        local col, row = 0, 0
        for _, d in ipairs(sec.items) do
            local span = d.span or 1
            if col + span > COLS then col = 0; row = row + 1 end
            local w = span * BTN_W + (span - 1) * GAP
            local b = MakeButton(f, w, BTN_H, d.label, sec.color)
            b:SetPoint("TOPLEFT", f, "TOPLEFT", PAD + col * (BTN_W + GAP), y - row * (BTN_H + GAP))
            b.tipFn = function(self)
                ShowTip(self, T(d.label), T(d.tip) .. "\n|cff" .. THEME.info .. T("Order: ") .. d.word
                    .. (d.whisper and ("  (" .. T("whisper to your target") .. ")") or "") .. "|r", self.color)
            end
            b.needsGroup = not d.whisper
            b.needsBot = d.whisper and true or false
            b.action = function()
                if d.whisper then Whisper(d.word) else Say(d.word, d.chat) end
            end
            allButtons[#allButtons + 1] = b
            col = col + span
        end
        return (row + 1) * BTN_H + row * GAP

    elseif kind == "segments" then
        local n = #sec.options
        local segW = math.floor((INNER_W - (n - 1) * GAP) / n)
        segs[sec.key] = segs[sec.key] or {}
        for i, o in ipairs(sec.options) do
            local w = (i == n) and (INNER_W - (n - 1) * (segW + GAP)) or segW
            local b = MakeButton(f, w, SEG_H, o.label, o.color or sec.color)
            b.isSegment = true
            b.index = i
            b:SetPoint("TOPLEFT", f, "TOPLEFT", PAD + (i - 1) * (segW + GAP), y)
            b.tipFn = function(self)
                local extra = sec.localOnly and "" or ("\n|cff" .. THEME.info .. T("Order: ") .. o.word .. "|r")
                ShowTip(self, T(sec.tipPrefix or "") .. T(o.label), T(o.tip) .. extra, self.color)
            end
            b.needsGroup = not sec.localOnly
            b.action = function()
                if sec.localOnly then
                    DB[sec.key] = i
                    ApplySegments(sec.key)
                elseif Say(o.word) then   -- only switch the highlight when the order really went out
                    DB[sec.key] = i
                    ApplySegments(sec.key)
                end
            end
            allButtons[#allButtons + 1] = b
            segs[sec.key][#segs[sec.key] + 1] = b
            Paint(b)
        end
        return SEG_H

    elseif kind == "slider" then
        -- follow distance 1-20 yd; the order is sent when you let go of the slider
        local trackW = INNER_W - 52
        local s = CreateFrame("Slider", nil, f)
        s:SetOrientation("HORIZONTAL")
        s:SetSize(trackW, 22)
        s:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, y)
        s:EnableMouse(true)
        local track = Tex(s, "BACKGROUND", THEME.border)
        track:SetHeight(4)
        track:SetPoint("LEFT", s, "LEFT", 0, 0)
        track:SetPoint("RIGHT", s, "RIGHT", 0, 0)
        local fill = Tex(s, "BORDER", sec.color)
        fill:SetHeight(4)
        fill:SetPoint("LEFT", s, "LEFT", 0, 0)
        s:SetThumbTexture("Interface\\Buttons\\WHITE8X8")
        local thumb = s:GetThumbTexture()
        thumb:SetSize(8, 16)
        thumb:SetVertexColor(THEME.text[1], THEME.text[2], THEME.text[3])
        local val = NewText(f, 10, THEME.text)
        val:SetPoint("TOPLEFT", f, "TOPLEFT", PAD + trackW + 10, y - 5)
        s:SetMinMaxValues(1, 20)
        s:SetValueStep(1)
        if s.SetObeyStepOnDrag then s:SetObeyStepOnDrag(true) end
        local shown = DB.distance
        local function ShowVal(v)
            v = math.floor(v + 0.5)
            shown = v
            val:SetText(T("%d yd"):format(v))
            fill:SetWidth(math.max(1, (v - 1) / 19 * trackW))
        end
        langHooks[#langHooks + 1] = function() ShowVal(shown) end
        s:SetScript("OnValueChanged", function(_, v) ShowVal(v) end)
        s:SetScript("OnMouseUp", function(self)
            local v = math.floor(self:GetValue() + 0.5)
            if Say("distance " .. v) then DB.distance = v else self:SetValue(DB.distance) end
        end)
        s:SetScript("OnEnter", function(self)
            ShowTip(self, T("Follow distance"),
                T("How many yards the bots follow you (1-20). Drag, the order is sent when you let go.")
                .. "\n|cff" .. THEME.info .. T("Order: ") .. "distance <1-20>|r", sec.color)
        end)
        s:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)
        s:SetValue(DB.distance)
        ShowVal(DB.distance)
        return 22

    elseif kind == "icons" then
        -- eight raid icons; a click assigns the icon (with the chosen role) to your targeted bot
        local iw = math.floor((INNER_W - 7 * GAP) / 8)    -- 30
        for i = 1, 8 do
            local b = MakeButton(f, iw, 26, "", sec.color)
            b.noStrip = true
            b.labelKey = nil
            b:SetPoint("TOPLEFT", f, "TOPLEFT", PAD + (i - 1) * (iw + GAP), y)
            local ic = b:CreateTexture(nil, "OVERLAY")
            ic:SetTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcons")
            local c, r = (i - 1) % 4, math.floor((i - 1) / 4)
            ic:SetTexCoord(c * 0.25, (c + 1) * 0.25, r * 0.25, (r + 1) * 0.25)
            ic:SetSize(18, 18)
            ic:SetPoint("CENTER")
            b.icon = ic
            b.needsBot = true
            b.tipFn = function(self)
                local role = MARK_ROLES[DB.markRole]
                ShowTip(self, T("Assign %s"):format(T(ICON_LABELS[i])),
                    T("Gives your targeted bot this raid icon with the role '%s'."):format(T(role.label))
                    .. "\n|cff" .. THEME.info .. T("Order: ") .. "assign <target> " .. ICONS[i] .. " " .. role.word .. "|r",
                    self.color)
            end
            b.action = function()
                local name = TargetBot()
                if name then Say("assign " .. name .. " " .. ICONS[i] .. " " .. MARK_ROLES[DB.markRole].word) end
            end
            allButtons[#allButtons + 1] = b
            Paint(b)
        end
        return 26

    elseif kind == "target" then
        local fs = NewText(f, 10, THEME.text)
        fs:SetPoint("TOPLEFT", f, "TOPLEFT", PAD + 2, y - 1)
        targetLabels[#targetLabels + 1] = fs
        return 14

    elseif kind == "languages" then
        -- every client language: flag + its own name; the one in use is lit. Two columns.
        local cw = math.floor((INNER_W - GAP) / 2)
        for i, l in ipairs(LANGS) do
            local col, row = (i - 1) % 2, math.floor((i - 1) / 2)
            local w = (col == 1) and (INNER_W - cw - GAP) or cw
            local b = MakeButton(f, w, BTN_H, "", sec.color)
            b.isSegment, b.leftLabel, b.code = true, true, l.code
            b.labelKey = nil
            b.label.fbLang = l.code              -- the name always uses the font of its own language
            ApplyFont(b.label)
            b.label:SetText(l.name)
            b:SetPoint("TOPLEFT", f, "TOPLEFT", PAD + col * (cw + GAP), y - row * (BTN_H + GAP))
            DrawFlag(b, l.flag, 7, 5)
            b.tipFn = function(self) ShowTip(self, l.name .. "  (" .. l.code .. ")", T(LANG_TIP), self.color) end
            b.action = function() SetLang(l.code) end
            langCells[#langCells + 1] = b
            allButtons[#allButtons + 1] = b
            Paint(b)
        end
        return 6 * BTN_H + 5 * GAP

    elseif kind == "discord" then
        local b = MakeButton(f, INNER_W, BTN_H, "Join Discord", sec.color)
        b:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, y)
        b.tipFn = function(self) ShowTip(self, "Discord", T(DISCORD_TIP), DISCORD) end
        b.action = function() ShowDiscord() end
        allButtons[#allButtons + 1] = b
        return BTN_H
    end
    return 0
end

local function Build()
    if panel then return end
    panel = CreateFrame("Frame", "ForeverBotsPanelFrame", UIParent)
    -- LOW: the panel sits UNDER interface windows — character, bags, quest log
    -- etc. cover it. Over the game world itself the panel is visible as before.
    panel:SetFrameStrata("LOW")
    panel:SetClampedToScreen(true)
    panel:SetMovable(true)
    panel:EnableMouse(true)
    panel:RegisterForDrag("LeftButton")
    panel:SetScript("OnDragStart", function(self)
        if DB.locked then return end
        if InCombatLockdown and InCombatLockdown() then
            PrintT("the panel can't be moved in combat — move it after the fight.")
            return
        end
        self:StartMoving()
    end)
    panel:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        SavePos()
    end)
    panel:SetWidth(PANEL_W)

    -- frame: 1px outline + background
    local bd = Tex(panel, "BACKGROUND", THEME.border)
    bd:SetAllPoints()
    local bg = Tex(panel, "BORDER", THEME.bg)
    bg:SetPoint("TOPLEFT", 1, -1)
    bg:SetPoint("BOTTOMRIGHT", -1, 1)

    -- header
    local head = CreateFrame("Frame", nil, panel)
    head:SetHeight(HEAD_H)
    head:SetPoint("TOPLEFT", panel, "TOPLEFT", 1, -1)
    head:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -1, -1)
    local headBg = Tex(head, "BACKGROUND", THEME.header)
    headBg:SetAllPoints()
    local headLine = Tex(head, "BORDER", THEME.gold, 0.55)
    headLine:SetHeight(1)
    headLine:SetPoint("BOTTOMLEFT", head, "BOTTOMLEFT", 0, 0)
    headLine:SetPoint("BOTTOMRIGHT", head, "BOTTOMRIGHT", 0, 0)

    panel.dot = Tex(head, "ARTWORK", THEME.bad)
    panel.dot:SetSize(6, 6)
    panel.dot:SetPoint("LEFT", head, "LEFT", 9, 0)

    titleFS = NewText(head, 10, THEME.gold)
    titleFS:SetPoint("LEFT", panel.dot, "RIGHT", 7, 0)
    titleFS:SetText(T("BOT ORDERS"))
    lastFS = NewText(head, 10, THEME.muted)
    lastFS:SetPoint("LEFT", titleFS, "RIGHT", 6, 0)
    lastFS:SetJustifyH("LEFT")
    if lastFS.SetWordWrap then lastFS:SetWordWrap(false) end

    -- invisible hit area over dot + title: tooltip with version and credits; still drags the panel
    local titleHit = CreateFrame("Button", nil, head)
    titleHit:SetPoint("TOPLEFT", panel.dot, "TOPLEFT", -4, 9)
    titleHit:SetPoint("BOTTOMRIGHT", titleFS, "BOTTOMRIGHT", 4, -9)
    titleHit:RegisterForDrag("LeftButton")
    titleHit:SetScript("OnDragStart", function() panel:GetScript("OnDragStart")(panel) end)
    titleHit:SetScript("OnDragStop",  function() panel:GetScript("OnDragStop")(panel) end)
    titleHit:SetScript("OnEnter", function(self)
        ShowTip(self, "ForeverBots Panel " .. VERSION,
            T("Bot orders panel for ForeverBots / PlayerbotV2.\nGreen dot: you are in a group. Red: no group.")
            .. "\n|cff" .. THEME.info .. T("Credits: ") .. CREDITS .. "|r")
    end)
    titleHit:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)

    -- lock button: pin/unpin
    local lock = MakeIconButton(head, 18)
    lock:SetPoint("RIGHT", head, "RIGHT", -5, 0)
    panel.lockTex = lock:CreateTexture(nil, "ARTWORK")
    panel.lockTex:SetSize(13, 13)
    panel.lockTex:SetPoint("CENTER")
    lock:SetScript("OnClick", function()
        DB.locked = not DB.locked
        ApplyLock()
        PrintT(DB.locked and "panel locked (dragging disabled)." or "panel unlocked: drag it by the top bar.")
    end)
    lock.tipFn = function(self)
        ShowTip(self, T(DB.locked and "Panel locked" or "Panel unlocked"),
            T("Click: lock / unlock.\nDrag by the top bar (when unlocked).\nCommands: /fbp lock, /fbp unlock."))
    end
    ApplyLock()

    -- collapse button: a minus that turns into a plus while collapsed
    local colBtn = MakeIconButton(head, 18)
    colBtn:SetPoint("RIGHT", lock, "LEFT", -2, 0)
    local hbar = Tex(colBtn, "ARTWORK", THEME.muted)
    hbar:SetSize(8, 2)
    hbar:SetPoint("CENTER")
    panel.vbar = Tex(colBtn, "ARTWORK", THEME.muted)
    panel.vbar:SetSize(2, 8)
    panel.vbar:SetPoint("CENTER")
    panel.vbar:Hide()
    colBtn:SetScript("OnClick", function()
        DB.collapsed = not DB.collapsed
        ApplyCollapse(true)
    end)
    colBtn.tipFn = function(self)
        ShowTip(self, T(DB.collapsed and "Expand" or "Collapse"),
            T("Show / hide the buttons, keep only the header.\nCommand: /fbp collapse."))
    end

    -- Discord: opens a small window with the invite link to copy
    local disc = MakeDiscordIcon(head)
    disc:SetPoint("RIGHT", colBtn, "LEFT", -2, 0)
    lastFS:SetPoint("RIGHT", disc, "LEFT", -6, 0)

    -- tab bar
    tabBar = CreateFrame("Frame", nil, panel)
    tabBar:SetHeight(TAB_H)
    tabBar:SetPoint("TOPLEFT", panel, "TOPLEFT", 1, -(1 + HEAD_H))
    tabBar:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -1, -(1 + HEAD_H))
    local tabLine = Tex(tabBar, "BORDER", THEME.border)
    tabLine:SetHeight(1)
    tabLine:SetPoint("BOTTOMLEFT", tabBar, "BOTTOMLEFT", 0, 0)
    tabLine:SetPoint("BOTTOMRIGHT", tabBar, "BOTTOMRIGHT", 0, 0)
    local nTabs = #PAGES
    local tabW = math.floor((PANEL_W - 2 - 34) / (nTabs - 1))      -- the last (language) tab gets the rest, about 34 px
    for i, pg in ipairs(PAGES) do
        local t = CreateFrame("Button", nil, tabBar)
        t:SetSize(pg.isLang and (PANEL_W - 2 - (nTabs - 1) * tabW) or tabW, TAB_H)
        t:SetPoint("TOPLEFT", tabBar, "TOPLEFT", (i - 1) * tabW, 0)
        t.hl = Tex(t, "BACKGROUND", THEME.text)
        t.hl:SetAllPoints()
        t.hl:SetAlpha(0)
        t.ul = Tex(t, "ARTWORK", THEME.gold)
        t.ul:SetHeight(2)
        t.ul:SetPoint("BOTTOMLEFT", t, "BOTTOMLEFT", 0, 0)
        t.ul:SetPoint("BOTTOMRIGHT", t, "BOTTOMRIGHT", 0, 0)
        t.ul:SetAlpha(0)
        t.label = NewText(t, 9, THEME.muted)
        t.label:SetPoint("CENTER", 0, 1)
        t.label:SetText(pg.isLang and LANG_BY_CODE[lang].short or T(pg.label))
        t:SetScript("OnEnter", function(self)
            self.hl:SetAlpha(0.06)
            if pg.isLang then ShowTip(self, T("Language"), T(LANG_TIP)) end
        end)
        t:SetScript("OnLeave", function(self)
            self.hl:SetAlpha(0)
            if GameTooltip then GameTooltip:Hide() end
        end)
        t:SetScript("OnClick", function()
            if GameTooltip then GameTooltip:Hide() end
            SetPage(i, true)
        end)
        tabs[i] = t
    end

    -- body: one frame per tab
    body = CreateFrame("Frame", nil, panel)
    body:SetPoint("TOPLEFT", panel, "TOPLEFT", 0, -(1 + HEAD_H + TAB_H))
    body:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", 0, 0)
    for pi, pg in ipairs(PAGES) do
        local f = CreateFrame("Frame", nil, body)
        f:SetAllPoints(body)
        f:Hide()
        local y = -PAD
        for si, sec in ipairs(pg.sections) do
            if si > 1 then y = y - SEC_GAP end
            MakeSection(f, y, sec.name, sec.color)
            y = y - LABEL_H - 4
            y = y - BuildContent(f, y, sec)
        end
        f.fullH = 2 + HEAD_H + TAB_H + (-y) + PAD
        pages[pi] = f
    end
end

local function Restore()
    if not panel then return end
    panel:ClearAllPoints()
    local p = DB.pos
    if p and p.pt then
        local rel = (p.rel and _G[p.rel]) or UIParent
        panel:SetPoint(p.pt, rel, p.rpt or "CENTER", p.x or 0, p.y or 0)
    else
        panel:SetPoint("CENTER", UIParent, "CENTER", 0, 220)
    end
    panel:SetScale(DB.scale or 0.9)
    SetPage(DB.page, false)
    if DB.shown then panel:Show() else panel:Hide() end
end

local function Toggle()
    if not panel then return end
    DB.shown = not panel:IsShown()
    if DB.shown then panel:Show() else panel:Hide() end
end

---------------------------------------------------------------------------------------------------- loading and commands
local function Clamp(v, lo, hi, def)
    if type(v) ~= "number" or v < lo or v > hi then return def end
    return math.floor(v)
end

local loader = CreateFrame("Frame")
loader:RegisterEvent("ADDON_LOADED")
loader:SetScript("OnEvent", function(self, event, name)
    if event ~= "ADDON_LOADED" then
        RefreshStatus()          -- group or target changed: update dot, dimming, target texts
        return
    end
    if name ~= ADDON_NAME then return end
    self:UnregisterEvent("ADDON_LOADED")
    DB = ForeverBotsPanelDB
    if type(DB) ~= "table" then
        -- settings of the old FBPanelEN addon are taken over once
        DB = {}
        if type(FBPanelENDB) == "table" then
            for k, v in pairs(FBPanelENDB) do DB[k] = v end
        end
        ForeverBotsPanelDB = DB
    end
    for k, v in pairs(DEFAULTS) do
        if DB[k] == nil then DB[k] = v end
    end
    DB.stance    = Clamp(DB.stance, 1, #STANCES, 1)
    DB.page      = Clamp(DB.page, 1, #PAGES, 1)
    DB.markRole  = Clamp(DB.markRole, 1, #MARK_ROLES, 1)
    DB.distance  = Clamp(DB.distance, 1, 20, 8)
    DB.formation = Clamp(DB.formation, 1, 4, nil)
    DB.spacing   = Clamp(DB.spacing, 1, 3, nil)
    -- first start: the client's own language if the panel has it, English otherwise; afterwards the saved choice
    if DB.lang == "en" then DB.lang = "enUS" elseif DB.lang == "ru" then DB.lang = "ruRU" end   -- values of FBPanelEN 2.x
    if not LANG_BY_CODE[DB.lang] then
        local loc = GetLocale and GetLocale() or ""
        DB.lang = LANG_BY_CODE[loc] and loc or "enUS"
    end
    lang = DB.lang
    Build()
    Restore()
    ApplyAllSegments()
    ApplyLanguage()
    -- group / target events differ between client versions: ignore the ones that don't exist
    for _, ev in ipairs({ "GROUP_ROSTER_UPDATE", "PARTY_MEMBERS_CHANGED", "RAID_ROSTER_UPDATE",
                          "PLAYER_TARGET_CHANGED", "PLAYER_ENTERING_WORLD" }) do
        pcall(self.RegisterEvent, self, ev)
    end
    RefreshStatus()
    Print("|cff" .. THEME.info .. "v" .. VERSION .. "|r " .. T("bot orders panel ready: /fbp to show/hide, /fbp lock to pin, /fbp help for help."))
end)

SLASH_FBP1 = "/fbp"
SLASH_FBP2 = "/foreverbotspanel"
SlashCmdList.FBP = function(msg)
    msg = strtrim(msg or "")
    local verb, arg = strsplit(" ", strlower(msg))
    if verb == "lock" then
        DB.locked = true
        ApplyLock()
        PrintT("panel locked.")
    elseif verb == "unlock" then
        DB.locked = false
        ApplyLock()
        PrintT("panel unlocked: drag it by the top bar.")
    elseif verb == "collapse" then
        DB.collapsed = not DB.collapsed
        ApplyCollapse(true)
    elseif verb == "reset" then
        if panel then
            panel:ClearAllPoints()
            panel:SetPoint("CENTER", UIParent, "CENTER", 0, 220)
            SavePos()
        end
        PrintT("position reset to the center.")
    elseif verb == "scale" then
        local n = tonumber(arg)
        if n and panel then
            DB.scale = math.max(0.6, math.min(1.5, n))
            panel:SetScale(DB.scale)
            SavePos()
        end
        PrintT("scale: %.2f  (/fbp scale 0.6-1.5)", DB.scale or 0.9)
    elseif verb == "echo" then
        if arg == "on" then DB.echo = true
        elseif arg == "off" then DB.echo = false
        else DB.echo = not DB.echo end
        PrintT("chat confirmations: %s  (/fbp echo on|off)", T(DB.echo and "on" or "off"))
    elseif verb == "lang" or verb == "language" then
        local want = FindLang(arg)
        if want then
            SetLang(want)
        else
            PrintT("language: %s", LANG_BY_CODE[lang].name)
            Print("/fbp lang  en | gb | de | es | mx | fr | it | ko | br | ru | cn | tw")
        end
    elseif verb == "help" then
        PrintT("ForeverBots Panel %s — six tabs: ORDERS (combat, position, regroup, stance), UTILITY (loot, vendor, quests, info), GROUP (formation, spacing, distance), TANKS (tank / raid icons), BOT (whisper orders to your targeted bot) and the language tab with the Discord link.", VERSION)
        PrintT("/fbp — show/hide;  /fbp lock | unlock — pin;  /fbp collapse — header only;  /fbp reset — center;  /fbp scale 0.6-1.5;  /fbp echo on|off;  /fbp lang <code>.")
        PrintT("Credits: %s", CREDITS)
    else
        Toggle()
    end
end
