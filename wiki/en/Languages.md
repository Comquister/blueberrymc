# Plugins in other languages

**English** · [Português](../pt-BR/Languages.md)

Rust is the only language with an SDK. The [agent guide](../../AGENTS.md) has the Rust example. This page has the smallest plugin that loads in JavaScript and in Python, both tested on the `build-88` release with a command from the console. Events and a real player were not tested.

| Language | Tool | Result |
|---|---|---|
| JavaScript | componentize-qjs 0.7.0 | works, 4.2 MB, 4 s on the first start and 0.1 s after |
| Python | componentize-py 0.26.0 | works, 43.7 MB, more than 10 s on the first start and 0.2 s after |
| Go | componentize-go 0.5.4 | the generated code does not compile, see below |
| C, C++, C#, others | | not tested |

Without an SDK you call the WIT functions directly and export every function of the plugin interface, including the ones you do not use. Handlers are numbers: you pick an id when you register a command or an event, and the server calls `handle-command` or `handle-event` with it.

## The WIT folder

Both languages need the interface next to the code. With a checkout of this repository where `scripts/apply.sh` has run, at the tag of your server:

```sh
mkdir -p wit/deps
cp -r ../blueberrymc/Pumpkin/crates/pumpkin-plugin-wit/v0.2 wit/deps/pumpkin
cp -r ../blueberrymc/Pumpkin/crates/pumpkin-plugin-wit/blueberry-v0.1 wit/deps/blueberry
```

`wit/world.wit`:

```wit
package local:my-plugin;

world my-plugin {
    include pumpkin:plugin/plugin@0.2.1;
    include blueberry:plugin/blueberry-plugin@0.1.0;
}
```

The second `include` is what declares the plugin as Blueberry. Copy the folder again and rebuild when you update the server.

## JavaScript

`plugin.js`:

```js
import logging from "pumpkin:plugin/logging@0.2.1";
import command from "pumpkin:plugin/command@0.2.1";
import text from "pumpkin:plugin/text@0.2.1";

const HELLO = 1;

// One object answers for both metadata interfaces, Pumpkin's and Blueberry's.
export const metadata = {
  getMetadata: () => ({
    name: "js-plugin", version: "0.1.0", authors: [], description: "Says hello",
    dependencies: [], permissions: [],
  }),
  experimentalAreas: () => [],
};
export function initPlugin() {}
export async function onLoad(context) {
  context.registerPermission({
    node: "js-plugin:hello", description: "Use /hellojs", default: { tag: "allow" }, children: [],
  });
  const hello = new command.Command(["hellojs"], "Says hello");
  hello.executeWithHandlerId(HELLO);
  await context.registerCommand(hello, "js-plugin:hello");
  logging.log("info", "js-plugin loaded");
}
export async function onUnload() {}
export async function handleCommand(id, sender) {
  if (id === HELLO) sender.sendMessage(text.TextComponent.text("Hello from JavaScript"));
  return 1;
}
export async function handleEvent() {}
export async function handleCommandSuggestion() { return { start: 0, length: 0, values: [] }; }
export async function handleTask() {}
export async function handleIpcMessage() { throw "not supported"; }
export async function handleAiGoalCanStart() { return false; }
export async function handleAiGoalShouldContinue() { return false; }
export async function handleAiGoalStart() {}
export async function handleAiGoalTick() {}
export async function handleAiGoalStop() {}
export async function handleGeneratePhase() {}
```

```sh
npm install componentize-qjs@0.7.0
npx componentize-qjs --wit wit --js plugin.js -n my-plugin -o js-plugin.wasm
```

## Python

`app.py`. Each class needs both the decorator and the generated base class:

```python
import wit
from componentize_py_types import Err
from wit.exports import blueberry, pumpkin
from wit.exports.blueberry.plugin_v0_1 import metadata as blueberry_metadata
from wit.exports.pumpkin.plugin_v0_2 import metadata, gametest_callbacks
from wit.imports.pumpkin.plugin_v0_2 import command, logging, permission, text

HELLO = 1


@metadata.guest
class Metadata(pumpkin.plugin_v0_2.Metadata):
    def get_metadata(self):
        return metadata.PluginMetadata(
            name="py-plugin", version="0.1.0", authors=[], description="Says hello",
            dependencies=[], permissions=[])


@blueberry_metadata.guest
class Blueberry(blueberry.plugin_v0_1.Metadata):
    def experimental_areas(self):
        return []


@gametest_callbacks.guest
class Gametest(pumpkin.plugin_v0_2.GametestCallbacks):
    def invoke_void(self, callback): pass
    def invoke_test(self, callback, test): pass
    async def invoke_async_test(self, callback, test): pass
    def invoke_block_predicate(self, callback, permutation): return False
    def invoke_entity_predicate(self, callback, entity): return False


@wit.guest
class Plugin(wit.WorldExports):
    def init_plugin(self): pass

    async def on_load(self, context):
        context.register_permission(permission.Permission(
            node="py-plugin:hello", description="Use /hellopy",
            default=permission.PermissionDefault_Allow(), children=[]))
        hello = command.Command(["hellopy"], "Says hello")
        hello.execute_with_handler_id(HELLO)
        await context.register_command(hello, "py-plugin:hello")
        logging.log(logging.Level.INFO, "py-plugin loaded")

    async def on_unload(self, context): pass

    async def handle_command(self, command_id, sender, server, args):
        if command_id == HELLO:
            sender.send_message(text.TextComponent.text("Hello from Python"))
        return 1

    async def handle_event(self, event_id, server, event): pass
    async def handle_command_suggestion(self, handler_id, sender, server, request):
        return command.CommandSuggestions(0, 0, [])
    async def handle_task(self, handler_id, server): pass
    async def handle_ipc_message(self, sender, message): raise Err("not supported")
    async def handle_ai_goal_can_start(self, goal_id, server, entity): return False
    async def handle_ai_goal_should_continue(self, goal_id, server, entity): return False
    async def handle_ai_goal_start(self, goal_id, server, entity): pass
    async def handle_ai_goal_tick(self, goal_id, server, entity): pass
    async def handle_ai_goal_stop(self, goal_id, server, entity): pass
    async def handle_generate_phase(self, generator_id, phase, chunk): pass
```

```sh
python3 -m venv .venv && . .venv/bin/activate
pip install componentize-py==0.26.0
componentize-py -d wit -w my-plugin componentize app -o py-plugin.wasm
```

## Go

Since `build-83` the server loads plugins that import WASI 0.2, which is what Go's tools produce. What stops Go is the tool: `componentize-go` 0.5.4 generates code that does not compile for this interface (a type with more than 127 cases, and a repeated name). With that code fixed by hand, a plugin loaded and answered a command on `build-88`. A callback that waits in a WASI 0.2 plugin holds up every plugin until it goes on, so keep such waits short. On `build-83` such a wait could freeze every plugin until the server was restarted ([issue #90](https://github.com/Comquister/blueberrymc/issues/90)).
