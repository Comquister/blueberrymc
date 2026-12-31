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

Built into the server, not a plugin hook: ores are sent as plain rock while all six neighbors are full opaque cubes. It is off by default and set in `pumpkin.toml`, for every world or world by world (name or dimension key):

```toml
[world.anti_xray]
enabled = true
max_block_height = 320

[world.anti_xray.worlds.lobby]
enabled = false
```

`hidden_blocks` changes the list of blocks. Changes apply after a restart. Java clients only; there is no fake-ore mode.
