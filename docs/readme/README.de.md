<div align="center">

# ForeverBots Panel

**Stell deine Gruppe zusammen. Gib den Pull vor. Rüste dich für den nächsten Durchgang aus.**

![ForeverBots Panel – Ein Gruppenleiter gibt einem Tank, einem Heiler und einem Magier im Kampf Anweisungen](../../assets/forever-bots-panel.png)

<!-- languages:start -->
🌐 [English](../../README.md) · **Deutsch** · [Русский](README.ru.md) · [Français](README.fr.md) · [Español](README.es.md)<br>
[Italiano](README.it.md) · [Português (Brasil)](README.pt-BR.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
<!-- languages:end -->

**WoW Forever** · **ForeverCore / PlayerbotV2** · **12 Sprachversionen**

[**Stable 2.11.2 herunterladen**](https://github.com/OxideGer/ForeverBotsPanel/archive/refs/heads/ForeverBotsPanel-stable.zip)  ·  [**📖 Wiki**](https://github.com/OxideGer/ForeverBotsPanel/wiki/DE-Home) · [Installation](#doc-installation)  ·  [Panel entdecken](#doc-your-first-dungeon)  ·  [Beta-Funktionen](#doc-beta-features)  ·  [Versionsverlauf](../../CHANGES.md)

</div>

Dein Tank ist bereit. Deinem Heiler ist das Wasser ausgegangen. Einem Bot fehlt noch die Quest und die bessere Ausrüstung für deinen Krieger steckt in der Tasche eines anderen.

Mit **ForeverBots Panel** steuerst du deine ganze Gruppe in World of Warcraft. Finde die fehlende Quest, schick den Heiler Vorräte besorgen, übergib das bessere Ausrüstungsteil und überlass deinem Tank den nächsten Pull. Im Kampf hast du deine Lieblingsbefehle auf einer kompakten Leiste griffbereit und behältst freie Sicht.

<a name="doc-choose-your-version"></a>
## Wähle deine Version

| Wo spielst du? | Passende Version |
| --- | --- |
| ForeverCore-Launcher-Paket **0.1.42 bis 0.1.45.2** | [**Stable 2.11.2**](https://github.com/OxideGer/ForeverBotsPanel/tree/ForeverBotsPanel-stable) · Das mitgelieferte Panel 2.11.0 mit einer Korrektur für vorzeitige Zeitüberschreitungen bei Anfragen. |
| Testserver mit den passenden PlayerbotV2-Updates | [**Dev 2.12.0-beta17**](https://github.com/OxideGer/ForeverBotsPanel/archive/refs/heads/ForeverBotsPanel-dev.zip) · Probiere Raid-Inventar, Gildenaufträge, Verzauberkunst und mehr aus. |

> [!IMPORTANT]
> **Dieses Repository öffnet sich auf dem Beta-Branch.** Nutze für die oben genannten Launcher-Versionen den Link **Stable herunterladen** ganz oben. Das Panel benötigt einen kompatiblen PlayerbotV2-Server. Die Installation des Addons allein kann keine Serverfunktionen aktivieren.

<a name="doc-installation"></a>
## Installation

1. Lade oben die passende Version herunter und entpacke die ZIP-Datei.
2. Öffne den entpackten Ordner. Kopiere den **inneren** Ordner `ForeverBotsPanel` in das Verzeichnis `Interface/AddOns` deines Spiels. Ersetze bei einem Update den bisherigen Addon-Ordner.
3. Prüfe, ob die Datei unter `Interface/AddOns/ForeverBotsPanel/ForeverBotsPanel.toc` liegt.
4. Starte das Spiel, aktiviere **ForeverBots Panel** in der AddOn-Liste und gib **`/fbp`** ein.

Der Launcher behält ein installiertes Panel, wenn es neuer als die mitgelieferte Version ist.

<a name="doc-your-first-dungeon"></a>
## Dein erster Dungeon

### 👥 Stell dir ein Team zusammen, das du gerne wieder rufst

Öffne **TEAM → Bot-Rekrutierung** (`/fbp hire`) und wähle Klasse, Rolle und Ausrüstung. Hol dir einen Heiler für ein Duo, besetze die übrigen Gruppenplätze oder nutze **Raid ready** für eine größere Gruppe. Bist du mit der Besetzung zufrieden, klicke auf **Speichern** und hol sie beim nächsten Mal mit **Alle rufen** zurück.

Öffne **TEAM → Bot-Fenster** oder gib `/fbp bots` ein. Suche unter **Meine Bots** nach einem Charakter und prüfe seine Ausrüstung, Taschen, Quests, Klassenoptionen und Spezialisierung. Unter **Twinks** kannst du im Rahmen der Servergrenzen einen verfügbaren Charakter deines Accounts als Bot mitnehmen. Bereits gespielte Charaktere bleiben unter der Kontrolle ihrer Spieler.

**Probiere vor der Anmeldung Folgendes aus.** Wähle **Upgrades anlegen**, um bessere Gegenstände aus den Taschen deiner Bots zu nutzen. **Neues Gear** würfelt die Ausrüstung neu aus. Heb dir diese Option für den Moment auf, in dem du wirklich ein neues Set möchtest.

### 📜 Alle auf denselben Queststand bringen

**Gruppen-Quests** vergleicht dein Questlog mit dem Fortschritt jedes Bots. So siehst du vor dem Aufbruch beim Questgeber, wem die Quest noch fehlt.

| 🟢 Fertig | 🟡 In Arbeit | 🔴 Fehlt |
| --- | --- | --- |
| Bereit zur Abgabe | Noch offene Ziele | Quest fehlt im Log dieses Bots |

Teile eine Quest, nimm sie an, benutze einen Questgegenstand oder gib abgeschlossene Quests ab. **Alle abgeben** warnt dich, wenn jemand noch nicht fertig ist. Unter **EXTRAS** kannst du in der **Dungeonsuche** Dungeon und Rolle wählen, fehlende Rollen ergänzen und dich anmelden.

### ⚔️ Selbst führen oder den Tank übernehmen lassen

Mit der **Dungeon-Führung** bestimmt dein Tank das Tempo. Halte vor einer schwierigen Gegnergruppe an, positioniere deine Gruppe und mach weiter, wenn du bereit bist. Du entscheidest lieber selbst über jeden Pull? Ziehe mit **Pull Back** Gegner zur Gruppe und lass mit **Ziel ignorieren** einen ausgewählten Gegner in Ruhe.

| Reiter | Möglichkeiten während des Durchgangs |
| --- | --- |
| **BEFEHLE** | Wechsle zwischen Defensiv, Aggressiv und Passiv. Rufe mit **Zu mir** alle herbei, halte eine Position, zieh dich zurück, sammle die Gruppe oder lass nach einem Wipe den Geist frei. |
| **GRUPPE** | Wähle Formation, Abstand und Folge-Entfernung. Stelle unter **Positionen** ausgewählte Rollen bei dir oder an deinem Ziel auf. Nach dem Kampf kehren die Bots dorthin zurück. |
| **TANKS** | Teile Maintank, Raidsymbole und Kontrollaufgaben zu. Erlaube einzelne CC-Arten und lege für unterstützte Kämpfe eine **Boss-Taktik** wie **Adds zuerst**, **Boss zuerst**, **Kein AoE** oder **Hier tanken** fest. |
| **BOT** | Visiere einen Gruppenbot an, um Unterbrechungen, Flächenschaden, Heilfokus, Begleiterverhalten, Verstohlenheit oder Sammeln nur für ihn anzupassen. |
| **EXTRAS** | Verwalte Beute, repariere Ausrüstung, verkaufe Plunder oder schicke einen nahen Bot zu einem Altar, Becken, Hebel oder einer Kugel. |
| **TEAM** | Rufe gespeicherte Bots, besetze eine freie Rolle oder öffne das Bot-Fenster, um einen einzelnen Charakter zu prüfen. |

### ⭐ Deine wichtigsten Befehle griffbereit

Gib **`/fbp mini`** ein und hefte einen Befehl per Rechtsklick an. Beginne mit **Pull Back**, **Halten**, **Zu mir** und **Weiter**. Du kannst bis zu **12 Favoriten** speichern. Die übrigen Befehle erreichst du über fünf Ausklappmenüs für Kampf, Bewegung, Taktik, Quests und Teamverwaltung.

- **Umschalt-Klick auf den Minimap-Button** wechselt zwischen vollem Panel und Mini-Leiste. Rechtsklick öffnet die Einstellungen.
- **Rechtsklick auf den Griff der Mini-Leiste** wechselt zwischen waagerechter und senkrechter Ausrichtung. Passe die Größe an deine Oberfläche an und sperre das Panel.
- **Markiere dein Ziel** mit einem der acht Raidsymbole. Im Raid dürfen nur der Leiter und seine Assistenten markieren.
- **Belege deine Tasten** unter *Tastaturbelegung → AddOns → ForeverBots Panel*. Fahre mit der Maus über eine Schaltfläche, um Hilfe und, falls verfügbar, den genauen Befehl zu sehen.

<a name="doc-between-runs"></a>
## Zwischen den Durchgängen

Die folgenden Werkzeuge nutzen **ForeverBots Remote**. Dein Server muss es unterstützen. Du kannst Bots deines Accounts verwalten, solange sie als Bots eingeloggt sind. Gespeicherte Bots, die offline sind, kannst du nur ansehen.

### 🎒 Finde das Upgrade in den Taschen deiner Bots

Sortiere **Ausrüstung** nach Itemlevel, um schwächer ausgerüstete Charaktere zu erkennen, oder nach Haltbarkeit, um zu sehen, wer zum Schmied muss. Wähle einen Bot und öffne seine Taschen neben der Übersicht.

Durchsuche im **Inventar** die Bereiche **Taschen**, **Angelegt**, **Bank** und **Schlüssel**. Vergleiche ein Item mit dem angelegten Teil, teile einen Stapel, tausche Plätze oder lege eine Verbesserung an. Mit **Geben** handelst du mit deinem Charakter oder einem anderen Gruppenbot. Für Banktransaktionen muss der Bot in der Nähe eines Bankiers sein.

### 🔨 Verstreute Materialien zu Ausrüstung verarbeiten

Öffne in Stable **Berufe**, wähle einen Handwerker und filtere nach **Jetzt herstellbar**. Wähle Rezept und Menge und klicke auf ein Reagenz, um den Bot zu finden, der es hat. **Plan** zeigt Fehlmengen und mögliche Lieferanten. Übergib die Materialien mit **Geben** und starte mit **Herstellen**.

In der Beta findest du die Rezeptliste unter **Gildenaufträge → Rezepte**.

### 🏕️ Camp aufschlagen und das nächste Abenteuer vorbereiten

| Camp-Reiter | Funktion |
| --- | --- |
| **Camp-Verwaltung** | Sieh nach, welcher Bot was aufstellen kann, wie weit er entfernt ist und welche Reagenzien fehlen. Stell dich an die gewünschte Stelle und wähle **Hier aufstellen**. |
| **Vorräte** | Wähle Camp-Funktionen, Sätze und Reserven. Lege Ausgaben- und Stapelgrenzen fest und prüfe Materialquellen und Preise. Mit **Kaufen + Sammeln** sammeln Bots auf dem Weg zum Händler Ressourcen in der Nähe. |
| **Abenteuer** | Prüfe Reparaturbedarf, Essen, Getränke, Heiltränke, Manatränke, Verbände, Taschenplatz, Werkzeug und Camp-Vorräte der ganzen Gruppe. |

**Abenteuer vorbereiten** schickt Bots mit gelben Warnungen zu Reparatur- und Warenhändlern auf der aktuellen Karte und holt sie zurück. Grün bedeutet einsatzbereit. Rot zeigt, wo du selbst eingreifen musst.

<a name="doc-beta-features"></a>
## Beta-Funktionen

**In Dev mit passenden Servermodulen und Einstellungen verfügbar.** Einige Funktionen werden noch im Spiel getestet. Der Serverbetreiber legt fest, was verfügbar ist. Nicht unterstützte Elemente können ausgeblendet oder gesperrt sein oder eine Erklärung anzeigen.

### 💰 Raid-Inventar · Die gesamte Beute im Blick

Öffne nach einem Durchgang das **Raid-Inventar**, um den Tascheninhalt deiner eigenen Bots in Gruppe oder Raid zu sehen, einschließlich deiner als Bots gespielten Twinks. Fahre mit der Maus über einen Stapel, um Besitzer und vom Server für diesen Charakter reservierte Mengen zu sehen.

- Wähle bis zu **32 Gegenstandsarten** und prüfe Mengen, Empfänger und Kosten in der Vorschau, bevor du Handel, Postversand oder Händlerverkauf bestätigst.
- **Ausrüstung verteilen** gibt freie Teile dem am schlechtesten ausgerüsteten passenden Bot, der sie nutzen kann. **Questgegenstände teilen** gibt überschüssige Questitems an Bots weiter, die noch an der Quest arbeiten. Beide Aktionen überspringen deine Twinks.
- **Gildenbank** lagert ausgewählte Gegenstände über Gildenbots nahe einem Tresor ein. Die Gilde braucht ein Bankfach und der Bot die nötigen Rechte.

Aktiviere für den nächsten Pull **Go Loot**. Sobald die Gruppe den Kampf beendet hat, plündern Bots Leichen in der Nähe nach den Beuteregeln der Gruppe. Nutze es einmalig oder nach jedem Kampf.

### 📦 Gildenaufträge · Vom Rezept bis zum Briefkasten

Öffne **`/fbp orders`**, wähle einen Bot aus Gilde oder Gruppe und ziehe ein Item in den Auftrag oder suche nach Namen. Durchstöbere die Liste nach Beruf und Rang, prüfe die nötige Fertigkeit und sieh nach, was der ausgewählte Bot bereits herstellen kann.

Bestelle einen fertigen Gegenstand und verfolge im **Auftragsprotokoll**, wie der Bot sammelt, jagt, Material kauft oder Zwischenprodukte herstellt. Bei vollständiger Beschaffung kann er als letzten Ausweg sogar das Auktionshaus prüfen. Wähle die Lieferung **Per Post** oder an die **Gildenbank**.

Ein Gruppenbot verlässt die Gruppe während der Arbeit und kehrt zurück, sobald er fertig ist, du abbrichst oder er stirbt. Schick deinen Handwerker los, bevor du ihn im Dungeon brauchst.

### ✨ Verzauberkunst · Gib deinem Verzauberer Arbeit

Wähle mit **`/fbp enchant`** einen Bot und eine Verzauberung. Lege deine Ausrüstung im Handelsfenster ins Feld **Wird nicht gehandelt**. Der Bot nutzt seine Materialien und der Gegenstand bleibt bei dir.

**Meine Items entzaubern** gibt dir die gewonnenen Materialien zurück. **Sammeln & entzaubern** sammelt aus der Gruppe grüne oder bessere Gegenstände, die niemand gebrauchen kann. Prüfe vor dem Bestätigen die Liste. Der Verzauberer behält die gewonnenen Materialien.

> [!WARNING]
> Entzaubern zerstört die ausgewählten Gegenstände endgültig.

### 🎣 Hier angeln · Eine Pause am Wasser

Stell dich an einen Angelplatz und probiere **`/fbp fish 20`**. Bots mit Angelfertigkeit und Angelrute angeln, bis die Fangmenge erreicht ist, du weggehst, sie zurückrufst oder **Angeln beenden** wählst.

### 🧥 Transmog · Ein unverwechselbarer Look für dein Team

Öffne **Meine Bots → Transmog**, wähle einen Platz und suche nach dem Gegenstandsnamen. Mit Strg-Klick auf einen Treffer probierst du ihn an dir selbst an. Der Bot behält den Look über Ausrüstungswechsel hinweg, ohne dass Transmog seine Werte verändert. Server können das für als Bots gespielte Twinks gesondert erlauben. Ihre eigenen Outfits bleiben erhalten.

<a name="doc-quick-reference"></a>
## Kurzreferenz

| Befehl | Wirkung |
| --- | --- |
| `/fbp` | Panel ein- oder ausblenden |
| `/fbp bots` | Bot-Fenster öffnen |
| `/fbp mini` · `/fbp full` | Ansicht wechseln |
| `/fbp marks group` | Marker-Leiste im Solospiel ausblenden |
| `/fbp settings` | Sprache, Größe, Sichtbarkeit und Anordnung anpassen |
| `/fbp help` | Befehlshilfe anzeigen |

<details>
<summary><strong>Probleme mit einem Befehl?</strong></summary>

- **Ein Bot reagiert nicht?** Visiere für **BOT**-Aktionen zuerst deinen eigenen Bot in der Gruppe an. Die meisten Gruppenbefehle gelten für deine Bots in der aktuellen Gruppe oder im Raid.
- **Ein Befehl erscheint im Chat?** Die meisten Befehle laufen unauffällig über den Addon-Kanal. Setzt der Client einen Befehl ins Chatfeld, drücke zum Senden die Eingabetaste.
- **Eine Seite fehlt?** Prüfe PlayerbotV2-Version und aktivierte Funktionen deines Servers. Ein neueres Panel kann kein fehlendes Servermodul bereitstellen.

</details>

<a name="doc-guides-for-all-12-localizations"></a>
## Anleitungen für alle 12 Sprachversionen

Wähle die Sprache in den **Einstellungen** oder gib `/fbp lang` gefolgt vom unten angegebenen Kürzel ein. Die Links öffnen die Dev-Anleitungen. Dein Download enthält die Anleitungen für genau deine Version.

| Sprache | Kürzel | Sprache | Kürzel |
| --- | --- | --- | --- |
| [English (US)](../../ForeverBotsPanel/GUIDE-EN.txt) | `en` | [English (UK)](../../ForeverBotsPanel/GUIDE-EN-GB.txt) | `gb` |
| [Deutsch](../../ForeverBotsPanel/GUIDE-DE.txt) | `de` | [Français](../../ForeverBotsPanel/GUIDE-FR.txt) | `fr` |
| [Español](../../ForeverBotsPanel/GUIDE-ES.txt) | `es` | [Español (México)](../../ForeverBotsPanel/GUIDE-ES-MX.txt) | `mx` |
| [Italiano](../../ForeverBotsPanel/GUIDE-IT.txt) | `it` | [Português (Brasil)](../../ForeverBotsPanel/GUIDE-PT-BR.txt) | `br` |
| [Русский](../../ForeverBotsPanel/GUIDE-RU.txt) | `ru` | [한국어](../../ForeverBotsPanel/GUIDE-KO.txt) | `ko` |
| [简体中文](../../ForeverBotsPanel/GUIDE-ZH-CN.txt) | `cn` | [繁體中文](../../ForeverBotsPanel/GUIDE-ZH-TW.txt) | `tw` |

<a name="doc-version-history"></a>
## Versionsverlauf

Die wichtigsten Neuerungen findest du im [Changelog für Spieler](../../ForeverBotsPanel/CHANGELOG.txt), technische Details und Serveranforderungen in [CHANGES.md](../../CHANGES.md).

<details>
<summary><strong>Branches und archivierte Versionen</strong></summary>

Die Entwicklung findet im Servermodul statt. Neue Panel-Versionen werden hierher kopiert.

- `ForeverBotsPanel-dev` enthält die neueste Beta.
- `ForeverBotsPanel-stable` enthält den Launcher-Stand mit Korrekturen.
- `ForeverBotsPanel-beta/<version>` bewahrt einzelne Entwicklungsstände auf. Die Versionen 2.12.0-beta2 und 2.12.0-beta3 sowie die meisten Versionen vor 2.11.0 wurden nicht archiviert.

</details>

<a name="doc-copyright-and-license"></a>
## Urheberrecht und Lizenz

Copyright (C) 2026 Tempritscher (OxideGer)

Teile stammen aus dem ForeverBots-Addon von Karrz (GPL-2.0) und unterliegen weiterhin dem jeweiligen Urheberrecht. Die Quelldateien benennen diese Teile.

Es gilt die [GNU General Public License, Version 2](../../LICENSE). Du darfst dieses Addon verwenden, ändern und weitergeben. Bei jeder Weitergabe mit oder ohne Änderungen gelten folgende Bedingungen.

- Behalte die Urheberrechtshinweise und die Lizenz bei.
- Kennzeichne deutlich, was du geändert hast.
- Stelle den vollständigen Quellcode unter derselben Lizenz bereit.

Du darfst diesen Code weder als deinen eigenen ausgeben noch in ein Closed-Source-Projekt übernehmen.

<!-- translated-from: 23b0fcf6e7f3aba23abf91908891bfad6e597feb531f5f98db627bd5b09ba514 -->
