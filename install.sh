#!/usr/bin/env bash
set -euo pipefail

PREFIX="${PREFIX:-$HOME/.local}"
BIN_DIR="$PREFIX/bin"

echo "Building satty..."
cargo build --release

echo "Installing binaries to $BIN_DIR..."
mkdir -p "$BIN_DIR"
cp target/release/satty "$BIN_DIR/satty"
cp bin/screenshot-satty "$BIN_DIR/screenshot-satty"
chmod +x "$BIN_DIR/satty" "$BIN_DIR/screenshot-satty"

echo "Installed successfully."
echo "Ensure $BIN_DIR is in your PATH."
