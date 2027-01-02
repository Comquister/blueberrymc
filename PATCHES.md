# Patches

Gerado por `scripts/rebuild.sh`; não edite à mão.

## ganchos

### ganchos: servidor e itens

- fix(player): fire InventoryClickEvent for spectator clicks without applying them
- feat(server): runtime-swappable resource pack config
- feat(plugin): batch command registration
- feat(plugin): per-player game time hook for the periodic time sync
- feat(block): per-state hardness override hook
- feat(plugin): event for the item handed over by pick block
- feat(server): let plugins lower view and simulation distance at runtime
- feat(worldgen): worldgen layer hook on the vanilla generator
- feat(hooks): let compiled-in plugins decide what each player is sent
- feat(hooks): a plugin can refuse a client's claim to be on the ground
- feat(advancement): a plugin hook for "/advancement ... everything"
- feat(hooks): the Wither and the dragon ask, as a blast does, before breaking blocks
- feat(hooks): commands take the items a plugin makes
- feat(hooks): a plugin can switch off recipes of the game
- feat(hooks): a plugin can say how each player sees an item
- feat(hooks): other threads can hand work to the server thread

### ganchos: spawn e geracao

- feat(server): let plugins cut mob spawning and slow far mobs
- feat(server): let plugins decide who brings monsters and where they appear
- feat(worldgen): a layer can take any dimension, its climate and its height
- feat(worldgen): a layer places its own structures and vetoes vanilla ones
- feat(light): a hook for the block light a chunk packet carries
- feat(world): let whoever changes a chunk hook drop the packets already built

### ganchos: entidades jogadores e mundo

- feat(hooks): a plugin can keep an entity out of the saved world
- feat(hooks): a plugin can say no before an item or block makes an entity
- feat(hooks): a plugin can say whether a redstone signal may act
- feat(hooks): a death message can read differently for each player
- feat(hooks): a plugin hears when a player starts or stops seeing an entity
- feat(hooks): a plugin hears when what a player wears or holds changes
- feat(hooks): a plugin hears when a player's client has finished loading
- feat(hooks): a plugin hears of hunger, game rule changes and worlds made later
- feat(hooks): a placed block takes block entity data from a plugin, and a taken click is heard once
- feat(spawn): the natural spawn hook can name a replacement, built once in place of the vanilla mob
- feat(hooks): a plugin can change a player's skin while they play
- feat(hooks): a plugin can have the ticks of the entities it watches, on their island's thread
- feat(hooks): a plugin hears when an entity enters another block
- feat(hooks): a plugin puts its data into a chunk as it is saved, and can have chunks written now
- feat(hooks): a plugin hears when an entity enters or leaves a world

### ganchos: chunks do jogador

- feat(hooks): a plugin hears which chunks each player's client holds

### ganchos: chunks do jogador no WebAssembly

- feat(wasm): a WebAssembly plugin hears which chunks each player's client holds

Claude-Session: https://claude.ai/code/session_01DXommQNksCVuMDmZ1p4D1E

### ganchos: cliente pronto, skin e regras no WebAssembly

- feat(wasm): a WebAssembly plugin hears when a player's client has finished loading
- feat(wasm): a WebAssembly plugin hears the steps of a change of a player's skin
- feat(wasm): a WebAssembly plugin hears when the game rules of a world change

Claude-Session: https://claude.ai/code/session_01DXommQNksCVuMDmZ1p4D1E

### ganchos: protecao de construcao no WebAssembly

- feat(wasm): a plugin asks whether a player may build at a place, and whoever protects land answers

Claude-Session: https://claude.ai/code/session_01DXommQNksCVuMDmZ1p4D1E

### ganchos: solo no WebAssembly

- feat(wasm): a WebAssembly plugin can refuse a client's claim to be on the ground

Claude-Session: https://claude.ai/code/session_01DXommTAZj9RH1aDn6mdd2s

### ganchos: textos de item por idioma no WebAssembly

- feat(wasm): a WebAssembly plugin says how each player reads its items, by language
- fix(wasm): the languages a plugin names are no longer all read as en_us

Claude-Session: https://claude.ai/code/session_01DXommTaQS6akH5Y3wdL8sL

### ganchos: redstone no WebAssembly

