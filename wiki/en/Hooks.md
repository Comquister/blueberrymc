# Hooks

Most new hooks exist only for **server Rust code and native plugins**. WebAssembly plugins also get the redstone gate, as the cancellable `redstone-signal` event. Taking the rest to them is open work, tracked in [issue #1](https://github.com/Comquister/blueberrymc/issues/1).

| Group | Examples |
|---|---|
| Building and blocks | who may build, redstone, placed blocks, hardness and resistance per state |
| Entities | natural spawn with replacement, veto before an item or block creates an entity, per-entity tick, entity kept off disk, hearing entry to a world or block |
| Player | what they see (item, chunk, death), live skin, equipment, client loaded, refused ground claim |
| Chunks | which chunks each client holds, plugin data saved in the chunk, already-built packets that can be dropped |
| Generation | worldgen layer on the vanilla generator, structures and structure veto |
| Server | view and simulation distance at runtime, swappable resource pack, work handed to the server thread, batched commands |

Note: the global hooks (spawn, game time, crafting) do not work from a loaded plugin, only from code compiled with the server.
