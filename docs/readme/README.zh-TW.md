<div align="center">

# ForeverBots Panel

**組建隊伍，指揮拉怪，為下一趟副本換上更好的裝備。**

![ForeverBots Panel – 隊長在戰鬥中指揮坦克、治療和法師](../../assets/forever-bots-panel.png)

<!-- languages:start -->
🌐 [English](../../README.md) · [Deutsch](README.de.md) · [Русский](README.ru.md) · [Français](README.fr.md) · [Español](README.es.md)<br>
[Italiano](README.it.md) · [Português (Brasil)](README.pt-BR.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · **繁體中文**
<!-- languages:end -->

**WoW Forever** · **ForeverCore / PlayerbotV2** · **12 種語言版本**

[**下載 Stable 2.12.0**](https://github.com/OxideGer/ForeverBotsPanel/archive/refs/heads/ForeverBotsPanel-stable.zip) · [**📖 Wiki**](https://github.com/OxideGer/ForeverBotsPanel/wiki/ZH-TW-Home) · [安裝](#doc-installation) · [探索面板](#doc-your-first-dungeon) · [2.12.0](#doc-2120) · [版本歷史](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/CHANGES.md)

</div>

坦克已經就緒，治療卻沒水喝了。還有一個機器人沒接任務，戰士需要的新裝備又躺在別人的背包裡。

**ForeverBots Panel** 是一款讓你輕鬆管理整支隊伍的魔獸世界插件。找出漏接的任務，派治療去補給，轉交升級裝備，再讓坦克帶隊拉下一波。戰鬥開始後，把常用指令留在迷你欄，螢幕其餘空間都留給戰場。

<a name="doc-recommended-download"></a>
## 建議下載

[**Stable 2.12.0**](https://github.com/OxideGer/ForeverBotsPanel/archive/refs/heads/ForeverBotsPanel-stable.zip) · 體驗團隊庫存、公會訂單、附魔等功能。

> [!IMPORTANT]
> 面板需要相容的 PlayerbotV2 伺服器。僅安裝插件無法啟用服務端功能。

<a name="doc-installation"></a>
## 安裝

1. 從上方下載適合的版本並解壓 ZIP。
2. 開啟解壓後的資料夾。把**內層** `ForeverBotsPanel` 資料夾複製到遊戲的 `Interface/AddOns` 目錄。更新時替換舊插件資料夾。
3. 確認檔案位於 `Interface/AddOns/ForeverBotsPanel/ForeverBotsPanel.toc`。
4. 啟動遊戲，在插件列表中啟用 **ForeverBots Panel**，輸入 **`/fbp`**。

如果已安裝的面板比啟動器自帶版本新，啟動器會保留它。

<a name="doc-your-first-dungeon"></a>
## 你的第一個地城

### 👥 組建一支下次還想召回的隊伍

開啟**隊伍 → 機器人招募**（`/fbp hire`），選擇職業、職責和裝備方案。可以招一名治療組雙人隊，補齊小隊空位，或為更多成員使用**團隊準備**。找到滿意陣容後，點選**儲存隊伍**，下次用**召回已儲存**重新集結。

開啟**隊伍 → 機器人視窗**或輸入 `/fbp bots`。在**我的機器人**中搜尋，檢視角色裝備、背包、任務、職業選項和專精。在伺服器限制允許時，可透過**分身**讓自己賬號上的空閒角色作為機器人同行。已有人操作的角色仍由原玩家控制。

**排隊前試試：** 選擇**裝備升級物品**，讓機器人穿上背包裡更好的裝備。**全部重配裝備**會重新隨機分配裝備，等你真想換一套時再用。

### 📜 讓全隊跟上任務進度

**隊伍任務**將你的任務日誌與每個機器人的進度並排列出。離開任務釋出者之前，就能看清誰還沒接任務。

| 🟢 已完成 | 🟡 進行中 | 🔴 缺少 |
| --- | --- | --- |
| 可以交任務 | 仍需完成目標 | 該機器人日誌中沒有此任務 |

共享或接受任務，使用任務物品，或交付已完成任務。還有成員沒做完時，**全部交付**會提醒你。在**實用**中透過**地城查詢器**選擇地城和職責、補齊缺少的職責並排隊。

### ⚔️ 親自指揮，或讓坦克帶路

用**地城帶路**讓坦克掌握節奏。遇到棘手的怪群先暫停，佈置好隊伍再繼續。想親自指揮每一次拉怪？用**拉回**把敵人引向隊伍，再透過**忽略目標**避開選定的怪物。

| 標籤頁 | 副本途中可用的操作 |
| --- | --- |
| **指令** | 切換防禦、主動和被動姿態。用**到我身邊**召回全隊、堅守陣地、撤退、集合，或在團滅後釋放靈魂。 |
| **小隊** | 選擇陣型、間距和跟隨距離。透過**站位**把指定職責的成員安排在腳下或目標處。戰後機器人會回到各自位置。 |
| **坦克** | 指定主坦克、團隊圖示和控制職責。按型別允許控制，在支援的戰鬥中設定**首領戰術**，例如**小怪優先**、**首領優先**、**禁用範圍攻擊**或**在此坦住**。 |
| **機器人** | 選中隊內一個機器人，單獨調整打斷、範圍攻擊、治療重點、寵物行為、潛行或採集。 |
| **實用** | 管理拾取、修理裝備、出售垃圾，或讓附近的機器人操作祭壇、火盆、拉桿或寶珠。 |
| **隊伍** | 召回儲存的機器人、補齊職責空缺，或開啟機器人視窗檢查單個角色。 |

### ⭐ 讓常用指令觸手可及

輸入 **`/fbp mini`**，右鍵點選指令進行固定。先試試**拉回**、**堅守**、**到我身邊**和**恢復**。最多可保留 **12 個收藏**，其餘操作可從戰鬥、移動、戰術、任務和隊伍管理五個彈出選單訪問。

- **按住 Shift 點選小地圖按鈕**切換完整面板與迷你欄。右鍵點選開啟設定。
- **右鍵點選迷你欄把手**切換橫向和縱向佈局。按介面需求縮放和鎖定面板。
- 用八個團隊圖示之一**標記目標**。團隊中只有團長和助理能放置標記。
- 在*按鍵設定 → 插件 → ForeverBots Panel* 中**繫結操作**。懸停在按鈕上檢視幫助，支援時還會顯示準確命令。

<a name="doc-between-runs"></a>
## 兩趟副本之間

以下工具使用 **ForeverBots Remote**，需要伺服器支援。你可以管理自己賬號上正以機器人身份線上的角色。已儲存的離線機器人只能檢視。

### 🎒 找出藏在背包裡的升級裝備

將**裝備**按物品等級排序，找到需要提升的角色，或按耐久度檢視誰需要找鐵匠。選擇一個機器人，在名單旁邊開啟它的背包。

在**庫存**裡搜尋**背包**、**已穿戴**、**銀行**和**鑰匙**。與穿戴物品比較、拆分物品、交換位置或裝備升級物品。用**交給**與自己的角色或隊內其他機器人交易。銀行存取需要機器人在銀行職員附近。

### 🔨 把分散的材料做成成品

開啟**公會訂單 → 配方**，選擇工匠並按**當前可製作**篩選。選擇配方和數量，點選原料檢視誰持有它。**規劃**列出缺料和潛在供應者。用**交給**轉交材料，再按**製作**開始。

### 🏕️ 紮營併為下一次冒險做準備

| 營地標籤頁 | 功能 |
| --- | --- |
| **營地管理** | 檢視誰能放置各項營地設施、距離多遠、缺少哪些材料。站到預定位置並選擇**放在這裡**。 |
| **補給** | 選擇營地設施、套數和儲備。設定支出與組數上限，檢視材料來源和價格。**購買 + 採集**讓機器人沿途採集商人附近的資源。 |
| **冒險** | 檢查全隊的修理、食物、飲料、治療藥水、法力藥水、繃帶、背包空間、工具和營地物資。 |

**準備冒險**派出帶黃色警告的機器人，前往當前地圖的修理商和商人處再返回。綠色表示就緒，紅色表示需要你處理。

<a name="doc-2120"></a>
## 2.12.0

**Stable 需要匹配的伺服器模組和設定。** 部分功能仍在遊戲內測試。服主決定開放哪些功能。不受支援的控制元件可能隱藏、禁用或顯示說明。

### 💰 團隊庫存 · 一覽全部戰利品

打完副本後開啟**團隊庫存**，檢視小隊或團隊中自己的機器人攜帶的物品，包括作為機器人出場的小號。懸停在物品上即可檢視持有者和伺服器為該角色預留的數量。

- 最多選擇 **32 種物品**，確認交易、郵寄或出售給商人之前先預覽數量、收件人和費用。
- **分配裝備**將閒置裝備交給能使用它且裝備最差的合格機器人。**共享任務物品**把多餘的任務物品交給仍在做任務的機器人。兩種操作都會跳過你的小號。
- **公會銀行**透過金庫附近的公會機器人存入選中物品。公會需要銀行分頁，機器人也需要使用權限。

下一波開怪前開啟**去拾取**。全隊脫戰後，機器人按隊伍的拾取規則搜刮附近屍體。可只執行一次或每場戰鬥後自動執行。

### 📦 公會訂單 · 從配方一路追蹤到郵箱

開啟 **`/fbp orders`**，選擇公會或隊伍中的機器人，再把物品拖入訂單或按名稱搜尋。按專業和等級瀏覽，檢查技能要求並檢視所選機器人已經會做什麼。

下單訂購成品，透過**訂單日誌**跟蹤機器人採集、狩獵、購買原料或製作中間零件的過程。啟用完整採購功能後，還可以最後嘗試拍賣行。交付方式可選**郵寄**或**公會銀行**。

小隊機器人工作期間會離隊，訂單完成、你取消訂單或它死亡時歸隊。請在地城需要這名工匠之前提前派它出門。

### ✨ 附魔 · 讓附魔師大顯身手

用 **`/fbp enchant`** 選擇機器人和附魔。把裝備放在交易視窗的**不會被交易**欄位。機器人消耗自己的材料，裝備仍歸你所有。

**分解我的物品**會將產出的材料交還給你。**收集並分解**從全隊收集無人可用的綠色及以上品質物品。確認前請核對清單。產出的材料由附魔師保留。

> [!WARNING]
> 分解會永久銷燬選中的物品。

### 🎣 在這裡釣魚 · 到水邊歇一歇

站在釣魚點試試 **`/fbp fish 20`**。學過釣魚並攜帶魚竿的機器人會持續拋竿，直到達到目標、你離開、召回它們或選擇**停止釣魚**。

### 🧥 塑形 · 打造隊伍的專屬造型

開啟**我的機器人 → 塑形**，選擇部位並按物品名稱搜尋。按住 Ctrl 點選結果可在自己身上預覽。機器人更換裝備後仍保留造型，屬性不受塑形影響。伺服器可以單獨允許作為機器人的小號使用此功能，同時保留原角色自己的裝扮。

<a name="doc-quick-reference"></a>
## 快速參考

| 命令 | 操作 |
| --- | --- |
| `/fbp` | 顯示或隱藏面板 |
| `/fbp bots` | 開啟機器人視窗 |
| `/fbp mini` · `/fbp full` | 切換佈局 |
| `/fbp marks group` | 單人時隱藏標記欄 |
| `/fbp settings` | 調整語言、縮放、可見性和佈局 |
| `/fbp help` | 顯示命令幫助 |

<details>
<summary><strong>指令遇到問題？</strong></summary>

- **有一個機器人不響應？** 使用**機器人**頁操作前，先選中隊內屬於你的機器人。大多數隊伍指令作用於當前小隊或團隊中自己的機器人。
- **命令出現在聊天框？** 多數指令經插件頻道靜默傳送。若客戶端把命令放進聊天框，請按回車傳送。
- **缺少頁面？** 檢查伺服器的 PlayerbotV2 版本和已啟用功能。新版面板無法補齊缺失的服務端模組。

</details>

<a name="doc-guides-for-all-12-localizations"></a>
## 全部 12 種語言版本的指南

在**設定**中選擇語言，或輸入 `/fbp lang` 並加上下方程式碼。連結開啟 Stable 指南。下載包中附有與你的具體版本匹配的指南。

| 語言 | 程式碼 | 語言 | 程式碼 |
| --- | --- | --- | --- |
| [English (US)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-EN.txt) | `en` | [English (UK)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-EN-GB.txt) | `gb` |
| [Deutsch](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-DE.txt) | `de` | [Français](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-FR.txt) | `fr` |
| [Español](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ES.txt) | `es` | [Español (México)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ES-MX.txt) | `mx` |
| [Italiano](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-IT.txt) | `it` | [Português (Brasil)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-PT-BR.txt) | `br` |
| [Русский](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-RU.txt) | `ru` | [한국어](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-KO.txt) | `ko` |
| [简体中文](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ZH-CN.txt) | `cn` | [繁體中文](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ZH-TW.txt) | `tw` |

<a name="doc-version-history"></a>
## 版本歷史

閱讀[玩家更新日誌](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/CHANGELOG.txt)瞭解版本亮點，或檢視 [CHANGES.md](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/CHANGES.md) 瞭解實現細節和伺服器要求。

- `ForeverBotsPanel-stable` → **Stable 2.12.0**

<a name="doc-copyright-and-license"></a>
## 版權與許可

Copyright (C) 2026 Tempritscher (OxideGer)

部分程式碼移植自 Karrz 的 ForeverBots 插件（GPL-2.0），保留原有版權，具體標註見原始檔。

採用[GNU 通用公共許可證第 2 版](../../LICENSE)。你可以使用、修改和分享本插件。無論是否修改，分享時都須遵守以下要求。

- 保留版權宣告和許可證。
- 清楚說明做了哪些修改。
- 按相同許可證提供完整原始碼。

不得將此程式碼冒充為自己的作品，也不得將其併入閉源專案。

<!-- translated-from: 4e8da52604dfd0a5b441b953e3399fb3f05213672ad397d0393f8a4e1b77d4ea -->