- feat(wasm): a WebAssembly plugin can say whether a redstone signal may act

Claude-Session: https://claude.ai/code/session_01DXommRPW32kWZTtkkAxLYL

### ganchos: entrada do jogador no WebAssembly

- feat(wasm): a WebAssembly plugin hears when a player turns, and left clicks on entities only the client knows

Claude-Session: https://claude.ai/code/session_01DXommRVRyuuY1emuXtdnEJ

### ganchos: camada de geracao no WebAssembly

- feat(wasm): a WebAssembly plugin lays a worldgen layer over the vanilla generator

Claude-Session: https://claude.ai/code/session_01DXommT2oerw4oN6xTa8CGC

### ganchos: rastreio e presenca de entidades no WebAssembly

- feat(wasm): a WebAssembly plugin hears when a player starts or stops seeing an entity
- feat(wasm): a WebAssembly plugin hears when an entity enters or leaves a world

Claude-Session: https://claude.ai/code/session_01DXommSQsBHSAtVzJeQqzKk

### ganchos: tick por entidade, salvamento e censo no WebAssembly

- feat(wasm): a WebAssembly plugin can have the ticks of the entities it watches
- feat(wasm): a WebAssembly plugin can keep an entity out of the saved world
- feat(wasm): a WebAssembly plugin can count the entities of chunks, and say no before an item or block makes one

Claude-Session: https://claude.ai/code/session_01DXommR18t528WFUC6W6TnR

### ganchos: copiar texto, remetente console e tipo Item no WebAssembly

- feat(wasm): text-component clone, also as Clone in the plugin API
- feat(wasm): CommandSender::console(), the console as a command sender
- feat(wasm): Item registry data (get-item, get-item-by-id, Item::from_registry_key and from_id)

Claude-Session: https://claude.ai/code/session_01DXommQU3NCQSm35ooA57Hb

### ganchos: anti-cheat no WebAssembly

- feat(wasm): a WebAssembly plugin can refuse or change the move of a vehicle a player drives
- feat(wasm): a WebAssembly plugin can ping a client and hear its answer in packet order
- feat(wasm): a WebAssembly plugin can read and refuse the dig a player has under way

Claude-Session: https://claude.ai/code/session_01DXommQMMY7yn9Q2gxRQtUz

### ganchos: filtro de chunks no WebAssembly

- feat(wasm): a WebAssembly plugin hides blocks from clients while they are buried (anti X-ray)

Claude-Session: https://claude.ai/code/session_01DXommTZ6K1bUJoGJGMM5Wp

### ganchos: dados de chunk e blocos colocados no WebAssembly

- feat(wasm): a WebAssembly plugin can have chunks written now
- feat(wasm): a WebAssembly plugin can ask whether a player placed a block

Claude-Session: https://claude.ai/code/session_01DXommQxZN61EAD8borpUpv

### ganchos: equipamento, passos e maos no WebAssembly

- feat(wasm): a WebAssembly plugin hears when what an entity wears or holds changes
- feat(wasm): a WebAssembly plugin hears when an entity enters another block
- feat(wasm): a WebAssembly plugin can hide what a player holds from their own screen

Claude-Session: https://claude.ai/code/session_01DXommRB2TZC17voKWsTofg

### ganchos: nome do plugin, servidor e serviços entre plugins

- feat(wasm): current-server e current-plugin-name fora de callbacks
- feat(wasm): notify-ipc-message avisa vários plugins de uma vez
- feat(wasm): register-service, unregister-service e get-service-provider

Claude-Session: https://claude.ai/code/session_01DXommTmQUidMczuBDe25s8

### ganchos: bancada, livro de receitas e itens de plugin no WebAssembly

- feat(wasm): a WebAssembly plugin can say what a crafting grid makes
- feat(wasm): a WebAssembly plugin can switch off vanilla recipes, in the grid and the recipe book
- feat(wasm): /give, /clear and the other commands take the items a WebAssembly plugin registers

Claude-Session: https://claude.ai/code/session_01DXommSozUZyDzFb3YLpBNd

### ganchos: explosoes, projeteis e morte de mobs no WebAssembly

