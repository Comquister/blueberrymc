# Levar um gancho ao WebAssembly

1. Declare a função ou o evento na interface WIT em `crates/pumpkin-plugin-wit`.
2. Converta o evento do servidor em `crates/pumpkin-wasm-host/src/events`.
3. Exponha na API do plugin em `crates/pumpkin-plugin-api`.
4. Teste: os testes de componente WASM precisam do alvo `wasm32-wasip3` (`rustup target add wasm32-wasip3`).

A lista do que falta está na [issue #1](https://github.com/Comquister/blueberrymc/issues/1). Um ponto importante: muitas funções do WIT são `async`, o que força plugins a reescreverem código síncrono.
