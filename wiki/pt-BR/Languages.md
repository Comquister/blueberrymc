# Plugins em outras linguagens

[English](../en/Languages.md) · **Português**

Rust é a única linguagem com SDK. O [guia para agentes](../../AGENTS.md) (em inglês) tem o exemplo em Rust. Esta página tem o menor plugin que carrega em JavaScript e em Python, os dois testados na versão `build-88` com um comando pelo console. Eventos e jogador de verdade não foram testados.

| Linguagem | Ferramenta | Resultado |
|---|---|---|
| JavaScript | componentize-qjs 0.7.0 | funciona, 4,2 MB, 4 s na primeira vez que o servidor liga e 0,1 s depois |
| Python | componentize-py 0.26.0 | funciona, 43,7 MB, mais de 10 s na primeira vez que o servidor liga e 0,2 s depois |
| Go | componentize-go 0.5.4 | o código gerado não compila, veja abaixo |
| C, C++, C#, outras | | não testadas |

Sem SDK, você chama as funções do WIT direto e exporta todas as funções da interface de plugin, inclusive as que não usa. Cada tratador é um número: você escolhe um id ao registrar um comando ou evento, e o servidor chama `handle-command` ou `handle-event` com ele.

## A pasta do WIT

As duas linguagens precisam da interface ao lado do código. Com uma cópia deste repositório em que `scripts/apply.sh` já rodou, na mesma versão do seu servidor:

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

O segundo `include` é o que declara o plugin como Blueberry. Copie a pasta de novo e recompile quando atualizar o servidor.

## JavaScript

`plugin.js`. Um objeto só responde pelas duas interfaces de metadados, a do Pumpkin e a do Blueberry:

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

`app.py`. Cada classe precisa do decorador e da classe base gerada:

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

Desde a `build-83` o servidor carrega plugins que importam a WASI 0.2, que é o que as ferramentas de Go geram. O que impede o Go é a ferramenta: o `componentize-go` 0.5.4 gera código que não compila para esta interface (um tipo com mais de 127 casos e um nome repetido). Com esse código corrigido à mão, um plugin carregou e respondeu a um comando na `build-88`. Um callback que espera em um plugin WASI 0.2 segura todos os plugins até continuar, então mantenha essas esperas curtas. Na `build-83` essa espera podia travar todos os plugins até o servidor ser reiniciado ([issue #90](https://github.com/Comquister/blueberrymc/issues/90)).
