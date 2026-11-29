ForeverBots Panel — bot orders panel (12 languages)
===================================================
Version 2.2.0 · companion for the ForeverBots addon (WoW Forever servers, PlayerbotV2)
Formerly "FBPanelEN". Credits: Tempritscher
Discord: https://discord.gg/XQQFeCHJJR

WHAT IT IS
----------
A compact, movable panel with buttons for (almost) all bot commands. Flat dark design, six tabs,
colour-coded sections. The words it sends are the ones from the "Bot Commands Cheat Sheet".

INSTALL
-------
1. Copy the ForeverBotsPanel folder entirely into:
      <client>\_forever_\Interface\AddOns\ForeverBotsPanel
   (next to the ForeverBots folder; the folder name must stay ForeverBotsPanel)
2. If you still have the old FBPanelEN (or the old Russian FBPanel) folder, delete it: the commands
   would clash. Your old settings are taken over automatically the first time (position, size, ...).
3. Restart the client or do a /reload.
4. If the addon is marked as out of date on the character selection screen,
   enable "Load out of date AddOns".

LANGUAGES
---------
The last tab (small, on the right, it shows the code of the current language) lists every language of the
WoW client: English (US), English (UK), Deutsch, Español (ES), Español (MX), Français, Italiano, 한국어,
Português (BR), Русский, 简体中文, 繁體中文. Click one and the whole panel switches at once (labels, tabs, tooltips,
chat messages). Your choice is saved. Chat command: /fbp lang <code> (en, gb, de, es, mx, fr, it, ko, br, ru, cn, tw).
* The first start uses the language of your game client if the panel has it, English otherwise.
* Only the TEXT changes. The words sent to the server (pull, follow, formation circle ...) are always the
  English ones, so the orders work the same in every language.
* Each language uses the font the client ships for it (Cyrillic, Korean, Chinese). If a font file is
  missing on your client you may see empty boxes instead of letters: then pick another language.
  Tooltips use the game's own tooltip font.
* The translations are first drafts without native proofreading. They are in ForeverBotsPanel_Locales.lua:
  every line is  ["English text"] = "translation",  — edit the right-hand side. A text that is missing
  is simply shown in English.

DISCORD
-------
The blue Discord button in the header (and "Join Discord" in the language tab) opens a small window with the
invite link of the project server. An addon cannot open a web page by itself: the link is already selected,
press Ctrl+C and paste it into your browser. Esc or Close closes the window.

THE PANEL
---------
Header (drag the panel by it):
  * Dot: green = you are in a group, red = no group (group buttons are dimmed).
  * Text after the title: last order sent (blue), "ready" or "no group".
  * Hover the title: version and credits.
  * Discord button · [-] / [+] collapse to the header / expand · Lock: pin/unpin the panel.
Tabs: ORDERS · UTILITY · GROUP · TANKS · BOT · language
Hover any button for a tooltip with the exact word that is sent.

TAB: ORDERS
  COMBAT    Pull · Pull Back · Attack · Stop
  POSITION  Follow · Stay · Hold · To Me
  REGROUP   Rally · Retreat · Resume · Flee · Release (after a wipe)
  DUNGEON LEAD  Tank Leads · Pause · Go · Lead Off  (your tank bot leads the dungeon)
  IGNORE    Ignore Target · Clear Ignore  (bots leave your selected mob alone, e.g. for taming)
  STANCE    Defensive | Aggressive | Passive

TAB: UTILITY
  LOOT & VENDOR  Repair · Sell Grey · Loot · Loot All
  QUESTS         Quests · Accept · Accept All · Turn In · Share Quest
  BOT INFO       Who · Stats · Gear · Summon

TAB: GROUP
  FORMATION         Circle | Arrow | Line | None
  SPACING           Tight | Close | Spread
  FOLLOW DISTANCE   slider 1-20 yd (the order is sent when you let go)

TAB: TANKS
  Main Tank · Clear Tanks · Assign List · Assign Clear
  ASSIGN: choose a role (Tank | CC | Kill), then click a raid icon: your TARGETED bot gets
  that icon with that role  ->  "assign <name> <icon> <role>"
  CROWD CONTROL  CC On · CC Off · Fear On · Fear Off  (Fear is off on the server by default)

TAB: BOT  (whispered to your TARGET, which must be a member of your group)
  MOVE   Mount · Dismount · Sit · Stand
  FIGHT  Interrupt · CC · AoE On · AoE Off
  PLAY STYLE  Max DPS · Save Mana · Normal
  MISC   Hearth · Ready (ready check) · Gear · Stats
  GATHER Gather On · Gather Off · All On · All Off  (herbs, ore and skinning with the bot's own professions)

NOTES ON HOW ORDERS ARE SENT
----------------------------
* Group orders go out silently as an addon message "FBOTS" (same as ForeverBots): nothing
  appears in chat. Works in combat. If that channel is unavailable the line is put into the
  chat box — press Enter.
* Whisper orders (tab BOT) and the answers of the bots are normal whispers.
* The stance / formation / spacing highlight only changes when the order was really sent.
  The panel can't read the bots' real state: formation and spacing start unselected, and the
  highlight shows what you last pressed.
* "Retreat" sends "fall back" and "Turn In" sends "turn in", as in the cheat sheet. If your
  server wants other words, change the first argument of the O(...) line in ForeverBotsPanel.lua.

CHAT COMMANDS
-------------
  /fbp                show/hide the panel
  /fbp lock | unlock  pin/unpin the panel
  /fbp collapse       collapse to the header / expand
  /fbp reset          move the panel back to the center of the screen
  /fbp scale 0.6-1.5  panel size (default 0.9)
  /fbp echo on|off    order confirmations in your chat (off by default)
  /fbp lang <code>    language: en gb de es mx fr it ko br ru cn tw (no code: shows the current one)
  /fbp help           help
(/foreverbotspanel works too.)

CUSTOMIZING
-----------
Open ForeverBotsPanel.lua in a text editor:
  THEME   colours (background, buttons, text, status dot)
  PAGES   tabs -> sections -> buttons. A button is O("word", "Label", "Tooltip" [, span [, whisper [, chat]]]).
          span = 2 makes it two columns wide (the grid has 4); whisper = true whispers it to
          your target instead of sending it to the group; chat = true sends it as a normal party/raid
          chat line (for words the server does not take as an addon message: "yes fear", "no fear", "go").
  COLS, BTN_W, BTN_H, GAP, PAD   grid size and spacing
If you change a label or tooltip text, change the same English text in ForeverBotsPanel_Locales.lua too
(it is the key), otherwise that text shows in English in the other languages.

NOTES
-----
* The panel is standalone: it works with ForeverBots installed (recommended)
  and without it — the server understands the same orders from party/raid chat.
* Without a group the group buttons warn: "not in a group: add a bot first (/fb)".
* The panel sits UNDER interface windows: opened windows (character, bags,
  quest log etc.) cover it. It stays visible over the game world itself.
* Position, size, lock, collapse state, tab, stance, language and settings are saved between sessions.
* The orders are the same ones the ForeverBots window sends: not a cheat and
  not a third-party protocol — regular PlayerbotV2 group orders.

Credits: Tempritscher
