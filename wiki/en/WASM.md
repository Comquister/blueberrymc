# Taking a hook to WebAssembly

1. Declare the function or event in the WIT interface in `crates/pumpkin-plugin-wit`.
2. Convert the server event in `crates/pumpkin-wasm-host/src/events`.
3. Expose it in the plugin API in `crates/pumpkin-plugin-api`.
4. Test: the WASM component tests need the `wasm32-wasip3` target (`rustup target add wasm32-wasip3`).

What is missing is listed in [issue #1](https://github.com/Comquister/blueberrymc/issues/1). One important point: many WIT functions are `async`, which forces plugins to rewrite synchronous code.
