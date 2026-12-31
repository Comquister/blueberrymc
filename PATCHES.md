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

### ganchos: explosoes, projeteis e morte de mobs no WebAssembly

- feat(wasm): a WebAssembly plugin sets off an explosion of an entity, and create-explosion honours create-fire
- feat(wasm): a WebAssembly plugin shoots a projectile of an entity
- feat(wasm): the death event names the killer, the cause and what drops, and a lethal blow can be cancelled

Claude-Session: https://claude.ai/code/session_01DXommRJfaVq2vgXmiVjapP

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
