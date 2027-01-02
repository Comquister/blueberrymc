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

Built into the server, not a plugin hook, with the options and defaults of Paper's anti X-ray. A block is changed while all six neighbors are full opaque cubes. It is off by default. Like the other things Blueberry adds, it is not set in `pumpkin.toml`: `blueberry.yml`, next to it, holds the settings of every world:

```yaml
anti-xray:
  enabled: true
  engine-mode: 1
  max-block-height: 64
  update-radius: 2
  lava-obscures: false
  use-permission: false
  replacement-blocks: [stone, oak_planks, deepslate]
  # hidden-blocks: [...]
```

The `blueberry-world.yml` in the folder of each world changes them for that world alone, key by key. Nether and End have their own file:

```yaml
# world/dimensions/minecraft/the_nether/blueberry-world.yml
anti-xray:
  max-block-height: 128
  hidden-blocks: [ancient_debris, nether_gold_ore, nether_quartz_ore]
  replacement-blocks: [netherrack]
```

- `engine-mode`: 1 sends buried `hidden-blocks` as stone, deepslate, netherrack or end stone. 2 sends every buried `hidden-blocks` and `replacement-blocks` as a random one of `hidden-blocks`. 3 is like 2 with one block for each layer of a chunk.
- `max-block-height`: rounded down to a multiple of 16.
- `update-radius` (0 to 2): how far from a changed or hit block the real blocks are sent.
- `lava-obscures`: whether lava buries what it touches.
- `use-permission`: players with `pumpkin:antixray.bypass` (operators by default) see the real blocks.

Changes apply after a restart. Java clients only: Bedrock players get the real blocks.

## Accepting all plugin permissions

For a private server whose plugins are all yours. In `blueberry.yml`:

```yaml
plugins:
  accept-all-permissions: true
```

Every plugin gets everything it asks for, without a question or a warning, even what was refused before. Earlier answers are kept and apply again once it is off. `blocked_permissions` in `pumpkin.toml` still applies. It affects plugins loaded after the change. It is off by default, and has no effect in `blueberry-world.yml`.

> **Warning:** with it on, every plugin has full access to Blueberry. A native plugin (`.dll`, `.so`, `.dylib`) has no sandbox at all: if the server does not run in a container, it can reach your whole machine. A WebAssembly plugin stays inside its sandbox, but can be given the network and the environment variables.

A `blueberry.yml` written before this option does not gain the section by itself: add the two lines above.

## Programs a plugin may start

A plugin can keep a program running beside the server, such as the tunnel of its site, but only those you name. In `blueberry.yml`, under the name of the plugin, give the name it asks for and the file:

```yaml
plugins:
  programs:
    my-plugin:
      tunnel: /usr/local/bin/cloudflared
```

The plugin also needs the permission `server.run-programs`. The file is read each time a program starts, so no restart is needed. The program runs with the rights of the server, in the data folder of the plugin, and gets only the basic environment variables and those the plugin gives it. It ends when the plugin unloads or the server stops. If the server is killed or crashes, the program may keep running.

> **Warning:** the plugin chooses the arguments. A shell or an interpreter (`sh`, `cmd`, `python`) lets it do anything on the machine. A file in a folder of the plugin itself is refused, since the plugin could change it.
