# Levar um gancho ao WebAssembly

1. Declare a função ou o evento na interface WIT em `crates/pumpkin-plugin-wit`.
2. Converta o evento do servidor em `crates/pumpkin-wasm-host/src/events`.
3. Exponha na API do plugin em `crates/pumpkin-plugin-api`.
4. Teste: os testes de componente WASM precisam do alvo `wasm32-wasip3` (`rustup target add wasm32-wasip3`).

A lista do que falta está na [issue #1](https://github.com/Comquister/blueberrymc/issues/1). Um ponto importante: muitas funções do WIT são `async`, o que força plugins a reescreverem código síncrono.

## Filtro de chunks (anti X-ray)

`context.register_chunk_filter(rules)` esconde estados de bloco enquanto estão enterrados (os seis vizinhos são cubos opacos inteiros) e os mostra quando uma mudança ao lado os descobre. Cada regra lista os ids escondidos, o substituto e uma faixa de altura. O próprio servidor aplica as regras, então os chunks são montados sem chamar o plugin e todos os jogadores veem o mesmo. Só clientes Java; chunks já enviados ficam como estavam.
