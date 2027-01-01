# Taking a hook to WebAssembly

1. Declare the function or event in the WIT interface in `crates/pumpkin-plugin-wit`.
2. Convert the server event in `crates/pumpkin-wasm-host/src/events`.
3. Expose it in the plugin API in `crates/pumpkin-plugin-api`.
4. Test: the WASM component tests need the `wasm32-wasip3` target (`rustup target add wasm32-wasip3`).

What is missing is listed in [issue #1](https://github.com/Comquister/blueberrymc/issues/1). One important point: many WIT functions are `async`, which forces plugins to rewrite synchronous code.

## Synchronous calls

In the Rust SDK, the functions that only read or write state (items, inventories, menus, boss bars, recipes, packets to a player) are plain functions, with no `.await`. The WIT still declares them `async func`; the list is the `sync:` option of `wit_bindgen::generate!` in `crates/pumpkin-plugin-api/src/lib.rs`.

Functions that can run a plugin callback before returning (teleport, damage, placing blocks, executing commands, IPC and the like) stay `async`. A plugin blocked in a synchronous call cannot be re-entered, so if that callback belonged to the same plugin the server would hang. For the same reason, do not add such a function to the list. The same applies to `has_permission` inside a plugin that handles the permission check event itself: it must not call it from `on_load` or from that handler.

## Blueberry plugins

A plugin declares itself Blueberry by using `register_blueberry_plugin!` (crate `blueberry-plugin-api`) instead of `register_plugin!`. The macro exports `blueberry:plugin/metadata`, and that alone identifies it: `/plugins` lists Blueberry and Pumpkin plugins in separate groups. The file may end in `.wasm` or `.bbmc`; both load the same way, and `.bbmc` only helps whoever organizes the files.

Today only Pumpkin plugins built with the SDK of this repository load. A plugin built with the official SDK is rejected, because the Blueberry extensions changed the `pumpkin:plugin` package.

## What only a client sees

The `client-view` interface shows virtual entities (displays, interactions, item frames and the like) and overridden state to the Java players you list, without changing anything on the server. The host encodes the packets, so a plugin never deals with metadata indexes. Nothing is sent again by itself: after a player joins, changes world or walks back into range, send it again. Bedrock players are skipped.

## Other additions

- `command-node.require-permission`: hides a subcommand from senders without the permission.
- `context.get-config-folder`: `configs/<plugin>/`, mounted as `config/` in the sandbox, with the same permissions as the data folder.
- `player`: permission nodes by prefix, command tree refresh, ender chest rows, view limit, die on leave, hidden from the server list, tab list listed.
- `server`: distance limits, mob limits, process memory.

The teleport cause of `player-teleport-event` is in the event's `teleport-details`, and the block list of `block-explode-event` can already be edited.
