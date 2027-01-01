<div align="center">

# ForeverBots Panel

**Monte seu grupo. Comande as puxadas. Equipe-se para a próxima incursão.**

![ForeverBots Panel – Um líder de grupo coordena um tanque, um curandeiro e um mago em combate](../../assets/forever-bots-panel.png)

<!-- languages:start -->
🌐 [English](../../README.md) · [Deutsch](README.de.md) · [Русский](README.ru.md) · [Français](README.fr.md) · [Español](README.es.md)<br>
[Italiano](README.it.md) · **Português (Brasil)** · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
<!-- languages:end -->

**WoW Forever** · **ForeverCore / PlayerbotV2** · **12 idiomas e variantes regionais**

[**Baixar Stable 2.11.2**](https://github.com/OxideGer/ForeverBotsPanel/archive/refs/heads/ForeverBotsPanel-stable.zip) · [**📖 Wiki**](https://github.com/OxideGer/ForeverBotsPanel/wiki/PT-BR-Home) · [Instalação](#doc-installation) · [Conheça o painel](#doc-your-first-dungeon) · [Recursos beta](#doc-beta-features) · [Histórico de versões](../../CHANGES.md)

</div>

O tanque está pronto. O curandeiro ficou sem água. Um bot ainda precisa pegar a missão e a melhoria do seu guerreiro está na bolsa de outra pessoa.

O **ForeverBots Panel** é um addon de World of Warcraft que coloca o grupo inteiro ao seu alcance. Encontre a missão que falta, mande o curandeiro buscar suprimentos, entregue a peça melhor e deixe o tanque liderar a próxima puxada. Quando a luta começar, mantenha as ordens favoritas em uma barra compacta e o resto da tela livre.

<a name="doc-choose-your-version"></a>
## Escolha sua versão

| Onde você joga | Versão indicada |
| --- | --- |
| Pacote do inicializador do ForeverCore **0.1.42 a 0.1.45.2** | [**Stable 2.11.2**](https://github.com/OxideGer/ForeverBotsPanel/tree/ForeverBotsPanel-stable) · O painel 2.11.0 incluído no pacote com uma correção para solicitações que expiravam cedo demais. |
| Servidor de teste com as atualizações correspondentes do PlayerbotV2 | [**Dev 2.12.0-beta17**](https://github.com/OxideGer/ForeverBotsPanel/archive/refs/heads/ForeverBotsPanel-dev.zip) · Experimente o inventário de raide, encomendas de guilda, encantamento e mais. |

> [!IMPORTANT]
> **Este repositório abre na branch beta.** Para as versões do inicializador acima, use **Baixar Stable** no topo. O painel precisa de um servidor PlayerbotV2 compatível. Instalar o addon sozinho não ativa recursos do servidor.

<a name="doc-installation"></a>
## Instalação

1. Baixe a versão escolhida acima e extraia o ZIP.
2. Abra a pasta extraída. Copie a pasta **interna** `ForeverBotsPanel` para `Interface/AddOns` no jogo. Substitua a pasta anterior se estiver atualizando.
3. Confira se o arquivo está em `Interface/AddOns/ForeverBotsPanel/ForeverBotsPanel.toc`.
4. Inicie o jogo, ative **ForeverBots Panel** na lista de AddOns e digite **`/fbp`**.

O inicializador preserva um painel instalado mais recente que a versão do pacote.

<a name="doc-your-first-dungeon"></a>
## Sua primeira masmorra

### 👥 Monte uma equipe que vai querer chamar de volta

Abra **TIME → Recrutamento de bots** (`/fbp hire`) e escolha classe, função e equipamento. Traga um curandeiro para formar uma dupla, preencha as vagas restantes ou use **Raid pronta** para um grupo maior. Quando gostar da composição, use **Salvar** e recupere o grupo na próxima vez com **Chamar**.

Abra **TIME → Janela de bots** ou digite `/fbp bots`. Pesquise em **Meus bots** para conferir equipamento, bolsas, missões, opções de classe e especialização. Em **Alts**, traga um personagem disponível da sua conta como bot, respeitando os limites do servidor. Personagens que alguém já estiver jogando continuam sob controle dessa pessoa.

**Experimente antes de entrar na fila.** Use **Equipar melhorias** para aproveitar peças melhores nas bolsas dos bots. **Reequipar** sorteia o equipamento de novo, então guarde esse botão para quando realmente quiser um conjunto novo.

### 📜 Coloque todos na mesma missão

**Missões do grupo** compara seu registro com o progresso de cada bot. Veja quem ainda precisa pegar a missão antes de o grupo se afastar do responsável.

| 🟢 Concluída | 🟡 Em andamento | 🔴 Ausente |
| --- | --- | --- |
| Pronta para entregar | Ainda cumprindo objetivos | Missão ausente do registro deste bot |

Compartilhe ou aceite uma missão, use um item de missão ou entregue as concluídas. **Entregar todas** avisa quando alguém ainda tem objetivos. Em **EXTRAS**, use **BUSCAR MASMORRA** para escolher masmorra e função, preencher as funções ausentes e entrar na fila.

### ⚔️ Assuma a liderança ou deixe o tanque guiar

Deixe o tanque definir o ritmo com **TANQUE NA FRENTE**. Pause antes de um grupo complicado, posicione a equipe e retome quando estiver pronto. Prefere decidir cada puxada? Use **Pull volta** para atrair inimigos até o grupo e **Ignorar alvo** para deixar um inimigo específico em paz.

| Aba | O que fazer durante a incursão |
| --- | --- |
| **ORDENS** | Alterne entre defensivo, agressivo e passivo. Chame todos com **Venha**, mantenha posição, recue, reagrupe ou libere o espírito após uma derrota total. |
| **GRUPO** | Escolha formação, espaçamento e distância de acompanhamento. Use **POSIÇÕES** para posicionar funções selecionadas aos seus pés ou no alvo. Os bots voltam aos lugares após a luta. |
| **TANQUES** | Atribua tanque principal, ícones e tarefas de controle de grupo. Permita tipos individuais de controle e defina **táticas de chefe** como **Adds antes**, **Chefe antes**, **Sem AoE** ou **Tankar aqui** em encontros compatíveis. |
| **BOT** | Selecione um bot do grupo para ajustar interrupções, dano em área, foco de cura, mascote, furtividade ou coleta sem mudar o restante do grupo. |
| **EXTRAS** | Gerencie saque, repare equipamentos, venda sucata ou mande um bot próximo interagir com altar, braseiro, alavanca ou orbe. |
| **TIME** | Chame bots salvos, preencha uma função ou abra a janela de bots para conferir um personagem. |

### ⭐ Tenha as melhores ordens à mão

Digite **`/fbp mini`** e clique com o botão direito em uma ordem para fixá-la. Comece com **Pull volta**, **Manter**, **Venha** e **Continuar**. Guarde até **12 favoritos** e encontre o restante em cinco menus de combate, movimento, táticas, missões e equipe.

- **Clique com Shift no botão do minimapa** para alternar entre painel completo e minibarra. Clique com o botão direito para abrir as configurações.
- **Clique com o botão direito na alça da minibarra** para alternar entre horizontal e vertical. Ajuste a escala e trave o painel conforme sua interface.
- **Marque o alvo** com um dos oito ícones de raide. Em raides, só o líder e os assistentes podem marcar.
- **Configure os atalhos** em *Teclas de atalho → AddOns → ForeverBots Panel*. Passe o mouse nos botões para obter ajuda e, quando disponível, o comando exato.

<a name="doc-between-runs"></a>
## Entre incursões

As ferramentas a seguir usam **ForeverBots Remote**. Seu servidor precisa ter suporte. Você pode gerenciar bots da sua conta enquanto estiverem conectados como bots. Bots salvos offline só permitem consulta.

### 🎒 Encontre a melhoria escondida nas bolsas

Ordene **Equipamento** por nível de item para identificar quem precisa de ajuda ou por durabilidade para ver quem precisa de um ferreiro. Selecione um bot para abrir as bolsas ao lado da lista.

Em **Inventário**, pesquise **Bolsas**, **EQUIPADO**, **Banco** e **Chaves**. Compare um item com a peça equipada, divida uma pilha, troque espaços ou equipe uma melhoria. Use **Dar** para negociar com seu personagem ou outro bot do grupo. Para transferências bancárias, o bot deve estar perto de um banqueiro.

### 🔨 Transforme materiais espalhados em equipamento pronto

Na Stable, abra **Profissões**, escolha um artesão e filtre por **Criável agora**. Selecione receita e quantidade, depois clique em um reagente para descobrir qual bot o tem. **Planejar** mostra faltas e possíveis fornecedores. Use **Dar** para entregar materiais e depois **Criar** para iniciar o trabalho.

Na beta, a lista de receitas fica em **Pedidos → Receitas**.

### 🏕️ Acampe e prepare a próxima aventura

| Aba do acampamento | O que acontece |
| --- | --- |
| **Gerenciar acampamento** | Veja quem pode montar cada estrutura, a que distância está e quais reagentes faltam. Fique no lugar desejado e escolha **Montar aqui**. |
| **Suprimentos** | Escolha estruturas, conjuntos e reservas. Defina limites de gastos e pilhas e confira fontes e preços. **Comprar + Coletar** permite coletar recursos próximos no caminho até os comerciantes. |
| **Aventura** | Confira reparos, comida, bebidas, poções de cura, poções de mana, bandagens, espaço nas bolsas, ferramentas e suprimentos de acampamento do grupo. |

**Preparar aventura** envia bots com avisos amarelos aos reparadores e comerciantes do mapa atual e os traz de volta. Verde indica que estão prontos. Vermelho mostra onde você precisa intervir.

<a name="doc-beta-features"></a>
## Recursos beta

**Disponíveis na Dev com módulos e configurações de servidor compatíveis.** Alguns recursos ainda estão em teste no jogo. O administrador controla a disponibilidade. Controles sem suporte podem ficar ocultos, desativados ou exibir uma explicação.

### 💰 Inventário de raide · Confira todo o saque

Abra **Inventário de raide** após uma incursão para ver o que seus bots do grupo ou raide carregam, incluindo personagens alternativos como bots. Passe o mouse sobre uma pilha para conferir o dono e o que o servidor reserva para ele.

- Escolha até **32 tipos de item** e confira quantidades, destinatários e custos antes de confirmar troca, envio pelo correio ou venda a um comerciante.
- **Distribuir equipamento** entrega peças excedentes ao bot com pior equipamento entre os que podem usá-las. **Compartilhar itens de missão** repassa itens de missão excedentes aos bots que ainda precisam deles. Ambos ignoram seus personagens alternativos.
- **Banco guilda** deposita os itens selecionados por meio de bots da guilda perto de um cofre. A guilda precisa de uma aba no banco e o bot precisa de permissão.

Na próxima puxada, ative **Saquear já**. Fora de combate, os bots saqueiam corpos próximos conforme as regras do grupo. Execute uma vez ou mantenha ativo após cada luta.

### 📦 Encomendas de guilda · Da receita à caixa de correio

Abra **`/fbp orders`**, escolha um bot da guilda ou grupo e arraste um item para a encomenda ou pesquise pelo nome. Explore por profissão e grau, confira a perícia exigida e veja o que o bot sabe fabricar.

Encomende um item pronto e acompanhe em **Registro** a coleta, caça, compra de materiais e fabricação de componentes. Com a obtenção completa ativa, até a casa de leilões pode ser consultada em último caso. Escolha entrega **Por correio** ou no **Banco guilda**.

Um bot do grupo sai para trabalhar e volta quando conclui, você cancela ou ele morre. Envie o artesão antes de precisar dele na masmorra.

### ✨ Encantamento · Dê trabalho ao encantador

Use **`/fbp enchant`** para selecionar um bot e um encantamento. Ponha o equipamento no espaço **Não será trocado** da janela de troca. O bot usa os próprios materiais e o item continua seu.

**Desencantar meus itens** devolve os materiais resultantes a você. **Juntar e desencantar** reúne itens verdes ou melhores que ninguém do grupo pode usar. Confira a lista antes de confirmar. O encantador fica com os materiais.

> [!WARNING]
> Desencantar destrói permanentemente os itens selecionados.

### 🎣 Pescar aqui · Uma pausa à beira da água

Fique em um ponto de pesca e tente **`/fbp fish 20`**. Bots com Pesca e vara lançam a linha até atingir a meta, você se afastar, chamá-los de volta ou escolher **Parar de pescar**.

### 🧥 Transmogrificação · Um visual marcante para a equipe

Abra **Meus bots → Transmog**, escolha um espaço e pesquise pelo nome do item. Clique com Ctrl para experimentar no seu personagem. O bot mantém o visual ao trocar de equipamento, sem alterar os atributos pela aparência. O servidor pode autorizar isso separadamente para personagens alternativos como bots, preservando suas roupas originais.

<a name="doc-quick-reference"></a>
## Referência rápida

| Comando | Ação |
| --- | --- |
| `/fbp` | Mostrar ou ocultar o painel |
| `/fbp bots` | Abrir a janela de bots |
| `/fbp mini` · `/fbp full` | Alternar layouts |
| `/fbp marks group` | Ocultar a barra de marcas quando estiver sozinho |
| `/fbp settings` | Ajustar idioma, escala, visibilidade e layout |
| `/fbp help` | Mostrar ajuda dos comandos |

<details>
<summary><strong>Problemas com uma ordem?</strong></summary>

- **Um bot não responde?** Para ações de **BOT**, selecione primeiro seu bot no grupo. A maioria das ordens de grupo afeta seus bots no grupo ou raide atual.
- **Apareceu um comando no bate-papo?** A maioria das ordens usa discretamente o canal do addon. Se o cliente colocar um comando na caixa de bate-papo, pressione Enter para enviá-lo.
- **Faltou uma página?** Confira a versão do PlayerbotV2 e os recursos ativos no servidor. Um painel mais novo não fornece módulos de servidor ausentes.

</details>

<a name="doc-guides-for-all-12-localizations"></a>
## Guias para os 12 idiomas e variantes

Escolha o idioma em **Configurações** ou digite `/fbp lang` seguido do código abaixo. Estes links abrem os guias da Dev. O download inclui os guias da versão exata.

| Idioma | Código | Idioma | Código |
| --- | --- | --- | --- |
| [English (US)](../../ForeverBotsPanel/GUIDE-EN.txt) | `en` | [English (UK)](../../ForeverBotsPanel/GUIDE-EN-GB.txt) | `gb` |
| [Deutsch](../../ForeverBotsPanel/GUIDE-DE.txt) | `de` | [Français](../../ForeverBotsPanel/GUIDE-FR.txt) | `fr` |
| [Español](../../ForeverBotsPanel/GUIDE-ES.txt) | `es` | [Español (México)](../../ForeverBotsPanel/GUIDE-ES-MX.txt) | `mx` |
| [Italiano](../../ForeverBotsPanel/GUIDE-IT.txt) | `it` | [Português (Brasil)](../../ForeverBotsPanel/GUIDE-PT-BR.txt) | `br` |
| [Русский](../../ForeverBotsPanel/GUIDE-RU.txt) | `ru` | [한국어](../../ForeverBotsPanel/GUIDE-KO.txt) | `ko` |
| [简体中文](../../ForeverBotsPanel/GUIDE-ZH-CN.txt) | `cn` | [繁體中文](../../ForeverBotsPanel/GUIDE-ZH-TW.txt) | `tw` |

<a name="doc-version-history"></a>
## Histórico de versões

Leia o [histórico para jogadores](../../ForeverBotsPanel/CHANGELOG.txt) para os destaques ou [CHANGES.md](../../CHANGES.md) para detalhes técnicos e requisitos de servidor.

<details>
<summary><strong>Branches e versões arquivadas</strong></summary>

O desenvolvimento acontece no módulo do servidor. Novas versões do painel são copiadas para cá.

- `ForeverBotsPanel-dev` acompanha a beta mais recente.
- `ForeverBotsPanel-stable` acompanha a versão do inicializador com correções.
- `ForeverBotsPanel-beta/<version>` preserva versões individuais. As versões 2.12.0-beta2, 2.12.0-beta3 e a maioria das anteriores à 2.11.0 não foram arquivadas.

</details>

<a name="doc-copyright-and-license"></a>
## Direitos autorais e licença

Copyright (C) 2026 Tempritscher (OxideGer)

Algumas partes vêm do addon ForeverBots de Karrz (GPL-2.0) e mantêm os respectivos direitos autorais. Os arquivos-fonte identificam essas partes.

Licenciado sob a [Licença Pública Geral GNU, versão 2](../../LICENSE). Você pode usar, alterar e compartilhar este addon. Ao compartilhá-lo, com ou sem modificações, siga estas condições.

- Mantenha os avisos de direitos autorais e a licença.
- Indique claramente o que mudou.
- Disponibilize o código-fonte completo sob a mesma licença.

Não é permitido apresentar este código como seu nem incorporá-lo a um projeto de código fechado.

<!-- translated-from: 23b0fcf6e7f3aba23abf91908891bfad6e597feb531f5f98db627bd5b09ba514 -->
