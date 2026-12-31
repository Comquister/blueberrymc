# Taking a hook to WebAssembly

1. Declare the function or event in the WIT interface in `crates/pumpkin-plugin-wit`.
2. Convert the server event in `crates/pumpkin-wasm-host/src/events`.
3. Expose it in the plugin API in `crates/pumpkin-plugin-api`.
4. Test: the WASM component tests need the `wasm32-wasip3` target (`rustup target add wasm32-wasip3`).

What is missing is listed in [issue #1](https://github.com/Comquister/blueberrymc/issues/1). One important point: many WIT functions are `async`, which forces plugins to rewrite synchronous code.

## Chunk filter (anti X-ray)

`context.register_chunk_filter(rules)` hides block states while they are buried (all six neighbors are full opaque cubes) and shows them once a change next to them uncovers them. Each rule lists the hidden state ids, the replacement and a height range. The server applies the rules itself, so chunks are encoded without calling the plugin and every player gets the same view. Java clients only; chunks already sent stay as they were.

## Synchronous calls

In the Rust SDK, the functions that only read or write state (items, inventories, menus, boss bars, recipes, packets to a player) are plain functions, with no `.await`. The WIT still declares them `async func`; the list is the `sync:` option of `wit_bindgen::generate!` in `crates/pumpkin-plugin-api/src/lib.rs`.

Functions that can run a plugin callback before returning (teleport, damage, placing blocks, executing commands, IPC and the like) stay `async`. A plugin blocked in a synchronous call cannot be re-entered, so if that callback belonged to the same plugin the server would hang. For the same reason, do not add such a function to the list. The same applies to `has_permission` inside a plugin that handles the permission check event itself: it must not call it from `on_load` or from that handler.

## Blueberry plugins

A plugin declares itself Blueberry by using `register_blueberry_plugin!` (crate `blueberry-plugin-api`) instead of `register_plugin!`. The macro exports `blueberry:plugin/metadata`, and that alone identifies it: `/plugins` lists Blueberry and Pumpkin plugins in separate groups. The file may end in `.wasm` or `.bbmc`; both load the same way, and `.bbmc` only helps whoever organizes the files.

Today only Pumpkin plugins built with the SDK of this repository load. A plugin built with the official SDK is rejected, because the Blueberry extensions changed the `pumpkin:plugin` package.
