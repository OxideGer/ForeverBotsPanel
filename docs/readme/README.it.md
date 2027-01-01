<div align="center">

# ForeverBots Panel

**Forma il gruppo. Guida gli ingaggi. Preparati alla prossima spedizione.**

![ForeverBots Panel – Un capogruppo dirige un difensore, un guaritore e un mago in battaglia](../../assets/forever-bots-panel.png)

<!-- languages:start -->
🌐 [English](../../README.md) · [Deutsch](README.de.md) · [Русский](README.ru.md) · [Français](README.fr.md) · [Español](README.es.md)<br>
**Italiano** · [Português (Brasil)](README.pt-BR.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
<!-- languages:end -->

**WoW Forever** · **ForeverCore / PlayerbotV2** · **12 localizzazioni**

[**Scarica Stable 2.11.2**](https://github.com/OxideGer/ForeverBotsPanel/archive/refs/heads/ForeverBotsPanel-stable.zip) · [**📖 Wiki**](https://github.com/OxideGer/ForeverBotsPanel/wiki/IT-Home) · [Installazione](#doc-installation) · [Esplora il pannello](#doc-your-first-dungeon) · [Funzioni beta](#doc-beta-features) · [Cronologia versioni](../../CHANGES.md)

</div>

Il difensore è pronto. Il guaritore ha finito l'acqua. A un bot manca ancora la missione e l'oggetto migliore per il tuo guerriero è nella borsa di qualcun altro.

**ForeverBots Panel** è un componente per World of Warcraft che mette l'intero gruppo a portata di mano. Trova la missione mancante, manda il guaritore a fare rifornimento, passa il pezzo migliore e lascia che il difensore apra il prossimo scontro. In combattimento tieni gli ordini preferiti su una barra compatta e il resto dello schermo libero.

<a name="doc-choose-your-version"></a>
## Scegli la tua versione

| Se giochi su… | Scegli questa versione |
| --- | --- |
| Pacchetto del launcher di ForeverCore **dalla 0.1.42 alla 0.1.45.2** | [**Stable 2.11.2**](https://github.com/OxideGer/ForeverBotsPanel/tree/ForeverBotsPanel-stable) · Il pannello 2.11.0 incluso nel pacchetto con una correzione per le richieste che scadevano troppo presto. |
| Server di prova con gli aggiornamenti PlayerbotV2 corrispondenti | [**Dev 2.12.0-beta17**](https://github.com/OxideGer/ForeverBotsPanel/archive/refs/heads/ForeverBotsPanel-dev.zip) · Prova Inventario incursione, Ordini di gilda, Incantamento e altro. |

> [!IMPORTANT]
> **Questo repository si apre sul ramo beta.** Per le versioni del launcher indicate sopra, usa **Scarica Stable** in alto. Serve un server PlayerbotV2 compatibile. Installare il componente da solo non attiva le funzioni del server.

<a name="doc-installation"></a>
## Installazione

1. Scarica la versione scelta ed estrai lo ZIP.
2. Apri la cartella estratta. Copia la cartella **interna** `ForeverBotsPanel` nella directory `Interface/AddOns` del gioco. Se aggiorni, sostituisci la cartella precedente.
3. Verifica che il file si trovi in `Interface/AddOns/ForeverBotsPanel/ForeverBotsPanel.toc`.
4. Avvia il gioco, attiva **ForeverBots Panel** nell'elenco degli AddOn e digita **`/fbp`**.

Il launcher conserva il pannello installato se è più recente di quello incluso nel pacchetto.

<a name="doc-your-first-dungeon"></a>
## La tua prima spedizione

### 👥 Crea una squadra che vorrai richiamare

Apri **Squadra → Reclutamento bot** (`/fbp hire`) e scegli classe, ruolo ed equipaggiamento. Porta un guaritore per giocare in coppia, completa il gruppo o usa **Pronti per l'incursione** per una squadra più numerosa. Quando trovi la formazione giusta, usa **Salva gruppo** e recuperala la prossima volta con **Richiama salvati**.

Apri **Squadra → Finestra bot** o digita `/fbp bots`. Cerca in **I miei bot** per esaminare equipaggiamento, borse, missioni, opzioni di classe e specializzazione. In **Personaggi secondari** puoi portare con te un personaggio disponibile del tuo account come bot, entro i limiti del server. I personaggi già usati da qualcuno restano sotto il controllo del giocatore.

**Prima di metterti in coda:** scegli **Equipaggia miglioramenti** per utilizzare i pezzi migliori nelle borse dei bot. **Riequipaggia tutti** genera di nuovo l'equipaggiamento, quindi usalo quando vuoi davvero un nuovo completo.

### 📜 Porta tutti alla stessa missione

**Missioni di gruppo** affianca il tuo registro ai progressi di ogni bot. Prima di allontanarti dal PNG vedrai a chi manca la missione.

| 🟢 Completata | 🟡 In corso | 🔴 Mancante |
| --- | --- | --- |
| Pronta da consegnare | Obiettivi ancora da completare | Assente dal registro del bot |

Condividi o accetta una missione, usa un oggetto di missione o consegna quelle completate. **Consegna tutte** ti avvisa se qualcuno deve ancora finire. In **Utilità** usa **Ricerca spedizioni** per scegliere spedizione e ruolo, coprire i ruoli mancanti e metterti in coda.

### ⚔️ Guida tu o lascia fare al difensore

Lascia che il difensore detti il ritmo con **Guida della spedizione**. Fermati prima di un gruppo difficile, posiziona la squadra e riparti quando sei pronto. Preferisci decidere ogni ingaggio? Usa **Attira indietro** per portare i nemici verso il gruppo e **Ignora bersaglio** per lasciare in pace un nemico specifico.

| Scheda | Cosa puoi fare durante la spedizione |
| --- | --- |
| **Ordini** | Alterna Difensivo, Aggressivo e Passivo. Richiama tutti con **Da me**, mantieni una posizione, ritirati, raduna il gruppo o libera lo spirito dopo una sconfitta. |
| **Gruppo** | Scegli formazione, spaziatura e distanza al seguito. Usa **Posizioni** per disporre i ruoli scelti ai tuoi piedi o sul bersaglio. I bot tornano al loro posto dopo lo scontro. |
| **Difensori** | Assegna difensore principale, simboli e compiti di controllo. Abilita singoli tipi di controllo e imposta **Tattiche boss** come **Prima gli add**, **Prima il boss**, **Niente AoE** o **Difendi qui** per gli scontri supportati. |
| **Bot** | Seleziona un bot del gruppo per regolare interruzioni, danni ad area, priorità di cura, comportamento del famiglio, furtività o raccolta senza modificare gli altri. |
| **Utilità** | Gestisci il bottino, ripara l'equipaggiamento, vendi gli scarti o manda un bot vicino a interagire con un altare, un braciere, una leva o un globo. |
| **Squadra** | Richiama i bot salvati, copri un ruolo vacante o apri la finestra dei bot per esaminare un singolo personaggio. |

### ⭐ Tieni gli ordini migliori sotto le dita

Digita **`/fbp mini`** e clicca con il destro su un ordine per fissarlo. Inizia con **Attira indietro**, **Mantieni**, **Da me** e **Riprendi**. Puoi conservare fino a **12 preferiti** e raggiungere gli altri da cinque menu per combattimento, movimento, tattiche, missioni e gestione della squadra.

- **Maiusc + clic sul pulsante della minimappa** alterna pannello completo e barra mini. Clic destro per le impostazioni.
- **Clic destro sulla maniglia della barra mini** per alternare disposizione orizzontale e verticale. Ridimensiona e blocca il pannello per adattarlo all'interfaccia.
- **Contrassegna il bersaglio** con uno degli otto simboli. In incursione soltanto il capo e gli assistenti possono assegnarli.
- **Assegna i tasti** in *Assegnazione tasti → AddOn → ForeverBots Panel*. Passa il mouse su un pulsante per ottenere aiuto e, quando disponibile, vedere il comando esatto.

<a name="doc-between-runs"></a>
## Tra una spedizione e l'altra

Gli strumenti seguenti usano **ForeverBots Remote**. Il server deve supportarlo. Puoi gestire i bot del tuo account mentre sono collegati come bot. I bot salvati offline sono in sola lettura.

### 🎒 Trova il pezzo migliore nascosto in una borsa

Ordina **Equipaggiamento** per livello oggetto per individuare chi ha bisogno di aiuto o per integrità per vedere chi ha bisogno di un fabbro. Seleziona un bot per aprirne le borse accanto all'elenco.

In **Inventario** cerca tra **Borse**, **Indossati**, **Banca** e **Chiavi**. Confronta un oggetto con quello equipaggiato, dividi una pila, scambia due caselle o equipaggia un miglioramento. Usa **Dai** per scambiare con il tuo personaggio o un altro bot del gruppo. Per i trasferimenti bancari il bot deve essere vicino a un banchiere.

### 🔨 Trasforma i materiali sparsi in equipaggiamento

In Stable apri **Professioni**, scegli un artigiano e filtra per **Creabili ora**. Scegli ricetta e quantità, poi clicca su un reagente per scoprire chi lo ha. **Pianifica** mostra le carenze e i possibili fornitori. Usa **Dai** per passare i materiali, poi **Crea** per iniziare.

Nella beta trovi le ricette in **Ordini di gilda → Ricette**.

### 🏕️ Monta il campo e preparati alla prossima avventura

| Scheda del campo | Funzione |
| --- | --- |
| **Gestione accampamento** | Scopri chi può posizionare ogni elemento, a che distanza si trova e quali reagenti gli mancano. Mettiti nel punto desiderato e scegli **Piazza qui**. |
| **Provviste** | Scegli elementi del campo, set e riserve. Imposta i limiti di spesa e di pile, poi esamina fonti e prezzi. **Compra + Raccogli** consente ai bot di raccogliere risorse lungo la strada per i mercanti. |
| **Avventura** | Controlla riparazioni, cibo, bevande, pozioni di cura e mana, bende, spazio nelle borse, attrezzi e scorte per il campo in tutto il gruppo. |

**Preparati all'avventura** invia i bot con avvisi gialli dai riparatori e mercanti della mappa attuale e li riporta indietro. Verde significa pronto. Il rosso segnala dove devi intervenire.

<a name="doc-beta-features"></a>
## Funzioni beta

**Disponibili in Dev con moduli e impostazioni server corrispondenti.** Alcune funzioni sono ancora in prova nel gioco. Il proprietario del server decide quali attivare. I controlli senza supporto possono essere nascosti, disattivati o accompagnati da una spiegazione.

### 💰 Inventario incursione · Tutto il bottino insieme

Apri **Inventario incursione** dopo una spedizione e scopri cosa trasportano i tuoi bot nel gruppo o nell'incursione, compresi i tuoi personaggi secondari usati come bot. Passa il mouse su una pila per vedere chi la possiede e quanto il server riserva a quel personaggio.

- Scegli fino a **32 tipi di oggetti** e visualizza quantità, destinatari e costi prima di confermare uno scambio, una spedizione postale o una vendita.
- **Distribuisci equipaggiamento** assegna i pezzi superflui al bot idoneo meno equipaggiato che li può usare. **Condividi oggetti di missione** passa gli oggetti in eccesso ai bot che devono ancora completare la missione. Entrambe le azioni saltano i tuoi personaggi secondari.
- **Banca di gilda** deposita gli oggetti selezionati tramite i bot della gilda vicini alla banca. Serve una scheda e il bot deve avere il permesso di usarla.

Prima del prossimo ingaggio attiva **Vai a depredare**. Quando il gruppo esce dal combattimento, i bot depredano i cadaveri vicini secondo le regole del gruppo. Eseguilo una volta o lascialo attivo dopo ogni scontro.

### 📦 Ordini di gilda · Dalla ricetta alla cassetta postale

Apri **`/fbp orders`**, scegli un bot della gilda o del gruppo e trascina un oggetto nell'ordine o cercalo per nome. Sfoglia per professione e grado, controlla la competenza richiesta e scopri cosa il bot sa già creare.

Ordina un prodotto finito e segui il **Registro ordini** mentre il bot raccoglie, caccia, compra materiali o produce componenti intermedi. Con l'approvvigionamento completo può anche consultare la casa d'aste come ultima risorsa. Scegli la consegna **Per posta** o alla **Banca di gilda**.

Un bot del gruppo lo lascia mentre lavora e torna quando termina l'ordine, lo annulli o il bot muore. Manda l'artigiano in missione prima di averne bisogno nella spedizione.

### ✨ Incantamento · Metti al lavoro il tuo incantatore

Usa **`/fbp enchant`** per scegliere bot e incantamento. Metti il pezzo nella casella **Non verrà scambiato** della finestra di scambio. Il bot usa i propri materiali e l'oggetto resta tuo.

**Disincanta i miei oggetti** ti restituisce i materiali ottenuti. **Raccogli e disincanta** raccoglie da tutto il gruppo i pezzi verdi o migliori che nessuno può usare. Controlla l'elenco prima di confermare. L'incantatore conserva i materiali ottenuti.

> [!WARNING]
> Il disincantamento distrugge definitivamente gli oggetti selezionati.

### 🎣 Pesca qui · Una pausa in riva all'acqua

Fermati in un punto di pesca e prova **`/fbp fish 20`**. I bot con Pesca e una canna continuano a pescare fino al raggiungimento dell'obiettivo, finché ti allontani, li richiami o scegli **Ferma pesca**.

### 🧥 Trasmogrificazione · Dai alla squadra uno stile riconoscibile

Apri **I miei bot → Trasmogrificazione**, scegli una casella e cerca per nome. Usa Ctrl + clic su un risultato per provarlo su di te. Il bot conserva l'aspetto quando cambia equipaggiamento, senza alterare le statistiche. Il server può abilitarlo separatamente per i personaggi secondari usati come bot, lasciando intatti i loro completi personali.

<a name="doc-quick-reference"></a>
## Guida rapida

| Comando | Azione |
| --- | --- |
| `/fbp` | Mostra o nascondi il pannello |
| `/fbp bots` | Apri la finestra dei bot |
| `/fbp mini` · `/fbp full` | Cambia disposizione |
| `/fbp marks group` | Nascondi la barra dei simboli quando sei solo |
| `/fbp settings` | Regola lingua, scala, visibilità e disposizione |
| `/fbp help` | Mostra l'aiuto sui comandi |

<details>
<summary><strong>Problemi con un ordine?</strong></summary>

- **Un bot non risponde?** Per le azioni della scheda **Bot**, seleziona prima un tuo bot nel gruppo. La maggior parte degli ordini di gruppo riguarda i tuoi bot nel gruppo o nell'incursione attuale.
- **Un comando è apparso in chat?** Gli ordini di solito passano in silenzio sul canale del componente. Se il client inserisce un comando nella casella della chat, premi Invio per inviarlo.
- **Manca una pagina?** Controlla la versione di PlayerbotV2 e le funzioni attive sul server. Un pannello più recente non può sostituire un modulo server mancante.

</details>

<a name="doc-guides-for-all-12-localizations"></a>
## Guide per tutte le 12 localizzazioni

Scegli la lingua in **Impostazioni** o digita `/fbp lang` seguito da uno dei codici sotto. I collegamenti aprono le guide Dev. Il download contiene le guide della tua versione esatta.

| Lingua | Codice | Lingua | Codice |
| --- | --- | --- | --- |
| [English (US)](../../ForeverBotsPanel/GUIDE-EN.txt) | `en` | [English (UK)](../../ForeverBotsPanel/GUIDE-EN-GB.txt) | `gb` |
| [Deutsch](../../ForeverBotsPanel/GUIDE-DE.txt) | `de` | [Français](../../ForeverBotsPanel/GUIDE-FR.txt) | `fr` |
| [Español](../../ForeverBotsPanel/GUIDE-ES.txt) | `es` | [Español (México)](../../ForeverBotsPanel/GUIDE-ES-MX.txt) | `mx` |
| [Italiano](../../ForeverBotsPanel/GUIDE-IT.txt) | `it` | [Português (Brasil)](../../ForeverBotsPanel/GUIDE-PT-BR.txt) | `br` |
| [Русский](../../ForeverBotsPanel/GUIDE-RU.txt) | `ru` | [한국어](../../ForeverBotsPanel/GUIDE-KO.txt) | `ko` |
| [简体中文](../../ForeverBotsPanel/GUIDE-ZH-CN.txt) | `cn` | [繁體中文](../../ForeverBotsPanel/GUIDE-ZH-TW.txt) | `tw` |

<a name="doc-version-history"></a>
## Cronologia delle versioni

Leggi il [registro per i giocatori](../../ForeverBotsPanel/CHANGELOG.txt) per le novità principali o [CHANGES.md](../../CHANGES.md) per i dettagli tecnici e i requisiti del server.

<details>
<summary><strong>Rami e versioni archiviate</strong></summary>

Lo sviluppo avviene nel modulo server. Le nuove versioni del pannello vengono copiate qui.

- `ForeverBotsPanel-dev` segue la beta più recente.
- `ForeverBotsPanel-stable` segue la versione del launcher con le correzioni.
- `ForeverBotsPanel-beta/<version>` conserva singole versioni. La 2.12.0-beta2, la 2.12.0-beta3 e gran parte delle versioni prima della 2.11.0 non sono state archiviate.

</details>

<a name="doc-copyright-and-license"></a>
## Copyright e licenza

Copyright (C) 2026 Tempritscher (OxideGer)

Alcune parti provengono dal componente ForeverBots di Karrz (GPL-2.0) e mantengono il proprio copyright, indicato nei file sorgente.

Distribuito secondo la [GNU General Public License, versione 2](../../LICENSE). Puoi usare, modificare e condividere il componente. Se lo distribuisci, con o senza modifiche, devi rispettare queste condizioni.

- Conserva gli avvisi di copyright e la licenza.
- Indica chiaramente le modifiche apportate.
- Rendi disponibile il codice sorgente completo con la stessa licenza.

Non è consentito presentare questo codice come proprio o inserirlo in un progetto a codice chiuso.

<!-- translated-from: 23b0fcf6e7f3aba23abf91908891bfad6e597feb531f5f98db627bd5b09ba514 -->