- feat(wasm): a WebAssembly plugin sets off an explosion of an entity, and create-explosion honours create-fire
- feat(wasm): a WebAssembly plugin shoots a projectile of an entity
- feat(wasm): the death event names the killer, the cause and what drops, and a lethal blow can be cancelled

Claude-Session: https://claude.ai/code/session_01DXommRJfaVq2vgXmiVjapP

### ganchos: inventario inteiro no WebAssembly

- feat(wasm): a WebAssembly plugin copies a player's whole inventory and puts it back

Claude-Session: https://claude.ai/code/session_01DXommTZQQV6VtTPxaqG9xy

### ganchos: chamadas sincronas no SDK de plugins

- feat(wasm): no SDK de Rust, 140 funções que só leem ou escrevem estado (item-stack, inventário, gui, boss bar, receitas, encantamentos, pacotes para o jogador, has-permission, register-command) viram funções comuns, sem .await; o WIT e o host não mudam
- feat(wasm): as que podem chamar um plugin de volta antes de retornar continuam async

### ganchos: conquistas proprias no WebAssembly

- feat(wasm): a WebAssembly plugin registers advancements of its own, with their tabs, icons and criteria, and removes them

Claude-Session: https://claude.ai/code/session_01DXommUjxgpGpFwTjWEsAc1

### ganchos: plugins Blueberry ao lado de plugins Pumpkin

- feat(wasm): pacote `blueberry:plugin@0.1.0` e crate `blueberry-plugin-api` com `register_blueberry_plugin!`
- feat(wasm): o servidor reconhece a declaração Blueberry e carrega arquivos `.wasm` ou `.bbmc`
- feat(comandos): `/plugins` lista plugins Blueberry e Pumpkin em separado

Claude-Session: https://claude.ai/code/session_01DXommRP5k6gXXmCzFQW2UV

### ganchos: entidades virtuais e estado so do cliente no WebAssembly

- feat(wasm): interface `client-view`: entidades que só os jogadores escolhidos veem (criar, metadados, mover, passageiros, remover, em um bundle)
- feat(wasm): mostrar a um jogador estado que o servidor não muda (modo de jogo, experiência, efeitos, inventário, cursor, voo, cama, cores de mapa e outros) e restaurar

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: permissao em subcomandos no WebAssembly

- feat(wasm): `command-node.require-permission` esconde um ramo de comando de quem não tem a permissão

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: pasta de config, nos de permissao e faltas da conversao no WebAssembly

- feat(wasm): `context.get-config-folder` (`configs/<plugin>/`)
- feat(wasm): listar os nós de permissão de um jogador por prefixo e reenviar a árvore de comandos
- feat(wasm): morrer ao sair, esconder da lista do servidor, ler se está no tab, limite de visão por jogador e do servidor, limites de mobs, memória do processo
- feat(wasm): aviso no log quando uma tarefa agendada demora mais que um tick

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: linhas do bau do fim por jogador no WebAssembly

- feat(wasm): `player.get-ender-chest-rows` e `set-ender-chest-rows` (1 a 6)

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: send-packet não descarta pacotes em silêncio

- feat(wasm): try-send-packet devolve o motivo; send-packet registra no log
- feat(wasm): pacotes de time, objetivo, pontuação e tempo passam a ser enviados

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: uso de blocos, marca de posto por jogador e mensagem a vários

- feat(wasm): server.may-use e player-use-check-event
- feat(wasm): world.set-placed-by-player
- feat(wasm): server.send-system-message-to codifica uma vez

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: pacotes recebidos filtrados por tipo no host

- feat(wasm): register-packet-handler nomeia os pacotes Java que o plugin lê

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: recusar monstro natural e acordar o redstone de um chunk

- feat(wasm): natural-monster-spawn-event
- feat(wasm): world.wake-redstone

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: textos de item com estilo

- feat(wasm): i18n.add-item-text-components

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: dialogos de plugin chegam ao cliente, com colunas e botao de saida

- fix(wasm): show-dialog serializa o dialogo em vez de falhar em silencio
- feat(wasm): java-player.show-dialog-with-layout

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: avancos so do cliente, corpo invisivel e contador de voo

