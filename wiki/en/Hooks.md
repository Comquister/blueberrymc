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

## Item texts per language (WebAssembly)

A WebAssembly plugin can show items in each player's language with two `i18n` functions: `add-item-texts(language, [(key, text)])` says what its translation keys read, and `set-viewer-language(player, language)` says who reads which (`en-us` otherwise). Name the item, or write its lore, with `text.translate(key, args)`. The server puts the words in as it sends the item, without calling the plugin, and a creative mode player who sends the item back does not replace the key with the words. What a client already shows changes when the item is sent again. Arbitrary per-player item changes remain native only.
