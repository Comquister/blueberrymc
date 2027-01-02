# Taking a hook to WebAssembly

1. Declare the function or event in the WIT interface in `crates/pumpkin-plugin-wit`.
2. Convert the server event in `crates/pumpkin-wasm-host/src/events`.
3. Expose it in the plugin API in `crates/pumpkin-plugin-api`.
4. Test: the WASM component tests need the `wasm32-wasip3` target (`rustup target add wasm32-wasip3`).

What is missing is listed in [issue #1](https://github.com/Comquister/blueberrymc/issues/1). One important point: many WIT functions are `async`, which forces plugins to rewrite synchronous code.

## Synchronous calls

In the Rust SDK, the functions that only read or write state (items, inventories, menus, boss bars, recipes, packets to a player) are plain functions, with no `.await`. The WIT still declares them `async func`; the list is the `sync:` option of `wit_bindgen::generate!` in `crates/pumpkin-plugin-api/src/lib.rs`.

Functions that can run a plugin callback before returning (teleport, damage, placing blocks, executing commands, IPC and the like) stay `async`. A plugin blocked in a synchronous call cannot be re-entered, so if that callback belonged to the same plugin the server would hang. For the same reason, do not add such a function to the list. The same applies to `has_permission` inside a plugin that handles the permission check event itself: it must not call it from `on_load` or from that handler.

A few functions that are plain in the WIT cause an event too, such as `apply-knockback`, `open-sign-editor`, `set-server-links` and `remove-block-entity` (which closes the open menus of the block). The event goes to the listeners of every other plugin, but not to one of the plugin that made the call: it cannot run until the call returns. The log says so once per listener.

## Blueberry plugins

A plugin declares itself Blueberry by using `register_blueberry_plugin!` (crate `blueberry-plugin-api`) instead of `register_plugin!`. The macro exports `blueberry:plugin/metadata`, and that alone identifies it: `/plugins` lists Blueberry and Pumpkin plugins in separate groups. The file may end in `.wasm` or `.bbmc`; both load the same way, and `.bbmc` only helps whoever organizes the files.

Today only Pumpkin plugins built with the SDK of this repository load. A plugin built with the official SDK is rejected, because the Blueberry extensions changed the `pumpkin:plugin` package.

## What only a client sees

The `client-view` interface shows virtual entities (displays, interactions, item frames and the like) and overridden state to the Java players you list, without changing anything on the server. The host encodes the packets, so a plugin never deals with metadata indexes. Nothing is sent again by itself: after a player joins, changes world or walks back into range, send it again. Bedrock players are skipped.

## Other additions

- `server.may-use` with `player-use-check-event`: the pair of `may-build` for opening and clicking.
- `server.may-damage` with `player-damage-check-event` (registered by name): whether a player may hurt an entity, before an effect, a push or a fire that is no hit. Between players the server answers first, by `[pvp]`, the `pvp` game rule and the friendly fire of the team.
- `living-entity.damage-by`: `damage` with an author. Fires `entity-damage-by-entity-event`, credits the kill (to the shooter, when the author is a projectile) and follows the same rules between players.
- `entity.get-arrow-data` and `set-arrow-data`: base damage, pierce level, who can pick it up and whether it is critical, for an arrow that is already in the world.
- `server.send-system-message-to`: one message to many players, encoded once.
- `world.set-placed-by-player`: marks a block as placed by a player (a generator's stone).
- `context.register-packet-handler` (`register_packet_event_handler` in the SDK): `packet-received-event` only for the Java play packets named, filtered by the host.
- `natural-monster-spawn-event`: cancellable, keeps natural monsters off a place. `world.wake-redstone`: redstone in a chunk reads its signal again after `redstone-signal-event` held it back.
- `i18n.add-item-text-components`: item texts as styled components, with `%s` inside any text run.
- `java-player.show-dialog-with-layout`: button columns, body width and a separate exit button. Dialogs from plugins now reach the client (`show-dialog` never sent them). Inputs are keyed `input0`, `input1`, in order.
- `client-view.show-advancements` / `hide-advancements`: advancements only some players see. `client-override.invisible`: hides the player's own body, for a client-only bed. `java-player.reset-flying-time`: for screens that freeze movement in the air. The client's chat mode is in `get-settings`, and a client-side time is `set-player-time`.
- `player.set-spawn-rules`: natural spawning around one player. `player.open-crafting-table`: a crafting table with no block. `player-spawn-location-event` carries `target-world` and `rotation`.
- `player.get-profile-property` / `set-profile-properties` (others see the change) and `item-stack.set-profile` for player heads.
- `server.get-offline-inventory` / `set-offline-inventory`: inventory, armor, off hand and ender chest of someone not in the server, by UUID. Writing takes the `revision` that was read; if the player came in or the items changed, nothing is written. For players who are online, the `player-inventory-change` event names the slots that changed each tick.
- `block-redstone-event` also fires when a repeater, comparator, observer or torch switches on or off; cancelling keeps the state. Pistons already have their own extend event.
- `block-place-event` carries `item` and `hand`, and a plugin may set `block-entity-nbt` for the new block.
- `container-block-entity.replace-stack` and `take-stack`: change a slot in one step, with no hopper or player in between.
- `player.save-data`: writes the player's file now. `player.can-see-entity`: whether the server shows the entity to that player.
- `server.set-custom-payload-limit`: allows plugin messages above 32767 bytes on a channel (up to 1 MiB).
- Performance: `server.set-generation-limit`, `set-idle-chunk-compression`, `get-plugin-load-times`, `set-slow-task-threshold` / `take-slow-tasks`, and `entity.get-armor-stand-marker`.
- `server.clear-on-next-start` (permission `server.reset-files`): deletes server files at the next start, before worlds are read.
- `server.move-on-next-start` (same permission): moves server files at the next start, all or none, even if the server dies half way; `get-last-moves` tells how it went. With `server.read-files`, a plugin reads the whole server directory in `server/`, secrets included.
- Bulk edits: `world.get-chunk-section`, `set-block-states`, `set-block-states-known-shape`, `set-biome-raw-id`, `server.get-biome-names`, `entity.to-nbt` and `world.spawn-entity-from-nbt`.
- Background sockets: `server.listen-udp` / `listen-tcp` (in the SDK, `sockets::listen_udp` and `listen_tcp`) open a port the server reads for the plugin. When something arrives the handler runs at once, off the tick, and uses `socket-events`, `socket-send` and `socket-close`. Needs `network.udp` or `network.tcp`; with `loopback_only` it listens on 127.0.0.1 only.
- Programs beside the server, such as a tunnel: `server.start-program` (in the SDK, `programs::start`) starts one that the owner named for the plugin in `blueberry.yml` (see [Differences](Differences.md#programs-a-plugin-may-start)). The handler runs when it writes a line or ends, and uses `program-events`; `stop-program` ends it, as does unloading the plugin or stopping the server. Needs `server.run-programs`. Secrets go in `environment`, not in `arguments`.
- `server.reserve-note-block-states`: note block states handed to custom blocks, inert from then on. `server.set-join-resource-pack`: changes at runtime the Java resource pack offered to joining players.
- `client-view.set-chunk-mask` decides what Java clients are shown of a chunk (whole sections or single blocks, without block light). The server keeps the answer and applies it by itself to chunk packets, block changes and block entities; `reveal-blocks`, `conceal-blocks`, `resend-chunk` and `take-masked-changes` keep it up to date per player. Set it in a blocking `chunk-send` handler to mask the first packet. One plugin at a time.
- `client-view.set-entity-gate` stops sending entities beyond a distance until `set-entity-shown` allows each one; `set-sees-all-entities` exempts a player.
- `server.get-offline-player` reads the experience, dimension, position, rotation, health and last-seen time of a player who is not in the server; `set-offline-experience` replaces the experience if it did not change since it was read.
- `player.open-inventory-of` opens a window over the inventory (armor and off hand included) or ender chest of another player, online or not, by UUID. They are the items themselves: clicks are applied between ticks, so an item is never in two places, and each click on someone who is away is written to their file. `inventory-window-change` tells what changed, `inventory-window-close` when it ends, including because the owner came in or left. Bedrock viewers can look but not change.
- `client-view.dress-entities` sets the pose, base flags (on fire, crouching and so on), silence, skin layers and equipment of virtual entities, for client-only characters.
- Stopping the server: everything is saved before the plugins are unloaded, and again after. `on-unload` has 30 seconds, and work it did not wait for has 5 more; then the server drops what the plugin still runs, names it in the log and goes on.
- Waiting does not hold up other plugins: while a callback only waits for a WASI timer or for the answer to an HTTP request, callbacks of other plugins run. Computing, reading the body of an answer and sockets still hold them up, and so does calling another plugin that waits; start those with `spawn_local` and return. Other callbacks of the same plugin may run during the wait. The log names a plugin whose callback kept the others waiting for a second or more.
- WASI 0.2: plugins built by tools that have yet to move to WASI 0.3, such as Go, load too. The plugin's permissions cover both versions alike. A callback that waits on WASI 0.2 holds up the callbacks of every plugin until it goes on, so keep such waits short.
- `chunk-save-event` fires once the terrain of a chunk is on disk. It is a notice: it does not hold the save, cancelling it does nothing, and it does not fire for the last save while the server stops. `world.read-saved-chunk` reads a saved chunk without loading it; a section of a single state comes as that one state. `client-view.is-block-hidden` tells whether the anti X-ray hides a block from a player.
- `context.register-packet-version-handler`: the packets, sent or received, of the Java clients on the versions you name. The packets of everyone else never reach the plugin.
- Custom items: `player.use-held-item` and `player.use-held-item-on` click for a Java client that keeps the click to itself, because the block it aims at reacts to clicks. They fire the events of a click, so a handler of `player-interact-event` must not answer its own. `player-pick-block-event` changes what a player gets from picking a block. `server.register-custom-items` is the function of `context`, for items that change while the server runs.
- `server.set-join-bedrock-packs`: the Bedrock resource packs offered to joining players, by their path in the data folder of the plugin. The id and version come from the manifest. Give a pack that changes another version, or clients keep the old one.
- Recipes with custom items: `grid-craft-event` decides what a grid makes, from the whole stacks. `server.set-book-recipes` describes the same recipes for the recipe book, `player.give-book-recipes` shows them to a Java player on 1.21.2 or newer, and a click fires `player-recipe-book-click-event` with your own id. Answer it with `player.fill-crafting-grid` and, if something is missing, `player.show-ghost-recipe`.
- Worlds: `server.open-world` opens a world in its own folder or as one more dimension of the main world, with the name of its dimension, its seed, chunk format and terrain (the game's, a single biome, flat or empty, or a generator a plugin named with `server.register-world-generator`). `server.get-saved-worlds` lists those on disk, so a folder put there can be opened. After `unload-world`, `server.delete-world-files` (permission `server.delete-worlds`) deletes one while the server runs, and the place is free at once. Named generators and the seed of a dimension of the main world are not saved: give them every time.
- `player.last-plugin-write` tells which plugin last changed the items of a player and how many ticks ago, for a handler of `player-inventory-change-event` that wants to know who did it. `player-inventory.get-cursor-item` reads the stack on the cursor. `server.get-world-folder` is the folder of the main world, which a plugin with `server.read-files` finds in `server/`.
- Events that are not in `event-type` are registered by name, with `context.register-named-event`. The Rust SDK does it for you.
- `java-player.try-send-packet` (and the bedrock one): like `send-packet`, but returns why a packet could not be sent. `send-packet` now logs it instead of dropping it in silence. Team, objective, score and time packets can now be sent.
- `command-node.require-permission`: hides a subcommand from senders without the permission.
- `context.get-config-folder`: `configs/<plugin>/`, mounted as `config/` in the sandbox, with the same permissions as the data folder.
- `player`: permission nodes by prefix, command tree refresh, ender chest rows, view limit, die on leave, hidden from the server list, tab list listed.
- Structures and biomes of a plugin: `server.register-worldgen-files` takes the files of a datapack (structure templates, template pools, processor lists, jigsaw structures, structure sets, loot tables, block and biome tags), all or none, and a `layer-builder` puts the structure sets and the game's placed features in a world with `world.set-built-layer`. `server.register-worldgen-biome` registers a biome that generates like one of the game, for the layer and the structures to name. The generation threads never call the plugin.
- `world.get-structure-ids`, `world.find-structure` and `world.get-chunk-structures`: which structures a world has, where the nearest start is and which pieces reach into a loaded chunk. `/locate structure` finds the added ones too. A worldgen worker reads the pieces of its chunk with `chunk.get_structures()`.
- `server`: distance limits, mob limits, process memory.

The teleport cause of `player-teleport-event` is in the event's `teleport-details`, and the block list of `block-explode-event` can already be edited.
