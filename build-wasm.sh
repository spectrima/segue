#!/bin/sh
set -e
cd "$(dirname "$0")"
home="${CARGO_HOME:-$HOME/.cargo}"
flags="\"--remap-path-prefix=$HOME=/home\",\"--remap-path-prefix=$PWD=/segue\",\"--remap-path-prefix=$(rustc --print sysroot)=/rust\",\"--remap-path-prefix=$home=/cargo\""
cargo build --config "target.wasm32-unknown-unknown.rustflags=[$flags]" --lib --target wasm32-unknown-unknown --release "$@"
mkdir -p dist
cp target/wasm32-unknown-unknown/release/segue.wasm dist/segue.wasm
if grep -a -q -e "$HOME" -e "$(id -un)" dist/segue.wasm; then
  echo "dist/segue.wasm contains a local path or username" >&2
  exit 1
fi
ls -l dist/segue.wasm