- feat(wasm): client-view.show-advancements e hide-advancements
- feat(wasm): client-override invisible
- feat(wasm): java-player.reset-flying-time

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: spawn por jogador, perfil, renascimento e bancada sem bloco

- feat(wasm): player.set-spawn-rules
- feat(wasm): propriedades de perfil do jogador e item-stack.set-profile
- feat(wasm): mundo e direcao no player-spawn-location-event
- feat(wasm): player.open-crafting-table

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: inventario de jogador offline e aviso de mudanca de inventario

- feat(wasm): server.get-offline-inventory / set-offline-inventory e o evento player-inventory-change.

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: redstone, troca atomica de slot, bancada de blocos, salvar jogador e mensagens maiores

- feat(wasm): block-redstone-event nos componentes, block-place-event com item, mao e dados do bloco, container replace-stack/take-stack, player.save-data e can-see-entity, server.set-custom-payload-limit.

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: desempenho, limpeza no proximo inicio e edicao em massa

- feat(wasm): limites de geracao e compressao, tempos de carga e tarefas lentas, clear-on-next-start, secoes de chunk, blocos em lote, biomas e entidades como NBT.

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: sockets que acordam o plugin

- feat(wasm): server.listen-udp/listen-tcp com socket-events, socket-send e socket-close; o handler do plugin roda fora do tick quando chega algo.

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: reservar estados de bloco musical e pacote de recursos em tempo real

- feat(wasm): server.reserve-note-block-states e server.set-join-resource-pack.

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: o que cada jogador recebe, decidido por um plugin

- feat(wasm): mascaras de chunk e portao de entidades aplicados pelo servidor

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: o host nao apaga os recursos que entregou ao plugin

- fix(wasm): apagar pelo numero podia remover um recurso novo do plugin

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: experiencia, lugar e ultimo acesso de jogador offline

- feat(wasm): get-offline-player e set-offline-experience

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: a revisao dos itens de um jogador offline nao muda sozinha

- fix(wasm): set-offline-inventory recusava quase toda gravacao, porque a revisao mudava a cada leitura do mesmo arquivo.

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: janela sobre os itens de outro jogador

- feat(wasm): player.open-inventory-of e os eventos inventory-window-change e inventory-window-close.

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: pose, pele e equipamento de entidades virtuais

- feat(wasm): client-view.dress-entities.

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: ler a pasta do servidor e mover arquivos no proximo inicio

- feat(wasm): server.move-on-next-start and get-last-moves, all or nothing and resumable
- feat(wasm): server.read-files permission, which shows the server's directory as server/

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: escrever uma estrutura inteira sem mudar a forma dos blocos

- feat(wasm): world.set-block-states-known-shape

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: parar o servidor salva os mundos mesmo com um plugin preso

- fix(wasm): on-unload has 30 seconds and the work it leaves 5 more, then the plugin's Store is dropped and its name logged
- fix(wasm): a stop saves everything before it waits on plugins, and bounds its waits for players and tasks

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: um plugin que espera nao segura os outros

- feat(wasm): enquanto um callback so espera um timer do WASI ou a resposta de um pedido HTTP, callbacks de outros plugins rodam; ele recebe a vez de volta antes de continuar
- feat(wasm): o log diz o nome do plugin cujo callback deixou os outros esperando por um segundo ou mais
- fix(wasm): o tempo de uma tarefa lenta nao conta mais a espera pela vez, que apontava o plugin errado

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: carregar plugins que usam WASI 0.2

- feat(wasm): componentes que importam WASI 0.2, como os de Go, carregam, com as mesmas permissoes do WASI 0.3

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: saber quando um chunk foi salvo e ler um chunk salvo

- fix(wasm): chunk-save-event agora dispara, depois de cada chunk alterado ser salvo e sem segurar o servidor
- feat(wasm): world.read-saved-chunk le blocos, biomas e alturas de um chunk salvo, sem carrega-lo
- feat(wasm): client-view.is-block-hidden diz se uma mascara ou o anti X-ray esconde um bloco de um jogador

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: escutar pacotes por versao do cliente

- feat(wasm): context.register-packet-version-handler recebe so os pacotes de uma direcao vindos de clientes Java nas versoes dadas, sem chamar o plugin para os outros clientes
- feat(wasm): Context::register_packet_version_event_handler no SDK

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: itens, blocos e receitas customizados

