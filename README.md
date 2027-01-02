<div align="center">

# ForeverBots Panel

**Build your party. Call the pulls. Gear up for the next run.**

![ForeverBots Panel – A party leader directs a tank, healer and mage in battle](assets/forever-bots-panel.png)

<!-- languages:start -->
🌐 **English** · [Deutsch](docs/readme/README.de.md) · [Русский](docs/readme/README.ru.md) · [Français](docs/readme/README.fr.md) · [Español](docs/readme/README.es.md)<br>
[Italiano](docs/readme/README.it.md) · [Português (Brasil)](docs/readme/README.pt-BR.md) · [한국어](docs/readme/README.ko.md) · [简体中文](docs/readme/README.zh-CN.md) · [繁體中文](docs/readme/README.zh-TW.md)
<!-- languages:end -->

**WoW Forever** · **ForeverCore / PlayerbotV2** · **12 localizations**

[**Download Stable 2.12.0**](https://github.com/OxideGer/ForeverBotsPanel/archive/refs/heads/ForeverBotsPanel-stable.zip)  ·  [**📖 Wiki**](https://github.com/OxideGer/ForeverBotsPanel/wiki) · [Install](#installation)  ·  [Explore the panel](#your-first-dungeon)  ·  [2.12.0](#2120)  ·  [Version history](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/CHANGES.md)

</div>

Your tank is ready. Your healer is out of water. One bot still needs the quest, and the upgrade for your warrior is sitting in someone else's bags.

**ForeverBots Panel** is a World of Warcraft addon that puts your whole party within reach. Find the missing quest, send your healer for supplies, hand over the upgrade and let your tank lead the next pull. Once the fight starts, keep your favorite orders on a compact bar and the rest of the screen clear.

## Recommended download

[**Stable 2.12.0**](https://github.com/OxideGer/ForeverBotsPanel/archive/refs/heads/ForeverBotsPanel-stable.zip) · Try Raid Inventory, Guild Orders, Enchanting and more.

> [!IMPORTANT]
> The panel needs a compatible PlayerbotV2 server. Installing the addon alone cannot enable server features.

## Installation

1. Download your build above and extract the ZIP.
2. Open the extracted folder. Copy the **inner** `ForeverBotsPanel` folder into your game's `Interface/AddOns` directory. Replace the previous addon folder if you're updating.
3. Check that the file is at `Interface/AddOns/ForeverBotsPanel/ForeverBotsPanel.toc`.
4. Start the game, enable **ForeverBots Panel** in the AddOns list and type **`/fbp`**.

The launcher keeps an installed panel that's newer than its bundled copy.

## Your first dungeon

### 👥 Build a team you'll want to call back

Open **TEAM → Bot Recruitment** (`/fbp hire`) and pick a class, role and gear setup. Bring in a healer for a duo, fill the remaining party slots or use **Raid Ready** for a larger group. Once you find a lineup you like, use **Save Group** and bring it back next time with **Call Saved**.

Open **TEAM → Bot Window** or type `/fbp bots`. Search **My Bots** to inspect a character's gear, bags, quests, class options and specialization. Under **Alts**, you can bring an available character from your own account along as a bot, subject to server limits. Characters already being played by someone stay under that player's control.

**Try this before you queue:** choose **Equip Upgrades** to put better items from your bots' bags to use. **Regear All** rerolls their equipment, so save that button for when you actually want a fresh set.

### 📜 Get everyone on the same quest

**Group Quests** lines up your quest log with each bot's progress. You'll see who still needs the quest before the party leaves the quest giver.

| 🟢 Complete | 🟡 In progress | 🔴 Missing |
| --- | --- | --- |
| Ready to turn in | Still working on objectives | Quest absent from this bot's log |

Share or accept a quest, use a quest item, or turn in completed quests. **Turn In All** warns you when someone still has work to do. In **UTILITY**, use **Dungeon Finder** to choose a dungeon and role, fill missing roles and queue.

### ⚔️ Take the lead or give it to your tank

Let the tank set the pace with **Dungeon Lead**. Pause before a tricky pack, position the group and resume when you're ready. Prefer to call each pull yourself? Use **Pull Back** to bring enemies toward your party and **Ignore Target** to leave a selected mob alone.

| Tab | What you can do mid-run |
| --- | --- |
| **ORDERS** | Switch between Defensive, Aggressive and Passive. Call everyone **To Me**, hold a position, retreat, rally or release after a wipe. |
| **GROUP** | Choose a formation, spacing and follow distance. Use **Positions** to place selected roles at your feet or at your target. Bots return to their spots after combat. |
| **TANKS** | Assign the Main Tank, raid icons and crowd control duties. Allow individual CC types and set **Boss Tactics** such as **Adds First**, **Boss First**, **No AoE** or **Tank Here** for supported encounters. |
| **BOT** | Target one of your group bots to adjust interrupts, AoE, healer focus, pet behavior, stealth or gathering without changing the rest of the party. |
| **UTILITY** | Manage loot, repair gear, sell junk or send a nearby bot to interact with an altar, brazier, lever or orb. |
| **TEAM** | Call saved bots, fill a vacant role or open the Bot Window to check an individual character. |

### ⭐ Put your best calls under your fingertips

Type **`/fbp mini`** and right-click an order to pin it. Start with **Pull Back**, **Hold**, **To Me** and **Resume**. You can keep up to **12 favorites** and reach the rest through five flyouts covering combat, movement, tactics, quests and team management.

- **Shift-click the minimap button** to swap between the full panel and mini bar. Right-click it for settings.
- **Right-click the mini bar grip** to switch between horizontal and vertical layouts. Scale and lock the panel to fit your UI.
- **Mark your target** with one of eight raid icons. In a raid, only the leader and assistants can place marks.
- **Bind your controls** under *Key Bindings → AddOns → ForeverBots Panel*. Hover over a button for help and, where available, the exact command.

## Between runs

The following tools use **ForeverBots Remote**. Your server needs to support it. You can manage bots from your own account while they're logged in as bots. Offline saved bots are read-only.

### 🎒 Find the upgrade hiding in someone's bags

Sort **Equipment** by item level to spot a character who needs help, or by durability to see who needs a blacksmith. Select a bot to open its bags alongside the roster.

In **Inventory**, search **Bags**, **Worn**, **Bank** and **Keys**. Compare an item with the equipped piece, split a stack, swap slots or equip an upgrade. Use **Give** to trade with your character or another bot in the group. For bank transfers, the bot needs to be near a banker.

### 🔨 Turn scattered materials into finished gear

Open **Guild Orders → Recipes**, select a crafter and filter by **Craftable now**. Pick a recipe and quantity, then click a reagent to find out which bot has it. **Plan** shows shortages and possible suppliers. Use **Give** to hand over the materials, then **Craft** to start the job.

### 🏕️ Make camp and prepare for the next adventure

| Camp tab | What happens |
| --- | --- |
| **Camp Manager** | See who can place each camp feature, how far away they are and which reagents they're missing. Stand where you want it and choose **Place It Here**. |
| **Supplies** | Choose camp features, sets and reserves. Set spending and stack limits, then review the material sources and prices. **Buy + Gather** lets bots collect nearby resources on the way to vendors. |
| **Adventure** | Check repairs, food, drinks, healing potions, mana potions, bandages, bag space, tools and camp supplies across the group. |

**Prepare for Adventure** sends bots with yellow warnings to repair and trade vendors on the current map and brings them back. Green means they're ready. Red tells you where you need to step in.

## 2.12.0

**Available on Stable with matching server modules and settings.** Some features are still being tested in game. Your server owner controls which ones are available. Unsupported controls may be hidden, disabled or show an explanation.

### 💰 Raid Inventory · See the whole haul

Open **Raid Inventory** after a run and see what your own bots in the party or raid are carrying, including your alts playing as bots. Hover over a stack to see who has it and what the server is reserving for that character.

- Pick up to **32 items** and preview the quantities, recipients and costs before confirming a trade, mail delivery or vendor sale.
- **Distribute Gear** gives spare equipment to the worst-equipped eligible bot that can use it. **Share Quest Items** passes surplus quest items to bots still working on the quest. Both actions skip your alts.
- **Guild Bank** deposits selected items through guild bots near a vault. The guild needs a bank tab and the bot needs permission to use it.

For the next pull, switch on **Go Loot**. Once the group is out of combat, bots loot nearby corpses according to the group's loot rules. Run it once or keep it active after each fight.

### 📦 Guild Orders · Follow an item from recipe to mailbox

Open **`/fbp orders`**, choose a bot from your guild or group, then drag an item into the order or search by name. Browse by profession and rank, check the required skill and see what the selected bot already knows how to make.

Order a finished item and follow the **Order Log** as the bot gathers, hunts, buys materials or crafts intermediate parts. With full sourcing enabled, it can even check the auction house as a last resort. Choose delivery **By Mail** or to the **Guild Bank**.

A party bot leaves the group while it works and returns when the order finishes, you cancel it or the bot dies. Send your crafter out before you need them in the dungeon.

### ✨ Enchanting · Put your enchanter to work

Use **`/fbp enchant`** to select a bot and an enchant. Place your gear in the trade window's **Will not be traded** slot. The bot uses its materials and the item stays yours.

**Disenchant My Items** returns the resulting materials to you. **Collect & Disenchant** gathers green or better items nobody can use from across the group. Review the list before confirming. The enchanter keeps the resulting materials.

> [!WARNING]
> Disenchanting permanently destroys the selected items.

### 🎣 Fish Here · Take a break by the water

Stand at a fishing spot and try **`/fbp fish 20`**. Bots with Fishing and a pole cast until the catch target is reached, you move away, call them back or choose **Stop Fishing**.

### 🧥 Transmog · Give your team a signature look

Open **My Bots → Transmog**, pick a slot and search by item name. Ctrl-click a result to preview it on yourself. Your bot keeps the look through gear upgrades without changing its stats. Servers can separately allow this for alts playing as bots while preserving their own outfits.

## Quick reference

| Command | Action |
| --- | --- |
| `/fbp` | Show or hide the panel |
| `/fbp bots` | Open the Bot Window |
| `/fbp mini` · `/fbp full` | Switch layouts |
| `/fbp marks group` | Hide the marker bar while solo |
| `/fbp settings` | Adjust language, scale, visibility and layout |
| `/fbp help` | Show command help |

<details>
<summary><strong>Having trouble with an order?</strong></summary>

- **One bot isn't responding?** For **BOT** actions, target your own bot in the group first. Most group orders affect your bots in the current party or raid.
- **A command appeared in chat?** Most orders travel quietly through the addon channel. If the client places a command in the chat box, press Enter to send it.
- **A page is missing?** Check your server's PlayerbotV2 version and enabled features. A newer panel cannot supply a missing server module.

</details>

## Guides for all 12 localizations

Choose your language in **Settings** or type `/fbp lang` followed by the code below. These links open the Stable guides. Your download includes the guides for your exact build.

| Language | Code | Language | Code |
| --- | --- | --- | --- |
| [English (US)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-EN.txt) | `en` | [English (UK)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-EN-GB.txt) | `gb` |
| [Deutsch](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-DE.txt) | `de` | [Français](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-FR.txt) | `fr` |
| [Español](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ES.txt) | `es` | [Español (México)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ES-MX.txt) | `mx` |
| [Italiano](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-IT.txt) | `it` | [Português (Brasil)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-PT-BR.txt) | `br` |
| [Русский](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-RU.txt) | `ru` | [한국어](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-KO.txt) | `ko` |
| [简体中文](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ZH-CN.txt) | `cn` | [繁體中文](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ZH-TW.txt) | `tw` |

## Version history

Read the [player changelog](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/CHANGELOG.txt) for release highlights or [CHANGES.md](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/CHANGES.md) for implementation details and server requirements.

- `ForeverBotsPanel-stable` → **Stable 2.12.0**

## Copyright and license

Copyright (C) 2026 Tempritscher (OxideGer)

Parts are ported from the ForeverBots add-on by Karrz (GPL-2.0) and stay under their own copyright; the source files name them.

Licensed under the [GNU General Public License, version 2](LICENSE). You may use, change and share this add-on. If you share it, changed or not:

- keep the copyright notices and the license,
- say clearly what you changed,
- make the complete source code available under the same license.

Passing this code off as your own or putting it into a closed-source project is not allowed.
