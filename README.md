# ForeverBots Panel

World of Warcraft add-on: the control panel for the player bots of ForeverCore (server module PlayerbotV2).

## Which version do I need?

| Your server | Take |
|---|---|
| ForeverCore 0.1.42 to 0.1.45 | [2.11.0](https://github.com/OxideGer/ForeverBotsPanel/tree/ForeverBotsPanel-beta/2.11.0), the version that comes with the server |
| A test server with the newer server parts | the main line `ForeverBotsPanel-dev` |

**The main line is a beta.** Many of its new features need server parts that are in no ForeverCore release yet, and the server owner has to switch
them on. Without them, those pages are hidden, greyed out or say so. Some features are still being tested in game.

**Install:** copy the folder `ForeverBotsPanel` into `Interface/AddOns`. Guides in several languages are inside it, and so is `CHANGELOG.txt`.

**What changed in each version:** [CHANGES.md](CHANGES.md), with reasons, files and what the server needs.

## Branches

| Branch | Holds |
|---|---|
| `ForeverBotsPanel-dev` | the main line, always the newest version (**beta**) |
| `ForeverBotsPanel-beta/<version>` | exactly that version, for example `ForeverBotsPanel-beta/2.12.0-beta7` |

The panel is edited in the server module; every new version is copied here. Versions 2.12.0-beta2 and 2.12.0-beta3, and most versions before
2.11.0, were not kept.

## License

[GPL-2.0](LICENSE). Parts are ported from the ForeverBots add-on by Karrz (GPL-2.0); the source files name them.