- feat(wasm): player.use-held-item, use-held-item-on e is-using-item fazem o servidor usar o item da mao de um cliente que nao mandou o clique
- feat(wasm): player-pick-block-event, registrado pelo nome com context.register-named-event, para um evento novo nao mudar o event-type e os plugins ja compilados continuarem carregando
- feat(wasm): server.register-custom-items troca os itens customizados com o servidor ligado
- feat(wasm): server.set-join-bedrock-packs oferece pacotes de recursos do Bedrock lidos da pasta de dados do plugin
- feat(wasm): receitas do plugin no livro (server.set-book-recipes, player.give-book-recipes e take-book-recipes), receita fantasma e preenchimento da grade aberta

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: esperar em WASI 0.2 nao trava mais os plugins

- fix(wasm): um plugin que esperava em WASI 0.2 enquanto outra chamada chegava nele parava todos os plugins ate o servidor reiniciar; agora essa espera segura a vez, e os outros plugins seguem quando ela acaba

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: mundos com opcoes, geradores com nome e quem mexeu no inventario

- feat(wasm): server.open-world abre um mundo em uma pasta propria ou como dimensao do mundo principal, com nome, seed, formato dos chunks e terreno (do jogo, de um bioma, plano, vazio ou de um gerador com nome)
- feat(wasm): server.register-world-generator da nome a um gerador do plugin, com versao e regras de jogo, e server.get-world-generator le o que foi registrado
- feat(wasm): server.get-saved-worlds lista os mundos do disco e server.delete-world-files apaga um que nao esta carregado, com a permissao server.delete-worlds
- feat(wasm): server.keep-unknown-biomes mantem os biomas que o servidor nao conhece
- feat(wasm): player.last-plugin-write diz qual plugin mudou por ultimo os itens de um jogador e ha quantos ticks
- feat(wasm): server.get-world-folder da a pasta do mundo principal

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: programas auxiliares de um plugin

- feat(wasm): server.start-program mantem um programa ao lado do servidor, como um tunel, e avisa o plugin a cada linha escrita e quando ele termina (program-events); stop-program o encerra
- feat(wasm): so inicia o que o dono liberou em "plugins: programs" do blueberry.yml, com a permissao server.run-programs; um arquivo que o plugin poderia trocar e recusado
- feat(wasm): o programa para quando o plugin e descarregado ou o servidor para

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: dano com autor, pergunta se pode ferir e ajustes de flechas

- feat(wasm): `living-entity.damage-by` fere com um autor, que leva o credito da morte
- feat(wasm): `server.may-damage` diz se o jogador pode ferir a entidade, pelas regras do jogo e pelos plugins (evento nomeado `player-damage-check`)
- feat(wasm): `entity.get-arrow-data` e `set-arrow-data` leem e mudam dano, perfuracao, critico e quem pode recolher a flecha

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: estruturas, biomas e decoracoes de um plugin no gerador do jogo

- feat(wasm): server.register-worldgen-files registra arquivos de um datapack (estruturas jigsaw, conjuntos, pools, processadores, modelos, loot, tags)
- feat(wasm): server.register-worldgen-biome registra um bioma que gera como um do jogo, com os mobs dele
- feat(wasm): layer-builder e world.set-built-layer poem estruturas e decoracoes em um mundo
- feat(wasm): world.get-structure-ids, find-structure e get-chunk-structures
- feat(worldgen): um worker le as pecas de estrutura do seu chunk com get_structures
- feat(command): /locate structure acha as estruturas adicionadas

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

### ganchos: um plugin nao trava mais o servidor com um evento que ele mesmo causou

- fix(wasm): living-entity.add-effect, player.chat, player.perform-command e register-custom-items rodam fora da thread do plugin, e ele recebe os eventos que causou
- fix(wasm): um evento causado por uma funcao sincrona nao espera mais pelo proprio plugin: o ouvinte dele fica de fora e o log avisa uma vez

Claude-Session: https://claude.ai/code/session_01DXommU5f5S4ThBb7wNZP4k

## desempenho

### desempenho: chunks e mundo

