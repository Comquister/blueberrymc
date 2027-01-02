# blueberrymc

[Português](README.ptbr.md) · **English**

Patches for [Pumpkin](https://github.com/Pumpkin-MC/Pumpkin), the Minecraft server written in Rust: fixes, performance work and extra hooks for people building servers on top of it.

## Why this exists

To be honest: this is a fork of Pumpkin that the owner, Comquister, made to build his own servers.

- **The API was missing things.** Several things his plugins needed to do were not possible in Pumpkin yet, so he opened the hooks himself.
- **It needed more performance** than Pumpkin gave.
- **He wanted the plugins shipped with the server**, without distributing them separately. The plugins are his and are not in this repository, nor is the part that embeds them in the executable.

Also to be honest: **the code here was written mostly with AI.** Keep that in mind before using it for anything important.

This is not an official Pumpkin project. If it is useful to you too, feel free to use it, and **anyone who wants to help is welcome**: open an issue or a pull request. The [wiki](wiki/en/Home.md) explains where to start.

## Writing a plugin

[`AGENTS.md`](AGENTS.md) is the guide for writing Blueberry plugins, made for AI agents and useful to people: start from an empty folder, permissions, performance, testing, and what to do when the API is missing something. Point your agent at it. Besides Rust, [JavaScript and Python](wiki/en/Languages.md) also work.

## Download

The [latest Release](https://github.com/Comquister/blueberrymc/releases/latest) has the executable for Linux and Windows. GitHub Actions publishes a new one for every change on `main` that passes the tests and builds.

Fixed links:

- [Linux x64](https://github.com/Comquister/blueberrymc/releases/latest/download/blueberrymc-linux-x64) (after downloading: `chmod +x blueberrymc-linux-x64`)
- [Windows x64](https://github.com/Comquister/blueberrymc/releases/latest/download/blueberrymc-windows-x64.exe)

## Build

Needs `git`, stable Rust and a bash shell (Git Bash on Windows).

```sh
bash scripts/build.sh
```

The result is in `Pumpkin/target/release/`.

## Create or change a patch

1. `bash scripts/apply.sh` creates `Pumpkin/` with one commit per patch.
2. Make your change there and commit it (or `git rebase -i` to edit an old patch).
3. `bash scripts/rebuild.sh` regenerates the `patches/` folder.
4. Commit `patches/` here.

`apply.sh` recreates the `blueberry` branch from scratch, so run `rebuild.sh` before applying again. Patches carry the commit author's name and email.

## Update Pumpkin

With the patches applied:

```sh
cd Pumpkin
git fetch origin
old=$(cat ../upstream-commit.txt)
git rebase --onto origin/master "$old" blueberry
git rev-parse origin/master > ../upstream-commit.txt
cd .. && bash scripts/rebuild.sh
```

## What is in it

Patches live in [`patches/`](patches), one folder per category (`ganchos` = hooks, `desempenho` = performance, `motor` = engine, `correcoes` = fixes). What each one contains is in [`PATCHES.md`](PATCHES.md) (in Portuguese).

Order matters: each patch depends on the previous ones, so the number in the file name sets the apply order, even across folders.

Pumpkin's WebAssembly plugin host is still included.

## Next step: hooks in WebAssembly

Many of the new hooks are only available, for now, to the server's own Rust code or native plugins. Taking one to WebAssembly plugins means touching:

1. the WIT interface in `crates/pumpkin-plugin-wit`;
2. the event conversion in `crates/pumpkin-wasm-host/src/events`;
3. the plugin API in `crates/pumpkin-plugin-api`.

## License

GPL-3.0, same as Pumpkin.
