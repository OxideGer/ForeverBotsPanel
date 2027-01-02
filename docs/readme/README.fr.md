<div align="center">

# ForeverBots Panel

**Formez votre groupe. Lancez le combat. Préparez la prochaine sortie.**

![ForeverBots Panel – Un chef de groupe dirige un tank, un soigneur et un mage au combat](../../assets/forever-bots-panel.png)

<!-- languages:start -->
🌐 [English](../../README.md) · [Deutsch](README.de.md) · [Русский](README.ru.md) · **Français** · [Español](README.es.md)<br>
[Italiano](README.it.md) · [Português (Brasil)](README.pt-BR.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
<!-- languages:end -->

**WoW Forever** · **ForeverCore / PlayerbotV2** · **12 langues**

[**Télécharger Stable 2.12.0**](https://github.com/OxideGer/ForeverBotsPanel/archive/refs/heads/ForeverBotsPanel-stable.zip)  ·  [**📖 Wiki**](https://github.com/OxideGer/ForeverBotsPanel/wiki/FR-Home) · [Installation](#doc-installation)  ·  [Découvrir le panneau](#doc-your-first-dungeon)  ·  [2.12.0](#doc-2120)  ·  [Historique des versions](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/CHANGES.md)

</div>

Le tank est prêt. Le soigneur n’a plus d’eau. Un bot n’a pas encore pris la quête, et la nouvelle pièce de votre guerrier dort dans les sacs d’un autre.

**ForeverBots Panel** est une extension World of Warcraft qui met tout votre groupe à portée de main. Retrouvez la quête manquante, envoyez le soigneur se ravitailler, transférez la pièce et laissez le tank engager le prochain combat. Une fois la bataille lancée, gardez vos ordres favoris sur une barre compacte et le reste de l’écran dégagé.

<a name="doc-recommended-download"></a>
## Téléchargement recommandé

[**Stable 2.12.0**](https://github.com/OxideGer/ForeverBotsPanel/archive/refs/heads/ForeverBotsPanel-stable.zip) · Essayez l’inventaire de raid, les commandes de guilde, l’enchantement et bien plus.

> [!IMPORTANT]
> Le panneau nécessite un serveur PlayerbotV2 compatible. L’installation de l’extension seule ne peut pas activer les fonctions du serveur.

<a name="doc-installation"></a>
## Installation

1. Téléchargez la version choisie et décompressez le ZIP.
2. Ouvrez le dossier extrait. Copiez le dossier **intérieur** `ForeverBotsPanel` dans le répertoire `Interface/AddOns` du jeu. En cas de mise à jour, remplacez l’ancien dossier.
3. Vérifiez que le fichier se trouve ici : `Interface/AddOns/ForeverBotsPanel/ForeverBotsPanel.toc`.
4. Lancez le jeu, activez **ForeverBots Panel** dans les extensions et tapez **`/fbp`**.

Le lanceur conserve un panneau installé plus récent que celui qu’il fournit.

<a name="doc-your-first-dungeon"></a>
## Votre premier donjon

### 👥 Formez une équipe que vous aurez envie de retrouver

Ouvrez **ÉQUIPE → Recrutement de bots** (`/fbp hire`) et choisissez classe, rôle et équipement. Recrutez un soigneur pour jouer en duo, complétez le groupe ou utilisez **Raid prêt** pour un effectif plus large. Une fois la bonne composition trouvée, utilisez **Sauver** et rappelez-la la prochaine fois avec **Appeler**.

Ouvrez **ÉQUIPE → Fenêtre bots** ou tapez `/fbp bots`. Cherchez dans **Mes bots** pour examiner équipement, sacs, quêtes, options de classe et spécialisation. Sous **Rerolls**, emmenez un personnage disponible de votre compte comme bot dans les limites du serveur. Un personnage déjà joué reste sous le contrôle de son joueur.

**Avant de rejoindre la file**, choisissez **Équiper mieux** pour utiliser les meilleures pièces des sacs. **Restuff** renouvelle l’équipement des bots. Réservez ce bouton aux situations où vous voulez une nouvelle tenue.

### 📜 Mettez tout le groupe sur la même quête

**Quêtes de groupe** compare votre journal à la progression de chaque bot. Repérez les retardataires avant de quitter le donneur de quête.

| 🟢 Terminée | 🟡 En cours | 🔴 Absente |
| --- | --- | --- |
| Prête à rendre | Objectifs restants | Quête absente du journal du bot |

Partagez ou acceptez une quête, utilisez un objet de quête ou rendez les quêtes terminées. **Tout rendre** vous prévient si quelqu’un doit encore avancer. Dans **OUTILS**, utilisez **RECHERCHE DE DONJON** pour choisir donjon et rôle, compléter la composition et rejoindre la file.

### ⚔️ Prenez la tête ou confiez-la au tank

Laissez le tank donner le rythme avec **TANK EN TÊTE**. Faites une pause avant un groupe difficile, placez votre équipe puis repartez. Vous préférez gérer chaque engagement ? Utilisez **Pull retour** pour ramener les ennemis au groupe et **Ignorer cible** pour épargner une cible précise.

| Onglet | En pleine sortie |
| --- | --- |
| **ORDRES** | Alternez entre les postures défensive, agressive et passive. Rappelez tout le monde avec **Ici**, tenez une position, battez en retraite, rassemblez-vous ou libérez les esprits après une défaite. |
| **GROUPE** | Choisissez formation, espacement et distance de suivi. Utilisez **POSITIONS** pour placer certains rôles à vos pieds ou sur votre cible. Les bots reviennent en place après le combat. |
| **TANKS** | Désignez le tank principal, attribuez les icônes de raid et le contrôle des foules. Autorisez chaque type de contrôle et définissez les **tactiques de boss** telles que **Adds avant**, **Boss avant**, **Pas d'AoE** ou **Tanker ici** pour les rencontres compatibles. |
| **BOT** | Ciblez un de vos bots pour ajuster ses interruptions, sorts de zone, priorités de soin, familier, camouflage ou récolte sans changer le reste du groupe. |
| **OUTILS** | Gérez le butin, réparez, vendez les rebuts ou envoyez un bot proche utiliser un autel, un brasero, un levier ou un orbe. |
| **ÉQUIPE** | Rappelez les bots enregistrés, complétez un rôle ou ouvrez la fenêtre des bots pour inspecter un personnage. |

### ⭐ Gardez vos meilleurs ordres sous les doigts

Tapez **`/fbp mini`** et faites un clic droit sur un ordre pour l’épingler. Commencez par **Pull retour**, **Tenir**, **Ici** et **Reprendre**. Gardez jusqu’à **12 favoris** et retrouvez le reste dans cinq menus de combat, déplacement, tactique, quêtes et gestion d’équipe.

- **Maj-clic sur le bouton de la minicarte** pour alterner entre panneau complet et mini-barre. Clic droit pour les réglages.
- **Clic droit sur la poignée de la mini-barre** pour passer de l’horizontale à la verticale. Réglez la taille et verrouillez le panneau.
- **Marquez votre cible** avec l’une des huit icônes. En raid, seuls le chef et les assistants peuvent poser des marques.
- **Attribuez vos touches** sous *Raccourcis → Extensions → ForeverBots Panel*. Survolez chaque bouton pour voir l’aide et, si disponible, la commande exacte.

<a name="doc-between-runs"></a>
## Entre deux sorties

Les outils suivants utilisent **ForeverBots Remote**. Votre serveur doit le prendre en charge. Gérez les personnages de votre compte connectés comme bots. Les bots enregistrés hors ligne sont en lecture seule.

### 🎒 Dénichez une amélioration au fond d’un sac

Triez **Équipement** par niveau d’objet pour repérer les retardataires ou par durabilité pour savoir qui doit voir le forgeron. Sélectionnez un bot pour ouvrir ses sacs à côté de la liste.

Dans **Inventaire**, cherchez parmi **Sacs**, **PORTÉ**, **Banque** et **Clés**. Comparez une pièce à celle portée, divisez une pile, échangez deux emplacements ou équipez une amélioration. Utilisez **Donner** pour échanger avec votre personnage ou un autre bot du groupe. Pour la banque, le bot doit être près d’un banquier.

### 🔨 Transformez les matériaux éparpillés en équipement

Ouvrez **Commandes → Recettes**, choisissez un artisan et filtrez par **Faisable maintenant**. Sélectionnez recette et quantité, puis cliquez sur un composant pour trouver le bot qui le porte. **Planifier** indique les manques et fournisseurs possibles. Transférez avec **Donner** et lancez la fabrication avec **Fabriquer**.

### 🏕️ Montez le camp et préparez la prochaine aventure

| Onglet du camp | Fonction |
| --- | --- |
| **Gestion du camp** | Découvrez qui peut installer chaque élément, à quelle distance et avec quels composants manquants. Placez-vous au bon endroit et choisissez **Poser ici**. |
| **Provisions** | Choisissez les installations, lots et réserves. Limitez les dépenses et les piles, puis vérifiez les sources et prix. **Acheter + Récolter** permet de récolter en chemin vers les marchands. |
| **Aventure** | Vérifiez réparations, nourriture, boissons, potions de soins et de mana, bandages, place libre, outils et matériel de camp de tout le groupe. |

**Préparer l'aventure** envoie les bots signalés en jaune chez les réparateurs et marchands de la carte actuelle puis les ramène. Le vert indique qu’ils sont prêts. Le rouge demande votre intervention.

<a name="doc-2120"></a>
## 2.12.0

**Sur Stable avec les modules et paramètres serveur correspondants.** Certaines fonctions sont encore en test en jeu. Le propriétaire du serveur choisit les options disponibles. Les commandes indisponibles peuvent être masquées, grisées ou accompagnées d’une explication.

### 💰 Inventaire de raid · Tout le butin d’un coup d’œil

Après une sortie, ouvrez **Inventaire de raid** pour voir le contenu des sacs de vos bots de groupe ou de raid, y compris vos autres personnages joués comme bots. Survolez une pile pour identifier ses porteurs et les réserves du serveur.

- Choisissez jusqu’à **32 types d’objets** et vérifiez quantités, destinataires et coûts avant de confirmer un échange, un courrier ou une vente.
- **Répartir l'équipement** donne les pièces disponibles au bot admissible le moins bien équipé. **Partager les objets de quête** transmet les objets de quête excédentaires aux bots qui en ont besoin. Ces deux actions excluent vos autres personnages.
- **Banque guilde** dépose les objets choisis via les bots de guilde près d’un coffre. Il faut un onglet bancaire et les droits de dépôt du bot.

Pour le prochain combat, activez **Allez piller**. Une fois le groupe hors combat, les bots fouillent les corps proches selon les règles de butin. Lancez l’action une fois ou après chaque combat.

### 📦 Commandes de guilde · De la recette à la boîte aux lettres

Ouvrez **`/fbp orders`**, choisissez un bot de votre guilde ou groupe, puis glissez un objet dans la commande ou cherchez son nom. Parcourez les métiers et rangs, vérifiez le niveau requis et découvrez ce que le bot sait déjà fabriquer.

Commandez un produit fini et suivez **Journal** pendant que le bot récolte, chasse, achète ou fabrique les composants. Si l’approvisionnement complet est autorisé, il peut même consulter l’hôtel des ventes en dernier recours. Choisissez la livraison **Par courrier** ou dans **Banque guilde**.

Un bot quitte le groupe pour travailler et revient à la fin de la commande, à son annulation ou à sa mort. Envoyez votre artisan avant d’avoir besoin de lui en donjon.

### ✨ Enchantement · Faites travailler votre enchanteur

Utilisez **`/fbp enchant`** pour choisir un bot et un enchantement. Déposez l’équipement dans la case **Ne sera pas échangé** de la fenêtre d’échange. Le bot utilise ses composants et l’objet vous appartient toujours.

**Désenchanter mes objets** vous rapporte les composants obtenus. **Réunir et désenchanter** réunit les pièces vertes ou meilleures inutilisables par tout le groupe. Vérifiez la liste avant de confirmer. L’enchanteur conserve les composants.

> [!WARNING]
> Le désenchantement détruit définitivement les objets sélectionnés.

### 🎣 Pêcher ici · Faites une pause au bord de l’eau

Placez-vous près d’un lieu de pêche et essayez **`/fbp fish 20`**. Les bots qui savent pêcher et possèdent une canne continuent jusqu’à l’objectif, votre départ, votre rappel ou la commande **Arrêter la pêche**.

### 🧥 Transmogrification · Donnez du style à votre équipe

Ouvrez **Mes bots → Transmo**, sélectionnez un emplacement et cherchez un nom d’objet. Ctrl-clic pour essayer le résultat sur votre personnage. Le bot conserve son apparence malgré les améliorations, sans changer ses caractéristiques. Le serveur peut l’autoriser séparément pour vos personnages joués comme bots tout en préservant leurs tenues.

<a name="doc-quick-reference"></a>
## Aide-mémoire

| Commande | Action |
| --- | --- |
| `/fbp` | Afficher ou masquer le panneau |
| `/fbp bots` | Ouvrir la fenêtre des bots |
| `/fbp mini` · `/fbp full` | Changer de disposition |
| `/fbp marks group` | Masquer les marques en solo |
| `/fbp settings` | Régler langue, échelle, visibilité et disposition |
| `/fbp help` | Afficher l’aide des commandes |

<details>
<summary><strong>Un ordre pose problème ?</strong></summary>

- **Un bot ne répond pas ?** Pour les actions **BOT**, ciblez d’abord votre bot dans le groupe. La plupart des ordres collectifs concernent vos bots du groupe ou du raid actuel.
- **Commande apparue dans le chat ?** La plupart des ordres passent discrètement par le canal de l’extension. Si le client place une commande dans le chat, appuyez sur Entrée pour l’envoyer.
- **Une page manque ?** Vérifiez la version PlayerbotV2 et les fonctions actives du serveur. Une nouvelle interface ne remplace pas un module serveur absent.

</details>

<a name="doc-guides-for-all-12-localizations"></a>
## Guides des 12 langues

Choisissez votre langue dans **Réglages** ou tapez `/fbp lang` suivi du code ci-dessous. Ces liens ouvrent les guides Stable. Votre archive contient ceux de votre version précise.

| Langue | Code | Langue | Code |
| --- | --- | --- | --- |
| [English (US)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-EN.txt) | `en` | [English (UK)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-EN-GB.txt) | `gb` |
| [Deutsch](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-DE.txt) | `de` | [Français](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-FR.txt) | `fr` |
| [Español](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ES.txt) | `es` | [Español (México)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ES-MX.txt) | `mx` |
| [Italiano](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-IT.txt) | `it` | [Português (Brasil)](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-PT-BR.txt) | `br` |
| [Русский](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-RU.txt) | `ru` | [한국어](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-KO.txt) | `ko` |
| [简体中文](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ZH-CN.txt) | `cn` | [繁體中文](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/GUIDE-ZH-TW.txt) | `tw` |

<a name="doc-version-history"></a>
## Historique des versions

Consultez le [journal des joueurs](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/ForeverBotsPanel/CHANGELOG.txt) pour les nouveautés ou [CHANGES.md](https://github.com/OxideGer/ForeverBotsPanel/blob/ForeverBotsPanel-stable/CHANGES.md) pour les détails techniques et les prérequis serveur.

- `ForeverBotsPanel-stable` → **Stable 2.12.0**

<a name="doc-copyright-and-license"></a>
## Droits d’auteur et licence

Copyright (C) 2026 Tempritscher (OxideGer)

Les parties adaptées de l’extension ForeverBots de Karrz (GPL-2.0) conservent leurs droits d’auteur respectifs, indiqués dans les fichiers sources.

Sous [licence publique générale GNU, version 2](../../LICENSE). Vous pouvez utiliser, modifier et partager cette extension. Si vous la diffusez, modifiée ou non, vous devez

- conserver les mentions de droits d’auteur et la licence,
- indiquer clairement vos modifications,
- fournir le code source complet sous la même licence.

Il est interdit de présenter ce code comme le vôtre ou de l’intégrer à un projet à code source fermé.

<!-- translated-from: 4e8da52604dfd0a5b441b953e3399fb3f05213672ad397d0393f8a4e1b77d4ea -->
