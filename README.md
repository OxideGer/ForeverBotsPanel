# ForeverBots Panel

![ForeverBots Panel – A party leader directs a tank, healer and mage in battle](assets/forever-bots-panel.png)

World of Warcraft add-on: the control panel for the player bots of ForeverCore (server module PlayerbotV2).

## Which version do I need?

| Your server | Take |
|---|---|
| The ForeverCore package of the launcher (0.1.42 to 0.1.45.2) | the branch [ForeverBotsPanel-stable](https://github.com/OxideGer/ForeverBotsPanel/tree/ForeverBotsPanel-stable) (2.11.2): the 2.11.0 of the package with a fix |
| A test server with the newer server parts | the main line `ForeverBotsPanel-dev` |

**The main line is a beta.** Many of its new features need server parts that are in no ForeverCore release yet, and the server owner has to switch
them on. Without them, those pages are hidden, greyed out or say so. Some features are still being tested in game.

**Install:** copy the folder `ForeverBotsPanel` into `Interface/AddOns`. Guides in several languages are inside it, and so is `CHANGELOG.txt`.

**Playing with the launcher?** Replacing the folder in the game is enough: the launcher keeps a panel that is newer than its own.

**What changed in each version:** [CHANGES.md](CHANGES.md), with reasons, files and what the server needs.

## Branches

| Branch | Holds |
|---|---|
| `ForeverBotsPanel-dev` | the main line, always the newest version (**beta**) |
| `ForeverBotsPanel-stable` | the stable version: the one in the ForeverCore package of the launcher, plus fixes |
| `ForeverBotsPanel-beta/<version>` | exactly that version, for example `ForeverBotsPanel-beta/2.12.0-beta7` |

The panel is edited in the server module; every new version is copied here. Versions 2.12.0-beta2 and 2.12.0-beta3, and most versions before
2.11.0, were not kept.

## Copyright and license

Copyright (C) 2026 Tempritscher (OxideGer)

Parts are ported from the ForeverBots add-on by Karrz (GPL-2.0) and stay under their own copyright; the source files name them.

Licensed under the [GNU General Public License, version 2](LICENSE). You may use, change and share this add-on. If you share it, changed or not:

- keep the copyright notices and the license,
- say clearly what you changed,
- make the complete source code available under the same license.

Passing this code off as your own or putting it into a closed-source project is not allowed.
