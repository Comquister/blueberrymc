# Levar um gancho ao WebAssembly

1. Declare a função ou o evento na interface WIT em `crates/pumpkin-plugin-wit`.
2. Converta o evento do servidor em `crates/pumpkin-wasm-host/src/events`.
3. Exponha na API do plugin em `crates/pumpkin-plugin-api`.
4. Teste: os testes de componente WASM precisam do alvo `wasm32-wasip3` (`rustup target add wasm32-wasip3`).

A lista do que falta está na [issue #1](https://github.com/Comquister/blueberrymc/issues/1). Um ponto importante: muitas funções do WIT são `async`, o que força plugins a reescreverem código síncrono.

## Chamadas síncronas

No SDK de Rust, as funções que só leem ou escrevem estado (itens, inventários, menus, barras de chefe, receitas, pacotes para um jogador) são funções comuns, sem `.await`. O WIT continua a declará-las como `async func`; a lista é a opção `sync:` de `wit_bindgen::generate!` em `crates/pumpkin-plugin-api/src/lib.rs`.

As funções que podem chamar um plugin de volta antes de retornar (teleporte, dano, colocar blocos, executar comandos, IPC e parecidas) continuam `async`. Um plugin parado numa chamada síncrona não pode ser chamado de novo, então se esse retorno fosse do mesmo plugin o servidor travaria. Pelo mesmo motivo, não acrescente uma função dessas à lista. O mesmo vale para `has_permission` num plugin que trata o próprio evento de checagem de permissão: ele não deve chamá-la no `on_load` nem nesse tratador.

Algumas funções comuns no WIT também causam um evento, como `apply-knockback`, `open-sign-editor`, `set-server-links` e `remove-block-entity` (que fecha os menus abertos do bloco). O evento chega aos ouvintes de todos os outros plugins, mas não ao do plugin que fez a chamada: ele não pode rodar até a chamada voltar. O log avisa uma vez por ouvinte.

## Plugins Blueberry

Um plugin se declara Blueberry usando `register_blueberry_plugin!` (crate `blueberry-plugin-api`) no lugar de `register_plugin!`. A macro exporta `blueberry:plugin/metadata`, e é só isso que o identifica: o `/plugins` lista os plugins Blueberry e os Pumpkin em grupos separados. O arquivo pode terminar em `.wasm` ou em `.bbmc`; os dois carregam da mesma forma, e `.bbmc` serve apenas para quem organiza os arquivos.

Hoje só carregam os plugins Pumpkin compilados com o SDK deste repositório. Um plugin compilado com o SDK oficial é recusado, porque as extensões do Blueberry alteraram o pacote `pumpkin:plugin`.

## O que só um cliente vê

A interface `client-view` mostra entidades virtuais (displays, interactions, item frames e afins) e estados falsos aos jogadores Java que você listar, sem mudar nada no servidor. O host codifica os pacotes, então o plugin nunca lida com índices de metadado. Nada é reenviado sozinho: quando o jogador entra, troca de mundo ou volta a ficar perto, envie de novo. Jogadores Bedrock são ignorados.

## Outras adições

- `server.may-use` com `player-use-check-event`: o par de `may-build` para abrir e clicar.
- `server.may-damage` com `player-damage-check-event` (registrado pelo nome): se um jogador pode ferir uma entidade, antes de um efeito, um empurrão ou um fogo que não é golpe. Entre jogadores o servidor responde primeiro, por `[pvp]`, a regra de jogo `pvp` e o fogo amigo do time.
- `living-entity.damage-by`: o `damage` com autor. Dispara o `entity-damage-by-entity-event`, dá o crédito da morte (a quem atirou, quando o autor é um projétil) e segue as mesmas regras entre jogadores.
- `entity.get-arrow-data` e `set-arrow-data`: dano base, nível de perfuração, quem pode pegar e se é crítica, para uma flecha que já está no mundo.
- `server.send-system-message-to`: uma mensagem para vários jogadores, codificada uma vez.
- `world.set-placed-by-player`: marca um bloco como posto por jogador (a pedra de um gerador).
- `context.register-packet-handler` (`register_packet_event_handler` no SDK): `packet-received-event` só para os pacotes Java nomeados, filtrados pelo host.
- `natural-monster-spawn-event`: cancelável, impede monstros naturais num lugar. `world.wake-redstone`: o redstone de um chunk relê o sinal depois que o `redstone-signal-event` o segurou.
- `i18n.add-item-text-components`: textos de item como componentes com estilo, com `%s` dentro de qualquer trecho.
- `java-player.show-dialog-with-layout`: colunas de botões, largura do texto e botão de saída separado. Diálogos de plugins agora chegam ao cliente (o `show-dialog` nunca os enviava). Os campos têm as chaves `input0`, `input1`, na ordem.
- `client-view.show-advancements` / `hide-advancements`: avanços que só alguns jogadores veem. `client-override.invisible`: esconde o próprio corpo do jogador, para uma cama só do cliente. `java-player.reset-flying-time`: para telas que seguram o jogador no ar. O modo de chat do cliente está em `get-settings`, e um horário só do cliente é `set-player-time`.
- `player.set-spawn-rules`: spawn natural em volta de um jogador. `player.open-crafting-table`: bancada sem bloco. `player-spawn-location-event` leva `target-world` e `rotation`.
- `player.get-profile-property` / `set-profile-properties` (os outros veem a troca) e `item-stack.set-profile` para cabeças de jogador.
- `server.get-offline-inventory` / `set-offline-inventory`: inventário, armadura, mão secundária e baú do fim de quem não está no servidor, pelo UUID. Gravar exige a `revision` lida; se o jogador entrou ou os itens mudaram, nada é gravado. Para quem está online, o evento `player-inventory-change` diz quais slots mudaram a cada tick.
- `block-redstone-event` também dispara quando repetidor, comparador, observador e tocha ligam ou desligam; cancelar mantém o estado. Pistões já têm o evento de extensão próprio.
- `block-place-event` leva `item` e `hand`, e o plugin pode definir `block-entity-nbt` para o bloco novo.
- `container-block-entity.replace-stack` e `take-stack`: mudam um slot em um passo só, sem um funil ou jogador no meio.
- `player.save-data`: grava o arquivo do jogador na hora. `player.can-see-entity`: se o servidor mostra a entidade a esse jogador.
- `server.set-custom-payload-limit`: permite mensagens de plugin maiores que 32767 bytes em um canal (até 1 MiB).
- Desempenho: `server.set-generation-limit`, `set-idle-chunk-compression`, `get-plugin-load-times`, `set-slow-task-threshold` / `take-slow-tasks`, e `entity.get-armor-stand-marker`.
- `server.clear-on-next-start` (permissão `server.reset-files`): apaga arquivos do servidor no próximo início, antes de os mundos serem lidos.
- `server.move-on-next-start` (mesma permissão): move arquivos do servidor no próximo início, todos ou nenhum, mesmo se o servidor cair no meio; `get-last-moves` diz como terminou. Com `server.read-files`, o plugin lê a pasta inteira do servidor em `server/`, inclusive senhas da configuração.
- Edição em massa: `world.get-chunk-section`, `set-block-states`, `set-block-states-known-shape`, `set-biome-raw-id`, `server.get-biome-names`, `entity.to-nbt` e `world.spawn-entity-from-nbt`.
- Sockets em segundo plano: `server.listen-udp` / `listen-tcp` (no SDK, `sockets::listen_udp` e `listen_tcp`) abrem uma porta que o servidor lê pelo plugin. Quando chega algo, o handler roda na hora, fora do tick, e usa `socket-events`, `socket-send` e `socket-close`. Exige `network.udp` ou `network.tcp`; com `loopback_only` só escuta em 127.0.0.1.
- Programas ao lado do servidor, como um túnel: `server.start-program` (no SDK, `programs::start`) inicia um que o dono liberou para o plugin no `blueberry.yml` (veja [Diferenças](Differences.md#programas-que-um-plugin-pode-iniciar)). O handler roda quando ele escreve uma linha ou termina, e usa `program-events`; `stop-program` o encerra, assim como descarregar o plugin ou parar o servidor. Exige `server.run-programs`. Segredos vão em `environment`, não em `arguments`.
- `server.reserve-note-block-states`: estados de bloco musical que passam a ser de blocos customizados e ficam inertes. `server.set-join-resource-pack`: troca em tempo real o pacote de recursos Java oferecido a quem entra.
- `client-view.set-chunk-mask` decide o que o cliente Java vê de um chunk (seções inteiras ou blocos soltos, sem luz de bloco). O servidor guarda a resposta e aplica sozinho nos pacotes de chunk, nas mudanças de bloco e nas entidades de bloco; `reveal-blocks`, `conceal-blocks`, `resend-chunk` e `take-masked-changes` mantêm isso em dia por jogador. Defina a máscara num handler bloqueante de `chunk-send` para o primeiro pacote já sair mascarado. Um plugin por vez.
- `client-view.set-entity-gate` deixa de enviar entidades além de uma distância até `set-entity-shown` liberar cada uma; `set-sees-all-entities` isenta um jogador.
- `server.get-offline-player` lê experiência, dimensão, posição, rotação, vida e último acesso de um jogador fora do servidor; `set-offline-experience` troca a experiência se ela não mudou desde a leitura.
- `player.open-inventory-of` abre uma janela sobre o inventário (com armadura e mão secundária) ou o baú do fim de outro jogador, dentro ou fora do servidor, pelo UUID. São os próprios itens: os cliques são aplicados entre os ticks, para um item nunca ficar em dois lugares, e cada clique em quem está fora é gravado no arquivo dele. `inventory-window-change` diz o que mudou e `inventory-window-close` avisa o fim, inclusive porque o dono entrou ou saiu. Quem usa Bedrock pode olhar, mas não mexer.
- `client-view.dress-entities` define pose, estados básicos (em chamas, agachado e outros), silêncio, camadas da skin e equipamento de entidades virtuais, para personagens que só existem no cliente.
- Parar o servidor: tudo é salvo antes de descarregar os plugins, e de novo depois. O `on-unload` tem 30 segundos, e o trabalho que ele não esperou tem mais 5; depois disso o servidor descarta o que o plugin ainda executa, diz o nome dele no log e segue em frente.
- Esperar não segura os outros plugins: enquanto um callback só espera um timer do WASI ou a resposta de um pedido HTTP, os callbacks dos outros plugins rodam. Calcular, ler o corpo de uma resposta e usar sockets ainda seguram os outros, e chamar outro plugin que espera também; comece isso com `spawn_local` e retorne. Outros callbacks do mesmo plugin podem rodar durante a espera. O log diz o nome do plugin cujo callback deixou os outros esperando por um segundo ou mais.
- WASI 0.2: plugins feitos com ferramentas que ainda não passaram para o WASI 0.3, como Go, também carregam. As permissões do plugin valem igual para as duas versões. Um callback que espera em WASI 0.2 segura os callbacks de todos os plugins até continuar, então mantenha essas esperas curtas.
- `chunk-save-event` dispara quando o terreno de um chunk já está no disco. É só um aviso: ele não segura o salvamento, cancelar não faz nada, e ele não dispara no último salvamento, com o servidor parando. `world.read-saved-chunk` lê um chunk salvo sem carregá-lo; uma seção de um estado só vem como esse único estado. `client-view.is-block-hidden` diz se o anti X-ray esconde um bloco de um jogador.
- `context.register-packet-version-handler`: os pacotes, enviados ou recebidos, dos clientes Java nas versões que você disser. Os pacotes dos outros nunca chegam ao plugin.
- Itens customizados: `player.use-held-item` e `player.use-held-item-on` clicam no lugar de um cliente Java que guarda o clique para si, porque o bloco na mira reage a cliques. Eles disparam os eventos de um clique, então quem trata `player-interact-event` não pode responder ao próprio clique. `player-pick-block-event` muda o que o jogador recebe ao escolher um bloco com o botão do meio. `server.register-custom-items` é a função do `context`, para itens que mudam com o servidor ligado.
- `server.set-join-bedrock-packs`: os pacotes de recursos Bedrock oferecidos a quem entra, pelo caminho na pasta de dados do plugin. O id e a versão vêm do manifesto. Dê outra versão a um pacote que mudar, senão os clientes ficam com o antigo.
- Receitas com itens customizados: `grid-craft-event` decide o que a grade faz, a partir dos itens completos. `server.set-book-recipes` descreve as mesmas receitas para o livro, `player.give-book-recipes` as mostra a um jogador Java na 1.21.2 ou mais nova, e um clique dispara `player-recipe-book-click-event` com o seu próprio id. Responda com `player.fill-crafting-grid` e, se faltar algo, `player.show-ghost-recipe`.
- Mundos: `server.open-world` abre um mundo em uma pasta própria ou como mais uma dimensão do mundo principal, com o nome da dimensão, a seed, o formato dos chunks e o terreno (o do jogo, um bioma só, plano ou vazio, ou um gerador que um plugin nomeou com `server.register-world-generator`). `server.get-saved-worlds` lista os que existem no disco, então dá para abrir uma pasta colocada ali. Depois do `unload-world`, `server.delete-world-files` (permissão `server.delete-worlds`) apaga um mundo com o servidor ligado, e o lugar fica livre na hora. Os geradores com nome e a seed de uma dimensão do mundo principal não são salvos: informe sempre.
- `player.last-plugin-write` diz qual plugin mexeu por último nos itens de um jogador e há quantos ticks, para quem trata `player-inventory-change-event` e quer saber quem foi. `player-inventory.get-cursor-item` lê o item no cursor. `server.get-world-folder` é a pasta do mundo principal, que um plugin com `server.read-files` encontra em `server/`.
- Eventos que não estão em `event-type` são registrados pelo nome, com `context.register-named-event`. O SDK de Rust já faz isso.
- `java-player.try-send-packet` (e o de bedrock): como `send-packet`, mas devolve por que o pacote não pôde ser enviado. O `send-packet` agora registra isso no log em vez de descartar em silêncio. Pacotes de times, objetivos, pontuação e tempo passaram a ser enviados.
- `command-node.require-permission`: esconde um subcomando de quem não tem a permissão.
- `context.get-config-folder`: `configs/<plugin>/`, montada como `config/` no sandbox, com as mesmas permissões da pasta de dados.
- `player`: nós de permissão por prefixo, reenvio da árvore de comandos, linhas do baú do fim, limite de visão, morrer ao sair, esconder da lista do servidor, se está no tab.
- Estruturas e biomas de um plugin: `server.register-worldgen-files` recebe os arquivos de um datapack (modelos de estrutura, conjuntos de modelos, listas de processadores, estruturas jigsaw, conjuntos de estruturas, tabelas de loot, tags de blocos e de biomas), todos ou nenhum, e um `layer-builder` põe os conjuntos de estruturas e as decorações do jogo em um mundo com `world.set-built-layer`. `server.register-worldgen-biome` registra um bioma que gera como um do jogo, para a camada e as estruturas citarem. As threads de geração nunca chamam o plugin.
- `world.get-structure-ids`, `world.find-structure` e `world.get-chunk-structures`: quais estruturas um mundo tem, onde fica o começo mais próximo e quais peças entram em um chunk carregado. O `/locate structure` também acha as adicionadas. Um worker de geração lê as peças do seu chunk com `chunk.get_structures()`.
- `server`: limites de distância, limites de mobs, memória do processo.

A causa do teleporte do `player-teleport-event` está em `teleport-details` no evento, e a lista de blocos do `block-explode-event` já pode ser editada.
