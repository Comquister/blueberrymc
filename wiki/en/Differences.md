# Differences from Pumpkin

What the patches add. Per-commit detail is in [`PATCHES.md`](../../PATCHES.md) (Portuguese).

## Hooks (`patches/ganchos`)
Points where a plugin can decide or listen to something Pumpkin does not expose: spawn veto, redstone, what each player sees of an item or chunk, entities kept out of the save, per-entity tick, per-player chunk view, live skin changes, commands that take plugin items, recipes that can be switched off, and more. See [Hooks](Hooks.md).

## Performance (`patches/desempenho`)
- Entity islands: entity ticking runs in parallel groups.
- World generation on all cores, AVX2 Perlin noise and less work in aquifers and surface.
- Chunks: 4-bit block palettes, in-RAM LZ4 compression for cold chunks, parallel region reads, reused packet buffers.
- Mobs: spawning and random ticks on several threads, periodic counting, cheaper searches.
- Slow tick report that names the responsible entities and threads.
- Scale goal: 1000 players.

## Engine (`patches/motor`)
Runtime extra biomes, world generation layers (relief, climate, jigsaw structures, carvers), block states reserved for plugins, 54-slot ender chest, portals that return to the origin world, world border respected in generation and sending, dual-stack IPv4/IPv6 networking, packets in the client's own version and compression towards a proxy.

## Fixes (`patches/correcoes`)
Persistent time and weather, custom worlds restored on login, event handlers in priority order, inventory fixes, boss bars, death messages, long falls and packet order at login.

## Not included
Pumpkin's WebAssembly host is still there and was not removed. The owner's plugins and the part that embeds them in the executable are not part of this repository.

## Anti X-ray

Built into the server, not a plugin hook, with the options and defaults of Paper's anti X-ray. A block is changed while all six neighbors are full opaque cubes. It is off by default and set in `pumpkin.toml`, for every world or world by world (name or dimension key):

```toml
[world.anti_xray]
enabled = true
engine_mode = 1
max_block_height = 64
update_radius = 2
lava_obscures = false
use_permission = false
# hidden_blocks = [...]
# replacement_blocks = ["stone", "oak_planks", "deepslate"]

[world.anti_xray.worlds."minecraft:the_nether"]
max_block_height = 128
hidden_blocks = ["ancient_debris", "nether_gold_ore", "nether_quartz_ore"]
replacement_blocks = ["netherrack"]
```

- `engine_mode`: 1 sends buried `hidden_blocks` as stone, deepslate, netherrack or end stone. 2 sends every buried `hidden_blocks` and `replacement_blocks` as a random one of `hidden_blocks`. 3 is like 2 with one block for each layer of a chunk.
- `max_block_height`: rounded down to a multiple of 16.
- `update_radius` (0 to 2): how far from a changed or hit block the real blocks are sent.
- `lava_obscures`: whether lava buries what it touches.
- `use_permission`: players with `pumpkin:antixray.bypass` (operators by default) see the real blocks.

Changes apply after a restart. Java clients only: Bedrock players get the real blocks.
