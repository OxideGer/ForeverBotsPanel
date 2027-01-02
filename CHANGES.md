# ForeverBots Panel: what changed in each version

Newest first. Every version has its own branch `ForeverBotsPanel-beta/<version>`, 2.12.0-beta2 and -beta3 excepted. The text for players is in
[CHANGELOG.txt](ForeverBotsPanel/CHANGELOG.txt); this page adds the reasons, the files and what the server needs.

A page whose server feature is missing or switched off says so, stays hidden or is greyed out. Switches are in `playerbot.conf`.

## 2.12.0 Stable
Promotes beta17 unchanged. See the entries below for each feature and its server requirements.

## 2.12.0-beta17
**Fish Here shows the real answer**
- `GROUP_FISH_RESP` was missing in the list of answers the panel accepts, so every request ended in "No answer from the server".
- **Files:** `ForeverBotsPanel_Remote.lua`
- **Server:** nothing new

## 2.12.0-beta16
**Delete items no vendor buys**
- Raid Inventory and My Bots' Inventory page destroy picked items for good, after the same preview as a sale. Rare and better items need the
  game's own word typed in.
- Kept: what an open quest needs, the hearthstone, filled bags, worn gear and, in Raid Inventory, what a bot of the group would wear.
- New filter "Cannot be sold".
- **Files:** `ForeverBotsPanel_Inventory.lua`, `_AllBots.lua`, `_Locales.lua`
- **Server:** `Playerbot.Remote.Delete.Enable` (default 0). Every deletion is logged.

## 2.12.0-beta15
**Requests no longer time out before they are sent**
- The answer timer (6 seconds) started when a request was queued. While the game throttles add-on messages, a window reported "timeout" before
  anything was sent, and the request still went out later. The timer now starts when the last part is sent.
- A request that waits about 30 seconds is dropped unsent, so a second click cannot run an action twice.
- Reported by moriaty1228-crypto: https://github.com/Karrz1/Karrz-playerbots-wow-forever/issues/82
- All source files carry the copyright notice.
- **Files:** `ForeverBotsPanel_Net.lua`
- **Server:** nothing new

## 2.11.2
**The same fix for the version in the ForeverCore package**
- Based on 2.11.0, without the changes of 2.11.1.
- **Files:** `ForeverBotsPanel_Net.lua`
- **Server:** nothing new

## 2.12.0-beta14
**Collect & Disenchant**
- Page "Enchanting": new button "Collect & Disenchant". The bots of the group, your own characters among them, bring the picked bot the green
  and better items nobody can use. You confirm the list first. Items taken apart are gone for good, the bot keeps the materials.
- Raid Inventory: a refused order says why in plain words, for example that the guild has no bank tab yet.
- Items the game refuses to take apart are reported and stay whole.
- **Files:** `ForeverBotsPanel_Enchant.lua`, `_AllBots.lua`, `_Remote.lua`, `_Locales.lua`
- **Server:** `Playerbot.Enchanter.Service = 1` and `Playerbot.Enchanter.Collect = 1`

## 2.12.0-beta13
**Two pages fewer**
- "Professions" is a tab of "Guild Orders" now ("Recipes"). Both showed what bots can make; one click puts a recipe into the order.
- "Saved" is a filter of "My Bots". It showed the same window with a shorter list.
- Enchanting shows materials a vendor nearby sells in orange. The bot buys them first.
- Fixed: a click on a missing recipe material gave a Lua error.
- **Files:** `ForeverBotsPanel_Manager.lua`, `_Orders.lua`, `_Professions.lua`, `_Enchant.lua`, `_Locales.lua`
- **Server:** `Playerbot.Enchanter.BuyReagents` for buying. Older servers work, without the orange materials.

## 2.12.0-beta12
**Fishing, enchanting, guild bank**
- Page "Enchanting", "Fish Here" and "Stop Fishing" in the UTILITY tab, "By Mail" or "Guild Bank" for orders and the Raid Inventory.
- **Server:** `Playerbot.Enchanter.Service` for Enchanting, `Playerbot.Remote.FishHere.Enable` for Fish Here, `Playerbot.GuildOrders.GuildBank`
  for the guild bank.

