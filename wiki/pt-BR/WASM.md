# Levar um gancho ao WebAssembly

1. Declare a função ou o evento na interface WIT em `crates/pumpkin-plugin-wit`.
2. Converta o evento do servidor em `crates/pumpkin-wasm-host/src/events`.
3. Exponha na API do plugin em `crates/pumpkin-plugin-api`.
4. Teste: os testes de componente WASM precisam do alvo `wasm32-wasip3` (`rustup target add wasm32-wasip3`).

A lista do que falta está na [issue #1](https://github.com/Comquister/blueberrymc/issues/1). Um ponto importante: muitas funções do WIT são `async`, o que força plugins a reescreverem código síncrono.

## Filtro de chunks (anti X-ray)

`context.register_chunk_filter(rules)` esconde estados de bloco enquanto estão enterrados (os seis vizinhos são cubos opacos inteiros) e os mostra quando uma mudança ao lado os descobre. Cada regra lista os ids escondidos, o substituto e uma faixa de altura. O próprio servidor aplica as regras, então os chunks são montados sem chamar o plugin e todos os jogadores veem o mesmo. Só clientes Java; chunks já enviados ficam como estavam.

## Chamadas síncronas

No SDK de Rust, as funções que só leem ou escrevem estado (itens, inventários, menus, barras de chefe, receitas, pacotes para um jogador) são funções comuns, sem `.await`. O WIT continua a declará-las como `async func`; a lista é a opção `sync:` de `wit_bindgen::generate!` em `crates/pumpkin-plugin-api/src/lib.rs`.

As funções que podem chamar um plugin de volta antes de retornar (teleporte, dano, colocar blocos, executar comandos, IPC e parecidas) continuam `async`. Um plugin parado numa chamada síncrona não pode ser chamado de novo, então se esse retorno fosse do mesmo plugin o servidor travaria. Pelo mesmo motivo, não acrescente uma função dessas à lista. O mesmo vale para `has_permission` num plugin que trata o próprio evento de checagem de permissão: ele não deve chamá-la no `on_load` nem nesse tratador.

## Plugins Blueberry

Um plugin se declara Blueberry usando `register_blueberry_plugin!` (crate `blueberry-plugin-api`) no lugar de `register_plugin!`. A macro exporta `blueberry:plugin/metadata`, e é só isso que o identifica: o `/plugins` lista os plugins Blueberry e os Pumpkin em grupos separados. O arquivo pode terminar em `.wasm` ou em `.bbmc`; os dois carregam da mesma forma, e `.bbmc` serve apenas para quem organiza os arquivos.

Hoje só carregam os plugins Pumpkin compilados com o SDK deste repositório. Um plugin compilado com o SDK oficial é recusado, porque as extensões do Blueberry alteraram o pacote `pumpkin:plugin`.