- perf(world): speed up TNT chain reactions
- perf(chunk): size the block map once when resuming a chunk
- perf(net): reuse the chunk packet buffers on each thread
- perf(world): take unloading entities out of the list one unload at a time
- perf(chunk): bound the scheduler's re-sorting and dependency cleanup
- perf(poi): walk the sections that hold points of interest when looking for a village
- perf(world): spawn mobs and gather random ticks on several threads
- perf(chunks): generation pool uses all cores (2..32), 8 chunk read tasks
- perf(chunks): parallel region reads, concurrent chunk load processing, and off-thread structure bounds warm-up
- perf(chunk): 4-bit nibble block palettes and LZ4 in-RAM cold chunk compression
- perf(world): stamp upgraded pump folders to skip redundant startup scans
- perf(worldgen): a noise block provider builds its noise once

### desempenho: entidades e geracao

- perf(entity): search the entities of the wanted type when that list is shorter
- perf(entity): swap the entity list and its index together
- perf(entity): plan islands by column when the world is crowded
- perf(chunks): restore full shared gen/IO parallelism and raise max_in_flight for flying
- perf(worldgen,schedule): optimize populate_noise, build_surface, aquifers, noise router, and scheduler GC
- perf(worldgen): AVX2 8-wide SIMD Perlin noise, constant fast-paths, and 2D spline broadcast
- perf(chunk_system): cap ChunkGen pool to half CPUs with BLUEBERRY_CHUNKGEN_THREADS override

### desempenho: cache e ilhas

- perf(core,world): cache LZ4 reads, spatial tracker chunks, isolate vehicles in entity islands
- perf(world): entity islands with vouched plugins, parallel weather and flushes, slow tick report

### desempenho: 1000 jogadores

- Look only at nearby players per mob, tally spawns in parallel, spread random ticks
- Plan, track and index crowds of entities with less work
- Read a block for a random tick only where one can tick; blend biomes a cell at a time
- perf: scale the server toward 1000 players
- Slow tick report: name the entities that tick one by one
- perf: zombies tick inside islands; reinforcements spawn in the serial part of the tick
- Slow tick report: CPU per kind of entity, per thread group, and the chunk-activity step
- perf: count the mobs of the world every spawn_state_interval ticks, not every tick
- perf: cheaper mob searches, spawns, tracking and island planning
- perf: second round, cheaper block entities, navigation, light, links and inventories
- fix: adapt our patches to upstream 782b55b
- feat(player): a player can be given a view distance limit of their own
- feat(entity): count entities per chunk and list them by type

## motor

### motor: blocos biomas e entidades

- feat(player): honor hide_player in entity tracking, /list and name suggestions
- feat(net): enable IPv4+IPv6 dual-stack binding for unspecified IPv6 addresses
- feat(block): reserved note_block states are inert
- feat(blocks): reserved states are immovable, fire chunk load/unload events
- feat(blocks): explosions skip vanilla loot on reserved states
- feat(biome): runtime table of extra biomes
- feat(biome): route biome lookups through the extra table and save by name
- feat(portal): nether portals return to the world the entity came from
- feat(block): server-voiced sounds for custom note_block states
- feat(net): write and read login and config packets in the client's own version
- feat(world): no chunk is generated, loaded or sent outside the world border
- feat(world): work out the structure boxes of every structure, not only the ones that spawn mobs
- feat(inventory): the ender chest keeps 54 slots and shows as many rows as a plugin sets
- feat(entity): the death event names the killer and cause and honours experience and loot
- feat(crafting): a plugin can resolve the crafting grid (custom results, keep vanilla recipes out)
- feat(entity): a plugin can cancel a lethal blow before the entity dies
- feat(fire): explosions can set fires and small fireballs ask BlockIgniteEvent first
- feat(world): expose base natural terrain generation without structures
- feat(net): networking.proxy.compress compresses the link to a proxy on another machine
- feat(block): trampling farmland and turtle eggs fires EntityChangeBlockEvent
- feat(player): the spawn location event picks the world and the rotation too
- feat(blocks): nothing takes the place of a state a plugin holds
- Let the client take structure ids a plugin adds

### motor: geracao de mundo