## 2.12.0-beta11
**Guild Orders: the item list by rank**
- Tabs Apprentice, Journeyman, Expert, Artisan and All, opened at Apprentice. Before, one long list without ranks.
- Finished items on the left, materials on the right, each with its number of hits. Two requests per page, one for each column.
- Every line shows rank and skill of the recipe and the level needed to use the item.
- Herbalism and Skinning make nothing: their materials fill both columns. Skinning has no rank tabs.
- **Files:** `ForeverBotsPanel_Orders.lua`, `ForeverBotsPanel_Locales.lua`
- **Server:** item lists version 2 (last field of `ORDER_CAPS_RESP`). With another version "Choose Item" is greyed out.

## 2.12.0-beta10
**Guild Orders: choose the item from a list**
- New tab "Choose Item": the professions as icons, what they make and what they need. A click puts the item into the order, so nobody depends
  on shift-click.
- With a bot picked, the list marks what this bot can already make.
- The magnifying glass searches all items by a part of the name, from two letters on. It asks half a second after the last key.
- **Files:** `ForeverBotsPanel_Orders.lua`, `ForeverBotsPanel_Professions.lua` (names and icons), all guides
- **Server:** `ORDER_ITEMS_REQ`, item lists version 1

## 2.12.0-beta9
**Go Loot in one place**
- The Raid Inventory had the same two buttons as the Utility tab. They are gone there, and the list of bots uses the room.
- Fixed: after a `/reload` the on/off button could switch on what was on already. It now asks the server first.
- **Files:** `ForeverBotsPanel_AllBots.lua`
- **Confirmed in game:** Go Loot once and on/off

## 2.12.0-beta8
**Guild Orders: the way to the mailbox**
- The list and the log show "on the way to the mailbox", and when no mailbox can be reached.
- **Server:** the version that mails at a mailbox. Nothing changes on an older one.

## 2.12.0-beta7
**Transmog for your own characters played as bots**
- A clear message when the server has it switched off, instead of an error.
- **Server:** `Playerbot.Remote.Wardrobe.AltBots.Enable = 1`

## 2.12.0-beta6
**Guild Orders: parts first**
- The log shows every step: which part the bot gets, buys or crafts, and where.
- **Server:** `Playerbot.GuildOrders.CraftParts = 1`, and `AuctionMaxGold` above 0 for the auction house

## 2.12.0-beta5
**Raid Inventory, and corrections after the first game test**
- "All Bots" is now "Raid Inventory" and looks like the inventory of My Bots, for all bots or a single one.
- Trade or mail to another player or bot, not only to yourself.
- Fixed: shift-click on an item, in Guild Orders and for links in chat. Items can be dragged into the field, or typed by name.
- "Send Order" says what is missing; the log shows why a bot refused.
- Translations reviewed in all languages, not by native speakers.
- **Server:** the version with `GET_ITEMS` receivers. An older one keeps the old choices.
- **Confirmed in game:** trade and mail

## 2.12.0-beta4
**Go Loot, Transmog and Guild Orders**
- Go Loot in All Bots, the Utility tab, the mini bar and as `/fbp goloot [on | off]`.
- Transmog: a new tab in My Bots and a button in the ForeverBots Creator, with an item search.
- Guild Orders: a new page in the side bar with running orders, a log and "Take In" for bots of other guilds. Also `/fbp orders`.
- **New files:** `ForeverBotsPanel_Wardrobe.lua`, `ForeverBotsPanel_Orders.lua`
- **Server:** `Playerbot.Remote.GoLoot.Enable`, `Playerbot.Remote.Wardrobe.Enable`, `Playerbot.GuildOrders.Enable = 1`

## 2.12.0-beta3 (not kept as a branch)
**All Bots: Give to Me and Mail to Me**
- Pick items from the bags of all group bots and get them by trade or mail, with a preview.
- Search box; the tooltip shows which bot carries how many.
- **Server:** `Playerbot.Remote.GetItems.Enable = 1`

## 2.12.0-beta and older
See [CHANGELOG.txt](ForeverBotsPanel/CHANGELOG.txt). 2.12.0-beta brought ForeverBots Remote: inventory, equipment, professions and camp.

## How each version is tested
Lua syntax check and load tests outside the game: beta4 to beta7 in eleven client languages, since beta8 in twelve. "Confirmed in game" is named
above; everything else still waits for the game test.
