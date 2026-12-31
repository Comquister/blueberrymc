# Working on the patches

Needs `git`, stable Rust and bash (Git Bash on Windows).

1. `bash scripts/apply.sh` clones Pumpkin at the base in `upstream-commit.txt` and applies the patches, one commit each, on the `blueberry` branch.
2. Edit in `Pumpkin/` and commit. Use messages like `category: subject`, with category `ganchos`, `desempenho`, `motor` or `correcoes`.
3. `bash scripts/rebuild.sh` regenerates `patches/` in category folders and `PATCHES.md`.
4. Commit `patches/` and `PATCHES.md` here.

`bash scripts/build.sh` applies and builds. GitHub Actions tests and builds Linux and Windows on every push to `main` and publishes a Release.

The number in the file name sets the apply order; a patch depends on the earlier ones, even in another folder.

## Updating Pumpkin
See "Update Pumpkin" in the [README](../../README.md). Expect conflicts: Pumpkin moved world processing to parallel regions, which overlaps part of the performance patches.
