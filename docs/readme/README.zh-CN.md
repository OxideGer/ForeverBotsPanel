<div align="center">

# ForeverBots Panel

**组建队伍，指挥拉怪，为下一趟副本换上更好的装备。**

![ForeverBots Panel – 队长在战斗中指挥坦克、治疗和法师](../../assets/forever-bots-panel.png)

<!-- languages:start -->
🌐 [English](../../README.md) · [Deutsch](README.de.md) · [Русский](README.ru.md) · [Français](README.fr.md) · [Español](README.es.md)<br>
[Italiano](README.it.md) · [Português (Brasil)](README.pt-BR.md) · [한국어](README.ko.md) · **简体中文** · [繁體中文](README.zh-TW.md)
<!-- languages:end -->

**WoW Forever** · **ForeverCore / PlayerbotV2** · **12 种语言版本**

[**下载 Stable 2.12.0**](https://github.com/OxideGer/ForeverBotsPanel/archive/refs/heads/ForeverBotsPanel-stable.zip) · [**📖 Wiki**](https://github.com/OxideGer/ForeverBotsPanel/wiki/ZH-CN-Home) · [安装](#doc-installation) · [探索面板](#doc-your-first-dungeon) · [2.12.0](#doc-2120) · [版本历史](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/CHANGES.md)

</div>

坦克已经就绪，治疗却没水喝了。还有一个机器人没接任务，战士需要的新装备又躺在别人的背包里。

**ForeverBots Panel** 是一款让你轻松管理整支队伍的魔兽世界插件。找出漏接的任务，派治疗去补给，转交升级装备，再让坦克带队拉下一波。战斗开始后，把常用指令留在迷你栏，屏幕其余空间都留给战场。

<a name="doc-recommended-download"></a>
## 推荐下载

[**Stable 2.12.0**](https://github.com/OxideGer/ForeverBotsPanel/archive/refs/heads/ForeverBotsPanel-stable.zip) · 体验团队库存、公会订单、附魔等功能。

> [!IMPORTANT]
> 面板需要兼容的 PlayerbotV2 服务器。仅安装插件无法启用服务端功能。

<a name="doc-installation"></a>
## 安装

1. 从上方下载适合的版本并解压 ZIP。
2. 打开解压后的文件夹。把**内层** `ForeverBotsPanel` 文件夹复制到游戏的 `Interface/AddOns` 目录。更新时替换旧插件文件夹。
3. 确认文件位于 `Interface/AddOns/ForeverBotsPanel/ForeverBotsPanel.toc`。
4. 启动游戏，在插件列表中启用 **ForeverBots Panel**，输入 **`/fbp`**。

如果已安装的面板比启动器自带版本新，启动器会保留它。

<a name="doc-your-first-dungeon"></a>
## 你的第一个地下城

### 👥 组建一支下次还想召回的队伍

打开**队伍 → 机器人招募**（`/fbp hire`），选择职业、职责和装备方案。可以招一名治疗组双人队，补齐小队空位，或为更多成员使用**团队准备**。找到满意阵容后，点击**保存队伍**，下次用**召回已保存**重新集结。

打开**队伍 → 机器人窗口**或输入 `/fbp bots`。在**我的机器人**中搜索，查看角色装备、背包、任务、职业选项和专精。在服务器限制允许时，可通过**小号**让自己账号上的空闲角色作为机器人同行。已有人操作的角色仍由原玩家控制。

**排队前试试：** 选择**装备升级物品**，让机器人穿上背包里更好的装备。**全部重配装备**会重新随机分配装备，等你真想换一套时再用。

### 📜 让全队跟上任务进度

**队伍任务**将你的任务日志与每个机器人的进度并排列出。离开任务发布者之前，就能看清谁还没接任务。

| 🟢 已完成 | 🟡 进行中 | 🔴 缺少 |
| --- | --- | --- |
| 可以交任务 | 仍需完成目标 | 该机器人日志中没有此任务 |

共享或接受任务，使用任务物品，或交付已完成任务。还有成员没做完时，**全部交付**会提醒你。在**实用**中通过**地下城查找器**选择地下城和职责、补齐缺少的职责并排队。

### ⚔️ 亲自指挥，或让坦克带路

用**地下城带路**让坦克掌握节奏。遇到棘手的怪群先暂停，布置好队伍再继续。想亲自指挥每一次拉怪？用**拉回**把敌人引向队伍，再通过**忽略目标**避开选定的怪物。

| 标签页 | 副本途中可用的操作 |
| --- | --- |
| **指令** | 切换防御、主动和被动姿态。用**到我身边**召回全队、坚守阵地、撤退、集合，或在团灭后释放灵魂。 |
| **小队** | 选择阵型、间距和跟随距离。通过**站位**把指定职责的成员安排在脚下或目标处。战后机器人会回到各自位置。 |
| **坦克** | 指定主坦克、团队图标和控制职责。按类型允许控制，在支持的战斗中设置**首领战术**，例如**小怪优先**、**首领优先**、**禁用范围攻击**或**在此坦住**。 |
| **机器人** | 选中队内一个机器人，单独调整打断、范围攻击、治疗重点、宠物行为、潜行或采集。 |
| **实用** | 管理拾取、修理装备、出售垃圾，或让附近的机器人操作祭坛、火盆、拉杆或宝珠。 |
| **队伍** | 召回保存的机器人、补齐职责空缺，或打开机器人窗口检查单个角色。 |

### ⭐ 让常用指令触手可及

输入 **`/fbp mini`**，右键点击指令进行固定。先试试**拉回**、**坚守**、**到我身边**和**恢复**。最多可保留 **12 个收藏**，其余操作可从战斗、移动、战术、任务和队伍管理五个弹出菜单访问。

- **按住 Shift 点击小地图按钮**切换完整面板与迷你栏。右键点击打开设置。
- **右键点击迷你栏把手**切换横向和纵向布局。按界面需求缩放和锁定面板。
- 用八个团队图标之一**标记目标**。团队中只有团长和助理能放置标记。
- 在*按键设置 → 插件 → ForeverBots Panel* 中**绑定操作**。悬停在按钮上查看帮助，支持时还会显示准确命令。

<a name="doc-between-runs"></a>
## 两趟副本之间

以下工具使用 **ForeverBots Remote**，需要服务器支持。你可以管理自己账号上正以机器人身份在线的角色。已保存的离线机器人只能查看。

### 🎒 找出藏在背包里的升级装备

将**装备**按物品等级排序，找到需要提升的角色，或按耐久度查看谁需要找铁匠。选择一个机器人，在名单旁边打开它的背包。

在**库存**里搜索**背包**、**已穿戴**、**银行**和**钥匙**。与穿戴物品比较、拆分物品、交换位置或装备升级物品。用**交给**与自己的角色或队内其他机器人交易。银行存取需要机器人在银行职员附近。

### 🔨 把分散的材料做成成品

打开**公会订单 → 配方**，选择工匠并按**当前可制作**筛选。选择配方和数量，点击原料查看谁持有它。**规划**列出缺料和潜在供应者。用**交给**转交材料，再按**制作**开始。

### 🏕️ 扎营并为下一次冒险做准备

| 营地标签页 | 功能 |
| --- | --- |
| **营地管理** | 查看谁能放置各项营地设施、距离多远、缺少哪些材料。站到预定位置并选择**放在这里**。 |
| **补给** | 选择营地设施、套数和储备。设置支出与组数上限，查看材料来源和价格。**购买 + 采集**让机器人沿途采集商人附近的资源。 |
| **冒险** | 检查全队的修理、食物、饮料、治疗药水、法力药水、绷带、背包空间、工具和营地物资。 |

**准备冒险**派出带黄色警告的机器人，前往当前地图的修理商和商人处再返回。绿色表示就绪，红色表示需要你处理。

<a name="doc-2120"></a>
## 2.12.0

**Stable 需要匹配的服务器模块和设置。** 部分功能仍在游戏内测试。服主决定开放哪些功能。不受支持的控件可能隐藏、禁用或显示说明。

### 💰 团队库存 · 一览全部战利品

打完副本后打开**团队库存**，查看小队或团队中自己的机器人携带的物品，包括作为机器人出场的小号。悬停在物品上即可查看持有者和服务器为该角色预留的数量。

- 最多选择 **32 种物品**，确认交易、邮寄或出售给商人之前先预览数量、收件人和费用。
- **分配装备**将闲置装备交给能使用它且装备最差的合格机器人。**共享任务物品**把多余的任务物品交给仍在做任务的机器人。两种操作都会跳过你的小号。
- **公会银行**通过金库附近的公会机器人存入选中物品。公会需要银行分页，机器人也需要使用权限。

下一波开怪前开启**去拾取**。全队脱战后，机器人按队伍的拾取规则搜刮附近尸体。可只执行一次或每场战斗后自动执行。

### 📦 公会订单 · 从配方一路追踪到邮箱

打开 **`/fbp orders`**，选择公会或队伍中的机器人，再把物品拖入订单或按名称搜索。按专业和等级浏览，检查技能要求并查看所选机器人已经会做什么。

下单订购成品，通过**订单日志**跟踪机器人采集、狩猎、购买原料或制作中间零件的过程。启用完整采购功能后，还可以最后尝试拍卖行。交付方式可选**邮寄**或**公会银行**。

小队机器人工作期间会离队，订单完成、你取消订单或它死亡时归队。请在地下城需要这名工匠之前提前派它出门。

### ✨ 附魔 · 让附魔师大显身手

用 **`/fbp enchant`** 选择机器人和附魔。把装备放在交易窗口的**不会被交易**栏位。机器人消耗自己的材料，装备仍归你所有。

**分解我的物品**会将产出的材料交还给你。**收集并分解**从全队收集无人可用的绿色及以上品质物品。确认前请核对清单。产出的材料由附魔师保留。

> [!WARNING]
> 分解会永久销毁选中的物品。

### 🎣 在这里钓鱼 · 到水边歇一歇

站在钓鱼点试试 **`/fbp fish 20`**。学过钓鱼并携带鱼竿的机器人会持续抛竿，直到达到目标、你离开、召回它们或选择**停止钓鱼**。

### 🧥 幻化 · 打造队伍的专属造型

打开**我的机器人 → 幻化**，选择部位并按物品名称搜索。按住 Ctrl 点击结果可在自己身上预览。机器人更换装备后仍保留造型，属性不受幻化影响。服务器可以单独允许作为机器人的小号使用此功能，同时保留原角色自己的装扮。

<a name="doc-quick-reference"></a>
## 快速参考

| 命令 | 操作 |
| --- | --- |
| `/fbp` | 显示或隐藏面板 |
| `/fbp bots` | 打开机器人窗口 |
| `/fbp mini` · `/fbp full` | 切换布局 |
| `/fbp marks group` | 单人时隐藏标记栏 |
| `/fbp settings` | 调整语言、缩放、可见性和布局 |
| `/fbp help` | 显示命令帮助 |

<details>
<summary><strong>指令遇到问题？</strong></summary>

- **有一个机器人不响应？** 使用**机器人**页操作前，先选中队内属于你的机器人。大多数队伍指令作用于当前小队或团队中自己的机器人。
- **命令出现在聊天框？** 多数指令经插件频道静默发送。若客户端把命令放进聊天框，请按回车发送。
- **缺少页面？** 检查服务器的 PlayerbotV2 版本和已启用功能。新版面板无法补齐缺失的服务端模块。

</details>

<a name="doc-guides-for-all-12-localizations"></a>
## 全部 12 种语言版本的指南

在**设置**中选择语言，或输入 `/fbp lang` 并加上下方代码。链接打开 Stable 指南。下载包中附有与你的具体版本匹配的指南。

| 语言 | 代码 | 语言 | 代码 |
| --- | --- | --- | --- |
| [English (US)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-EN.txt) | `en` | [English (UK)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-EN-GB.txt) | `gb` |
| [Deutsch](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-DE.txt) | `de` | [Français](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-FR.txt) | `fr` |
| [Español](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ES.txt) | `es` | [Español (México)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ES-MX.txt) | `mx` |
| [Italiano](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-IT.txt) | `it` | [Português (Brasil)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-PT-BR.txt) | `br` |
| [Русский](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-RU.txt) | `ru` | [한국어](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-KO.txt) | `ko` |
| [简体中文](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ZH-CN.txt) | `cn` | [繁體中文](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ZH-TW.txt) | `tw` |

<a name="doc-version-history"></a>
## 版本历史

阅读[玩家更新日志](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/CHANGELOG.txt)了解版本亮点，或查看 [CHANGES.md](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/CHANGES.md) 了解实现细节和服务器要求。

- `ForeverBotsPanel-stable` → **Stable 2.12.0**

<a name="doc-copyright-and-license"></a>
## 版权与许可

Copyright (C) 2026 Tempritscher (OxideGer)

部分代码移植自 Karrz 的 ForeverBots 插件（GPL-2.0），保留原有版权，具体标注见源文件。

采用[GNU 通用公共许可证第 2 版](../../LICENSE)。你可以使用、修改和分享本插件。无论是否修改，分享时都须遵守以下要求。

- 保留版权声明和许可证。
- 清楚说明做了哪些修改。
- 按相同许可证提供完整源代码。

不得将此代码冒充为自己的作品，也不得将其并入闭源项目。

<!-- translated-from: 4e8da52604dfd0a5b441b953e3399fb3f05213672ad397d0393f8a4e1b77d4ea -->
