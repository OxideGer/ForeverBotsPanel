<div align="center">

# ForeverBots Panel

**파티를 꾸리고 전투를 지휘하고 다음 공략을 준비하세요.**

![ForeverBots Panel – 전투 중 탱커, 힐러, 마법사를 지휘하는 파티장](../../assets/forever-bots-panel.png)

<!-- languages:start -->
🌐 [English](../../README.md) · [Deutsch](README.de.md) · [Русский](README.ru.md) · [Français](README.fr.md) · [Español](README.es.md)<br>
[Italiano](README.it.md) · [Português (Brasil)](README.pt-BR.md) · **한국어** · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
<!-- languages:end -->

**WoW Forever** · **ForeverCore / PlayerbotV2** · **12개 언어 및 지역 지원**

[**Stable 2.12.0 다운로드**](https://github.com/OxideGer/ForeverBotsPanel/archive/refs/heads/ForeverBotsPanel-stable.zip) · [**📖 위키**](https://github.com/OxideGer/ForeverBotsPanel/wiki/KO-Home) · [설치](#doc-installation) · [패널 둘러보기](#doc-your-first-dungeon) · [2.12.0](#doc-2120) · [버전 기록](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/CHANGES.md)

</div>

탱커는 준비됐지만 힐러에게 마실 물이 없습니다. 한 봇은 아직 퀘스트를 못 받았고 전사의 새 장비는 다른 봇의 가방에 있습니다.

**ForeverBots Panel**은 월드 오브 워크래프트에서 파티 전체를 관리하는 애드온입니다. 빠진 퀘스트를 찾아주고 힐러를 보급에 보내고 장비를 건넨 뒤 다음 전투는 탱커에게 맡기세요. 전투가 시작되면 작은 바에 즐겨 쓰는 명령만 남겨 시야를 확보하세요.

<a name="doc-recommended-download"></a>
## 권장 다운로드

[**Stable 2.12.0**](https://github.com/OxideGer/ForeverBotsPanel/archive/refs/heads/ForeverBotsPanel-stable.zip) · 공격대 인벤토리, 길드 주문, 마법부여 등을 사용해 보세요.

> [!IMPORTANT]
> 호환되는 PlayerbotV2 서버가 필요합니다. 애드온만 설치해서는 서버 기능이 활성화되지 않습니다.

<a name="doc-installation"></a>
## 설치

1. 위에서 해당 빌드를 다운로드하고 ZIP 파일의 압축을 풉니다.
2. 압축을 푼 폴더의 **안쪽** `ForeverBotsPanel` 폴더를 게임의 `Interface/AddOns` 경로에 복사합니다. 업데이트할 때는 기존 애드온 폴더를 교체하세요.
3. `Interface/AddOns/ForeverBotsPanel/ForeverBotsPanel.toc`에 파일이 있는지 확인합니다.
4. 게임을 실행하고 애드온 목록에서 **ForeverBots Panel**을 켠 후 **`/fbp`**를 입력합니다.

설치된 패널이 런처에 동봉된 버전보다 최신이면 런처가 설치본을 유지합니다.

<a name="doc-your-first-dungeon"></a>
## 첫 던전

### 👥 다음에도 함께하고 싶은 파티 구성

**팀 → 봇 모집**(`/fbp hire`)에서 직업, 역할, 장비를 선택하세요. 힐러와 둘이 다니거나 빈자리를 채우거나 대규모 파티를 위해 **레이드 준비**를 사용하세요. 구성이 마음에 들면 **파티 저장**으로 저장하고 다음에 **모두 호출**로 불러오세요.

**팀 → 봇 창**을 열거나 `/fbp bots`를 입력하세요. **내 봇**에서 캐릭터를 검색해 장비, 가방, 퀘스트, 직업 설정과 전문화를 살펴보세요. **부캐**에서는 서버 제한 내에서 내 계정의 접속 가능한 캐릭터를 봇으로 데려올 수 있습니다. 이미 플레이 중인 캐릭터의 조작권은 그 플레이어에게 유지됩니다.

**대기열에 등록하기 전에** **업그레이드 착용**으로 봇이 가방 속 더 좋은 장비를 착용하게 하세요. **장비 재설정**은 장비를 다시 뽑으므로 새 장비 세트가 필요할 때 사용하세요.

### 📜 같은 퀘스트를 함께 진행하기

**파티 퀘스트**에서 내 퀘스트 목록과 각 봇의 진행 상황을 비교하세요. 퀘스트 제공자를 떠나기 전에 아직 받지 못한 봇을 알 수 있습니다.

| 🟢 완료 | 🟡 진행 중 | 🔴 없음 |
| --- | --- | --- |
| 제출 가능 | 목표 수행 중 | 봇의 목록에 퀘스트 없음 |

퀘스트를 공유하거나 수락하고, 퀘스트 아이템을 쓰거나 완료한 퀘스트를 제출하세요. **모두 보고**는 미완료자가 있을 때 경고합니다. **편의**의 **던전 찾기**에서 던전과 역할을 정하고 부족한 역할을 채워 대기열에 등록하세요.

### ⚔️ 직접 지휘하거나 탱커에게 맡기기

**탱커 리드**로 탱커가 진행 속도를 조절하게 하세요. 까다로운 무리 앞에서 멈추고 파티를 배치한 뒤 준비되면 재개하세요. 직접 지휘하고 싶다면 **풀링 복귀**로 적을 파티 쪽에 끌어오고 **대상 무시**로 특정 적은 건드리지 않게 하세요.

| 탭 | 공략 도중 가능한 동작 |
| --- | --- |
| **명령** | 방어, 공격, 소극 태세를 전환합니다. **내게로**로 모두를 부르고 위치 유지, 후퇴, 집결, 전멸 후 영혼 풀기를 지시하세요. |
| **파티** | 대형, 간격, 따라오는 거리를 설정합니다. **위치**에서 역할별로 내 자리나 대상 위치에 배치하면 전투 후 복귀합니다. |
| **탱커** | 주 탱커, 공격대 징표와 군중 제어를 배정합니다. 제어 유형별로 허용하고 지원되는 전투에서 **우두머리 전술**로 **쫄 먼저**, **보스 먼저**, **광역 금지** 또는 **여기서 탱킹**을 정하세요. |
| **봇** | 파티 봇 한 명을 선택해 다른 봇에 영향을 주지 않고 차단, 광역기, 집중 치유, 소환수, 은신, 채집을 조절하세요. |
| **편의** | 전리품 관리, 수리, 잡동사니 판매 또는 근처 봇에게 제단, 화로, 레버, 보주 사용을 지시하세요. |
| **팀** | 저장한 봇을 부르거나 빈 역할을 채우거나 봇 창에서 개별 캐릭터를 확인하세요. |

### ⭐ 자주 쓰는 명령을 손끝에

**`/fbp mini`**를 입력하고 명령을 우클릭해 고정하세요. **풀링 복귀**, **사수**, **내게로**, **재개**부터 시작해 보세요. **즐겨찾기 최대 12개**를 고정하고 나머지는 전투, 이동, 전술, 퀘스트, 팀 관리의 다섯 펼침 메뉴에서 찾을 수 있습니다.

- **미니맵 버튼을 Shift 클릭**하면 전체 패널과 미니 바가 전환됩니다. 우클릭하면 설정이 열립니다.
- **미니 바 손잡이를 우클릭**하면 가로와 세로로 전환됩니다. 화면에 맞춰 크기와 잠금을 조정하세요.
- 여덟 공격대 아이콘으로 **대상에 징표를 지정**하세요. 공격대장과 부대장만 공격대 징표를 지정할 수 있습니다.
- *단축키 설정 → 애드온 → ForeverBots Panel*에서 **조작 키를 지정**하세요. 버튼에 마우스를 올리면 도움말과 가능한 경우 정확한 명령어가 표시됩니다.

<a name="doc-between-runs"></a>
## 공략 사이에

아래 도구는 **ForeverBots Remote**를 사용합니다. 서버가 지원해야 합니다. 내 계정에서 봇으로 접속한 캐릭터를 관리할 수 있습니다. 저장된 오프라인 봇은 읽기 전용입니다.

### 🎒 다른 봇 가방에 숨은 좋은 장비 찾기

**장비**를 아이템 레벨로 정렬해 장비가 부족한 캐릭터를 찾거나 내구도로 정렬해 수리할 봇을 찾으세요. 봇을 선택하면 명단 옆에 가방이 열립니다.

**소지품**의 **가방**, **착용 중**, **은행**, **열쇠**를 검색하세요. 착용 장비와 비교하고 묶음을 나누거나 칸을 교환하거나 더 좋은 장비를 착용할 수 있습니다. **주기**로 내 캐릭터나 다른 파티 봇과 거래하세요. 은행을 쓰려면 봇이 은행원 근처에 있어야 합니다.

### 🔨 흩어진 재료를 완성 장비로

**길드 의뢰 → 제조법**을 열고 제작자를 골라 **지금 제작 가능**으로 필터링하세요. 제작법과 수량을 선택한 후 재료를 클릭해 보유한 봇을 찾으세요. **계획**은 부족한 수량과 공급 후보를 보여 줍니다. **주기**로 재료를 건네고 **제작**으로 작업을 시작하세요.

### 🏕️ 야영지를 설치하고 다음 모험 준비

| 야영 탭 | 기능 |
| --- | --- |
| **야영지 관리** | 각 시설을 설치할 수 있는 봇과 거리, 부족한 재료를 확인하세요. 원하는 자리에 서서 **여기에 설치**를 선택하세요. |
| **보급품** | 시설, 세트 수와 예비량을 선택하세요. 지출과 묶음 한도를 정해 출처와 가격을 확인하세요. **구매 + 채집**으로 상인에게 가는 길에 주변 자원을 모읍니다. |
| **모험** | 그룹 전체의 수리, 음식, 음료, 치유 물약, 마나 물약, 붕대, 가방 공간, 도구, 야영 물자를 확인하세요. |

**모험 준비**는 노란색 경고가 있는 봇을 현재 지도의 수리 및 거래 상인에게 보냈다가 불러옵니다. 녹색은 준비 완료, 빨간색은 직접 도움이 필요한 항목입니다.

<a name="doc-2120"></a>
## 2.12.0

**호환 서버 모듈과 설정을 갖춘 Stable에서 사용할 수 있습니다.** 일부 기능은 아직 게임에서 시험 중입니다. 사용 여부는 운영자가 결정합니다. 미지원 기능은 숨겨지거나 비활성화되거나 설명이 표시될 수 있습니다.

### 💰 공격대 인벤토리 · 전리품 한눈에 보기

공략 후 **공격대 가방**을 열어 부캐 봇을 포함해 파티나 공격대에서 내 봇들이 가진 아이템을 확인하세요. 묶음에 마우스를 올리면 소유자와 해당 캐릭터를 위해 예약된 수량이 표시됩니다.

- 최대 **32종의 아이템**을 선택하고 거래, 우편 발송, 상인 판매 전에 수량, 수령인, 비용을 미리 확인하세요.
- **장비 분배**는 해당 장비를 쓸 수 있는 봇 중 장비가 가장 부족한 봇에게 여분을 줍니다. **퀘스트 아이템 공유**는 남은 퀘스트 아이템을 아직 필요한 봇에게 줍니다. 두 동작 모두 부캐는 건너뜁니다.
- **길드 은행**은 금고 근처 길드 봇을 통해 선택한 아이템을 넣습니다. 길드 은행 탭과 봇의 이용 권한이 필요합니다.

다음 전투에 **전리품 줍기**를 켜세요. 전투가 끝나면 파티 전리품 규칙에 따라 주변 시체에서 전리품을 획득합니다. 한 번만 쓰거나 매 전투 후 실행하게 할 수 있습니다.

### 📦 길드 주문 · 제작법부터 우체통까지

**`/fbp orders`**를 열고 길드나 파티의 봇을 고른 뒤 아이템을 주문란에 끌어 놓거나 이름을 검색하세요. 전문 기술과 등급별로 탐색하고 필요 숙련도와 봇이 이미 만들 줄 아는 물건을 확인하세요.

완성품을 주문하고 **의뢰 기록**에서 채집, 사냥, 재료 구매 및 부품 제작을 확인하세요. 전체 조달을 켜면 최후 수단으로 경매장까지 확인합니다. 배송 방식은 **우편으로** 또는 **길드 은행**을 고르세요.

파티 봇은 작업 중 파티를 떠나며 완료, 취소 또는 사망 시 복귀합니다. 던전에 필요하기 전에 제작자를 미리 보내세요.

### ✨ 마법부여 · 마법부여사에게 맡기기

**`/fbp enchant`**로 봇과 마법부여를 선택하세요. 거래 창의 **거래되지 않음** 칸에 장비를 넣으세요. 봇이 자기 재료를 사용하며 장비는 내게 남습니다.

**내 아이템 추출**은 추출한 재료를 돌려줍니다. **모아서 추출**은 파티에서 아무도 쓸 수 없는 녹색 이상 장비를 모읍니다. 승인 전에 목록을 검토하세요. 재료는 마법부여사가 보관합니다.

> [!WARNING]
> 마력을 추출하면 선택한 아이템이 영구 파괴됩니다.

### 🎣 여기서 낚시 · 물가에서 쉬어 가기

낚시터에서 **`/fbp fish 20`**을 입력하세요. 낚시 기술과 낚싯대가 있는 봇은 목표량을 채우거나 내가 떠나거나 다시 부르거나 **낚시 중지**를 누를 때까지 낚시합니다.

### 🧥 형상변환 · 우리 팀만의 스타일

**내 봇 → 형상변환**을 열고 부위를 골라 아이템 이름을 검색하세요. 결과를 Ctrl 클릭해 내 캐릭터에게 입혀 보세요. 능력치에 영향을 주지 않고 장비 교체 후에도 외형이 유지됩니다. 서버에서 부캐 봇에게 별도로 허용할 수 있으며 부캐 본래의 의상은 유지됩니다.

<a name="doc-quick-reference"></a>
## 빠른 참조

| 명령어 | 동작 |
| --- | --- |
| `/fbp` | 패널 표시 또는 숨기기 |
| `/fbp bots` | 봇 창 열기 |
| `/fbp mini` · `/fbp full` | 배치 전환 |
| `/fbp marks group` | 혼자일 때 징표 바 숨기기 |
| `/fbp settings` | 언어, 크기, 표시 여부와 배치 설정 |
| `/fbp help` | 명령어 도움말 표시 |

<details>
<summary><strong>명령이 작동하지 않나요?</strong></summary>

- **한 봇만 응답하지 않나요?** **봇** 명령은 먼저 내 파티 봇을 대상으로 잡으세요. 대부분의 파티 명령은 현재 파티나 공격대의 내 봇에게 적용됩니다.
- **채팅에 명령이 나타났나요?** 대부분의 명령은 애드온 채널로 조용히 전송됩니다. 채팅 입력란에 남으면 Enter를 눌러 보내세요.
- **페이지가 없나요?** 서버의 PlayerbotV2 버전과 활성화된 기능을 확인하세요. 패널을 업데이트해도 누락된 서버 모듈이 추가되지는 않습니다.

</details>

<a name="doc-guides-for-all-12-localizations"></a>
## 12개 언어 및 지역별 안내서

**설정**에서 언어를 고르거나 `/fbp lang` 다음에 아래 코드를 입력하세요. 링크는 Stable 안내서를 엽니다. 다운로드에는 해당 빌드의 안내서가 포함됩니다.

| 언어 | 코드 | 언어 | 코드 |
| --- | --- | --- | --- |
| [English (US)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-EN.txt) | `en` | [English (UK)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-EN-GB.txt) | `gb` |
| [Deutsch](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-DE.txt) | `de` | [Français](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-FR.txt) | `fr` |
| [Español](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ES.txt) | `es` | [Español (México)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ES-MX.txt) | `mx` |
| [Italiano](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-IT.txt) | `it` | [Português (Brasil)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-PT-BR.txt) | `br` |
| [Русский](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-RU.txt) | `ru` | [한국어](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-KO.txt) | `ko` |
| [简体中文](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ZH-CN.txt) | `cn` | [繁體中文](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ZH-TW.txt) | `tw` |

<a name="doc-version-history"></a>
## 버전 기록

주요 변경 사항은 [플레이어용 변경 기록](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/CHANGELOG.txt)에서, 구현 세부 정보와 서버 요구 사항은 [CHANGES.md](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/CHANGES.md)에서 확인하세요.

- `ForeverBotsPanel-stable` → **Stable 2.12.0**

<a name="doc-copyright-and-license"></a>
## 저작권 및 라이선스

Copyright (C) 2026 Tempritscher (OxideGer)

일부는 Karrz의 ForeverBots 애드온(GPL-2.0)에서 이식되었으며 기존 저작권이 유지됩니다. 해당 부분은 소스 파일에 표시되어 있습니다.

[GNU 일반 공중 사용 허가서 제2판](../../LICENSE)에 따라 배포됩니다. 이 애드온을 사용, 변경, 공유할 수 있습니다. 변경 여부와 관계없이 공유할 때는 다음 조건을 지켜야 합니다.

- 저작권 표시와 라이선스를 유지하세요.
- 변경한 내용을 명확히 밝히세요.
- 같은 라이선스로 전체 소스 코드를 제공하세요.

이 코드를 자신의 저작물로 사칭하거나 비공개 소스 프로젝트에 포함할 수 없습니다.

<!-- translated-from: 4e8da52604dfd0a5b441b953e3399fb3f05213672ad397d0393f8a4e1b77d4ea -->