- feat(world): per-tick time budget for queued TNT explosions
- feat(datapack): sync extra biomes to clients and assign their ids
- feat(world): let a worldgen layer reshape the overworld relief
- feat(world): extra biomes generate like their behaviour biome; layers can retexture the surface and decorate before vegetation
- feat(world): a layer can add placed features per biome and leave out the vanilla ones
- feat(world): a layer can replace the overworld biome list with a climate table; landform support in TerrainShape; biome id cap 224
- feat(world): a plugin can put a worldgen layer on the built-in overworld
- feat(world): layers can replace the noise router, surface rule and carvers; extra structures, template/loot support, codegen for Terralith terrain
- fix: /locate biome searches the world's real biome source (plugin climate tables); clear other servers' resource packs at config start
- feat(world): a layer can add jigsaw structures (sets, terrain adaptation, spawn overrides, /locate); plugin pools, processors and block tags from JSON
- feat(blocks): per-state blast resistance next to the hardness override
- Optimize 500-player RAM, tracker locks, thread pools, packet batching, and chunk cache
- Let the client take ids its registries lack, and offer plugin structures in /locate

### motor: spawn e estruturas

- feat(spawn): natural spawning asks a plugin before each mob (type, position, reason)
- perf: cache natural terrain biomes, lock-free player team name, and cap thread pools
- feat(worldgen): a layer can refuse a structure where the ground does not suit it
- feat(worldgen): a layer can refuse a vanilla structure by where its pieces lie

### motor: anti X-ray no servidor

- feat(world): anti X-ray is part of the server, with the options and engine modes of Paper's, and takes the place of the chunk filter of the plugin API
- feat(config): the settings of Blueberry are in blueberry.yml, and blueberry-world.yml in the folder of a world changes them for that world

Claude-Session: https://claude.ai/code/session_01DXommQMMY7yn9Q2gxRQtUz

### motor: identidade Blueberry na telemetria

- feat(telemetry): o servidor se anuncia como Blueberry no heartbeat e no `pumpkin link` (server_type, server_version e User-Agent)

### motor: aceitar todas as permissoes de plugins

- feat(plugin): accept-all-permissions in blueberry.yml grants every plugin what it asks for, without a question

Claude-Session: https://claude.ai/code/session_01DXommSwzvXw4TexDb1mLrW

## correcoes

### correcoes: gerais

- fix(server): restore custom worlds from Server::worlds on player login
- fix(world): isolate custom world level_info and sync advance_time gamerule
- fix(world): persist game time and time of day across restarts
- fix(world): sync time and weather on world change
- fix(world): prevent fetch_chunk hang on already-loaded chunk or shutdown
- fix(plugin): run event handlers in priority order
- fix(player): keep the client's look on refused moves
- fix(biome): keep unknown biome names and treat them as plains
- fix(chunk): save a bounded number of regions at once
- fix(inventory): a drag no longer sends the old cursor back before its last packet
- fix(inventory): a cancelled drop puts the held item back on the client
- fix(commands): the biome argument asks the server for suggestions, so extra biomes autocomplete
- fix(advancements): load the progress files saved by 26.4
- fix(world): populate 3x3 biome neighborhood in generate_natural_terrain
- fix(world): include 1-chunk neighbor ring in worldborder bounds for client rendering
- fix(worldgen): a chunk saved before spawn keeps its template entities
- fix(block): others see the swing and hear the sound when a player places a block
- fix(protocol): effect particles without a color are written as they are
- fix(end): the dragon's boss bar goes away for who leaves the End
- fix(raid): the raid's boss bar goes away for who leaves the world
- fix(commands): /item replace and /loot replace show the item in the slot it went to
- fix(player): what a death left to the player is still there after the respawn
- fix(player): what a death drops falls in the block the player stands in
- fix(text): the console decorates only what a style switches on
- fix(wasm-host): keep BlockPlaceEvent's item and block entity data

### correcoes: geracao de mundo

- fix(worldgen): a layer's biome ids without a biome fall back to plains
- fix(locate): /locate biome finds the biomes a worldgen layer adds, and suggests extra biomes
- fix(worldgen): strongholds of a layer in any dimension, and starts that do not depend on order

### correcoes: jogador e rede

- fix(player): a long fall is not a flight, on foot or riding
- fix(net): nothing reaches a Java client before its login packet
