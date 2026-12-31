#!/usr/bin/env bash
# Applies the patches and builds the server.
set -euo pipefail
cd "$(dirname "$0")/.."
bash scripts/apply.sh
cd Pumpkin
cargo build --release --locked --bin pumpkin
