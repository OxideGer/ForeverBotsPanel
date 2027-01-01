<div align="center">

# ForeverBots Panel

**Forma tu grupo. Dirige los combates. Equípate para la próxima salida.**

![ForeverBots Panel – Un líder de grupo dirige a un tanque, un sanador y un mago en combate](../../assets/forever-bots-panel.png)

<!-- languages:start -->
🌐 [English](../../README.md) · [Deutsch](README.de.md) · [Русский](README.ru.md) · [Français](README.fr.md) · **Español**<br>
[Italiano](README.it.md) · [Português (Brasil)](README.pt-BR.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md)
<!-- languages:end -->

**WoW Forever** · **ForeverCore / PlayerbotV2** · **12 localizaciones**

[**Descarga Stable 2.11.2**](https://github.com/OxideGer/ForeverBotsPanel/archive/refs/heads/ForeverBotsPanel-stable.zip) · [**📖 Wiki**](https://github.com/OxideGer/ForeverBotsPanel/wiki/ES-Home) · [Instalación](#doc-installation) · [Explora el panel](#doc-your-first-dungeon) · [Funciones beta](#doc-beta-features) · [Historial de versiones](../../CHANGES.md)

</div>

El tanque está listo. El sanador se ha quedado sin agua. A un bot aún le falta la misión y la mejora para tu guerrero está en las bolsas de otro.

**ForeverBots Panel** es un addon de World of Warcraft que pone a todo el grupo a tu alcance. Encuentra la misión pendiente, manda al sanador a por suministros, entrega la mejora y deja que el tanque inicie el próximo combate. Cuando empiece la lucha, conserva tus órdenes favoritas en una barra compacta y deja libre el resto de la pantalla.

<a name="doc-choose-your-version"></a>
## Elige tu versión

| Si juegas en… | Descarga esta versión |
| --- | --- |
| Paquete del launcher de ForeverCore **de 0.1.42 a 0.1.45.2** | [**Stable 2.11.2**](https://github.com/OxideGer/ForeverBotsPanel/tree/ForeverBotsPanel-stable) · El panel 2.11.0 del paquete con una corrección para las solicitudes que caducaban antes de tiempo. |
| Servidor de pruebas con las actualizaciones correspondientes de PlayerbotV2 | [**Dev 2.12.0-beta17**](https://github.com/OxideGer/ForeverBotsPanel/archive/refs/heads/ForeverBotsPanel-dev.zip) · Prueba Inventario de banda, Pedidos de hermandad, Encantamiento y mucho más. |

> [!IMPORTANT]
> **Este repositorio se abre en la rama beta.** Para las versiones del launcher anteriores, usa **Descarga Stable** en la parte superior. El panel necesita un servidor PlayerbotV2 compatible. Instalar el addon por sí solo no activa funciones del servidor.

<a name="doc-installation"></a>
## Instalación

1. Descarga tu versión arriba y extrae el ZIP.
2. Abre la carpeta extraída. Copia la carpeta **interior** `ForeverBotsPanel` en el directorio `Interface/AddOns` del juego. Si actualizas, sustituye la carpeta anterior del addon.
3. Comprueba que el archivo esté en `Interface/AddOns/ForeverBotsPanel/ForeverBotsPanel.toc`.
4. Inicia el juego, activa **ForeverBots Panel** en la lista de accesorios y escribe **`/fbp`**.

El launcher conserva el panel instalado si es más reciente que el incluido en el paquete.

<a name="doc-your-first-dungeon"></a>
## Tu primera mazmorra

### 👥 Crea un grupo que quieras volver a reunir

Abre **Equipo → Reclutamiento de bots** (`/fbp hire`) y elige clase, rol y equipo. Incorpora un sanador para jugar en pareja, completa los huecos del grupo o usa **Banda lista** para grupos más grandes. Cuando encuentres una composición que te guste, pulsa **Guardar** y recupérala la próxima vez con **Llamar**.

Abre **Equipo → Ventana de bots** o escribe `/fbp bots`. Busca en **Mis bots** para examinar el equipo, las bolsas, las misiones, las opciones de clase y la especialización de un personaje. En **Alters** puedes llevar como bot a un personaje disponible de tu cuenta, según los límites del servidor. Quien ya esté jugando con un personaje conserva su control.

**Prueba esto antes de entrar en cola:** elige **Equipar mejoras** para aprovechar los objetos mejores que lleven los bots en sus bolsas. **Re-equipar** vuelve a sortear el equipo, así que reserva ese botón para cuando realmente quieras un conjunto nuevo.

### 📜 Pon a todos en la misma misión

**Misiones de grupo** compara tu registro con el progreso de cada bot. Verás a quién le falta la misión antes de alejarte del PNJ que la ofrece.

| 🟢 Completada | 🟡 En curso | 🔴 Ausente |
| --- | --- | --- |
| Lista para entregar | Aún quedan objetivos | La misión no figura en el registro del bot |

Comparte o acepta una misión, usa un objeto de misión o entrega las completadas. **Entregar todas** te avisa si alguien tiene tareas pendientes. En **Extras**, usa **Buscar mazmorra** para elegir mazmorra y rol, cubrir los roles que falten y entrar en cola.

### ⚔️ Toma el mando o déjaselo al tanque

Deja que el tanque marque el ritmo con **Tanque guía**. Haz una pausa antes de un grupo difícil, coloca a los bots y continúa cuando estés listo. ¿Prefieres dirigir cada combate? Usa **Pull atrás** para atraer a los enemigos hacia el grupo e **Ignorar objetivo** para dejar en paz a un enemigo concreto.

| Pestaña | Qué puedes hacer durante la mazmorra |
| --- | --- |
| **Órdenes** | Alterna entre Defensiva, Agresiva y Pasiva. Llama a todos con **A mí**, mantén la posición, retírate, reúne al grupo o libera el espíritu tras una derrota total. |
| **Grupo** | Elige formación, espaciado y distancia de seguimiento. Con **Posiciones** sitúa a los roles elegidos a tus pies o junto al objetivo. Los bots vuelven a su sitio tras luchar. |
| **Tanques** | Asigna el tanque principal, las marcas de banda y las tareas de control. Permite distintos tipos de CC y establece **Tácticas de jefe** como **Adds antes**, **Jefe antes**, **Sin AoE** o **Tanque aquí** en encuentros compatibles. |
| **Bot** | Selecciona a uno de tus bots para ajustar interrupciones, área, prioridad de sanación, comportamiento de la mascota, sigilo o recolección sin cambiar al resto del grupo. |
| **Extras** | Gestiona el botín, repara equipo, vende chatarra o envía a un bot cercano a interactuar con un altar, brasero, palanca u orbe. |
| **Equipo** | Llama a bots guardados, cubre un rol vacante o abre la ventana de bots para revisar a un personaje. |

### ⭐ Ten tus mejores órdenes al alcance de los dedos

Escribe **`/fbp mini`** y haz clic derecho en una orden para fijarla. Empieza con **Pull atrás**, **Mantener**, **A mí** y **Continuar**. Puedes guardar hasta **12 favoritos** y acceder al resto desde cinco menús de combate, movimiento, tácticas, misiones y gestión del equipo.

- **Mayús + clic en el botón del minimapa** alterna entre el panel completo y la minibarra. Haz clic derecho para abrir los ajustes.
- **Haz clic derecho en el asa de la minibarra** para alternar entre horizontal y vertical. Ajusta la escala y bloquea el panel donde mejor encaje.
- **Marca a tu objetivo** con uno de los ocho iconos de banda. En una banda solo el líder y los ayudantes pueden marcar.
- **Asigna teclas** en *Asignación de teclas → Accesorios → ForeverBots Panel*. Pasa el ratón sobre un botón para ver la ayuda y, cuando esté disponible, el comando exacto.

<a name="doc-between-runs"></a>
## Entre mazmorras

Las herramientas siguientes usan **ForeverBots Remote**. Tu servidor debe admitirlo. Puedes gestionar a los bots de tu cuenta mientras estén conectados como bots. Los bots guardados sin conexión son de solo lectura.

### 🎒 Encuentra la mejora escondida en las bolsas

Ordena **Equipo** por nivel de objeto para detectar a quien necesita ayuda o por durabilidad para ver quién necesita un herrero. Selecciona un bot para abrir sus bolsas junto a la plantilla.

En **Inventario** busca en **Bolsas**, **Equipado**, **Banco** y **Llaves**. Compara un objeto con la pieza equipada, divide una pila, intercambia huecos o equipa una mejora. Usa **Dar** para comerciar con tu personaje u otro bot del grupo. Para operar con el banco, el bot debe estar cerca de un banquero.

### 🔨 Convierte los materiales dispersos en equipo

En Stable abre **Profesiones**, elige a un artesano y filtra por **Se puede crear ahora**. Selecciona receta y cantidad y pulsa un componente para averiguar quién lo tiene. **Planificar** muestra lo que falta y posibles proveedores. Usa **Dar** para pasar los materiales y después **Crear** para comenzar.

En la beta la lista de recetas está en **Pedidos de hermandad → Recetas**.

### 🏕️ Monta el campamento y prepara la próxima aventura

| Pestaña del campamento | Qué ocurre |
| --- | --- |
| **Gestión del campamento** | Consulta quién puede colocar cada elemento, a qué distancia está y qué componentes le faltan. Sitúate donde quieras colocarlo y elige **Colocar aquí**. |
| **Suministros** | Elige elementos, conjuntos y reservas. Fija límites de gasto y pilas, luego revisa fuentes y precios. **Comprar + Recolectar** permite a los bots recoger recursos cercanos de camino a los vendedores. |
| **Aventura** | Revisa reparaciones, comida, bebida, pociones de sanación y maná, vendas, espacio en las bolsas, herramientas y suministros del campamento de todo el grupo. |

**Preparar la aventura** envía a los bots con avisos amarillos a reparadores y vendedores del mapa actual y los trae de vuelta. El verde indica que están listos. El rojo indica dónde debes intervenir.

<a name="doc-beta-features"></a>
## Funciones beta

**Disponibles en Dev con los módulos y ajustes correspondientes del servidor.** Algunas funciones siguen en pruebas dentro del juego. El administrador decide cuáles están disponibles. Los controles no compatibles pueden ocultarse, aparecer desactivados o mostrar una explicación.

### 💰 Inventario de banda · Todo el botín de un vistazo

Abre **Inventario de banda** al terminar la mazmorra para ver qué llevan tus propios bots del grupo o banda, incluidos tus alters como bots. Pasa el ratón sobre una pila para ver quién la tiene y qué reserva el servidor para ese personaje.

- Elige hasta **32 tipos de objeto** y revisa cantidades, destinatarios y costes antes de confirmar un intercambio, envío por correo o venta.
- **Repartir equipo** entrega cada pieza sobrante al bot peor equipado que pueda usarla. **Compartir objetos de misión** pasa los excedentes a bots que aún están con la misión. Ambas acciones excluyen a tus alters.
- **Banco de hermandad** deposita los objetos elegidos mediante bots de hermandad cercanos a una cámara. Hace falta una pestaña del banco y el bot debe tener permiso para usarla.

Para el próximo combate activa **Ir a despojar**. Cuando el grupo salga de combate, los bots despojarán cadáveres cercanos según las reglas de botín del grupo. Puedes ejecutarlo una vez o dejarlo activo después de cada combate.

### 📦 Pedidos de hermandad · Sigue un objeto desde la receta hasta el buzón

Abre **`/fbp orders`**, elige un bot de tu hermandad o grupo y arrastra un objeto al pedido o búscalo por nombre. Explora por profesión y rango, comprueba la habilidad necesaria y mira qué sabe fabricar el bot seleccionado.

Encarga un producto terminado y sigue el **Registro de pedidos** mientras el bot recolecta, caza, compra materiales o fabrica componentes. Con el aprovisionamiento completo puede incluso consultar la casa de subastas como último recurso. Elige la entrega **Por correo** o al **Banco de hermandad**.

Un bot del grupo se marcha mientras trabaja y regresa al terminar el pedido, al cancelarlo o si muere. Envía al artesano antes de necesitarlo en la mazmorra.

### ✨ Encantamiento · Pon a trabajar a tu encantador

Usa **`/fbp enchant`** para elegir un bot y un encantamiento. Coloca el equipo en la casilla **No se intercambiará** de la ventana de comercio. El bot usa sus materiales y el objeto sigue siendo tuyo.

**Desencantar mis objetos** te devuelve los materiales obtenidos. **Recoger y desencantar** reúne los objetos verdes o mejores del grupo que nadie puede usar. Revisa la lista antes de confirmar. El encantador conserva los materiales obtenidos.

> [!WARNING]
> Desencantar destruye los objetos seleccionados de forma permanente.

### 🎣 Pescar aquí · Descansa junto al agua

Sitúate en un punto de pesca y prueba **`/fbp fish 20`**. Los bots con Pesca y una caña pescan hasta alcanzar el objetivo, hasta que te alejes, los llames o elijas **Dejar de pescar**.

### 🧥 Transfiguración · Dale al equipo un estilo propio

Abre **Mis bots → Transfiguración**, elige una ranura y busca por nombre de objeto. Haz Ctrl + clic en un resultado para probártelo. El bot conserva el aspecto al mejorar el equipo sin que la apariencia afecte a sus estadísticas. El servidor puede permitirlo por separado para alters usados como bots y conservar sus atuendos originales.

<a name="doc-quick-reference"></a>
## Referencia rápida

| Comando | Acción |
| --- | --- |
| `/fbp` | Muestra u oculta el panel |
| `/fbp bots` | Abre la ventana de bots |
| `/fbp mini` · `/fbp full` | Cambia la distribución |
| `/fbp marks group` | Oculta la barra de marcas cuando juegas solo |
| `/fbp settings` | Ajusta idioma, escala, visibilidad y distribución |
| `/fbp help` | Muestra la ayuda de comandos |

<details>
<summary><strong>¿Problemas con una orden?</strong></summary>

- **¿Un bot no responde?** Para las acciones de **Bot**, selecciona primero a tu propio bot dentro del grupo. La mayoría de órdenes de grupo afectan a tus bots del grupo o banda actual.
- **¿Ha aparecido un comando en el chat?** La mayoría de órdenes viajan en silencio por el canal del addon. Si el cliente coloca un comando en el cuadro de chat, pulsa Intro para enviarlo.
- **¿Falta una página?** Comprueba la versión de PlayerbotV2 y las funciones habilitadas en tu servidor. Un panel más reciente no puede aportar un módulo de servidor ausente.

</details>

<a name="doc-guides-for-all-12-localizations"></a>
## Guías para las 12 localizaciones

Elige tu idioma en **Ajustes** o escribe `/fbp lang` seguido del código correspondiente. Estos enlaces abren las guías de Dev. La descarga incluye las guías de tu versión exacta.

| Idioma | Código | Idioma | Código |
| --- | --- | --- | --- |
| [English (US)](../../ForeverBotsPanel/GUIDE-EN.txt) | `en` | [English (UK)](../../ForeverBotsPanel/GUIDE-EN-GB.txt) | `gb` |
| [Deutsch](../../ForeverBotsPanel/GUIDE-DE.txt) | `de` | [Français](../../ForeverBotsPanel/GUIDE-FR.txt) | `fr` |
| [Español](../../ForeverBotsPanel/GUIDE-ES.txt) | `es` | [Español (México)](../../ForeverBotsPanel/GUIDE-ES-MX.txt) | `mx` |
| [Italiano](../../ForeverBotsPanel/GUIDE-IT.txt) | `it` | [Português (Brasil)](../../ForeverBotsPanel/GUIDE-PT-BR.txt) | `br` |
| [Русский](../../ForeverBotsPanel/GUIDE-RU.txt) | `ru` | [한국어](../../ForeverBotsPanel/GUIDE-KO.txt) | `ko` |
| [简体中文](../../ForeverBotsPanel/GUIDE-ZH-CN.txt) | `cn` | [繁體中文](../../ForeverBotsPanel/GUIDE-ZH-TW.txt) | `tw` |

<a name="doc-version-history"></a>
## Historial de versiones

Lee el [registro de cambios para jugadores](../../ForeverBotsPanel/CHANGELOG.txt) para conocer las novedades o [CHANGES.md](../../CHANGES.md) para consultar los detalles técnicos y requisitos del servidor.

<details>
<summary><strong>Ramas y versiones archivadas</strong></summary>

El desarrollo se realiza en el módulo del servidor. Las nuevas versiones del panel se copian aquí.

- `ForeverBotsPanel-dev` sigue la beta más reciente.
- `ForeverBotsPanel-stable` sigue la versión del launcher con sus correcciones.
- `ForeverBotsPanel-beta/<version>` conserva versiones individuales. No se archivaron 2.12.0-beta2, 2.12.0-beta3 ni la mayoría de versiones anteriores a 2.11.0.

</details>

<a name="doc-copyright-and-license"></a>
## Derechos de autor y licencia

Copyright (C) 2026 Tempritscher (OxideGer)

Algunas partes proceden del addon ForeverBots de Karrz (GPL-2.0) y conservan sus propios derechos de autor, indicados en los archivos fuente.

Distribuido bajo la [Licencia Pública General de GNU, versión 2](../../LICENSE). Puedes usar, modificar y compartir este addon. Si lo distribuyes, con o sin cambios, debes cumplir estas condiciones.

- Conserva los avisos de derechos de autor y la licencia.
- Indica claramente qué has cambiado.
- Facilita el código fuente completo bajo la misma licencia.

No está permitido presentar este código como propio ni integrarlo en un proyecto de código cerrado.

<!-- translated-from: 23b0fcf6e7f3aba23abf91908891bfad6e597feb531f5f98db627bd5b09ba514 -->
