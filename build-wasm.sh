#!/bin/bash
set -e

echo "Building WASM module for json2rdf..."

# Build the Rust library targeting WebAssembly
echo "Step 1: Compiling Rust to WASM..."
cargo build --target wasm32-unknown-unknown --release --features wasm

# Run wasm-bindgen to generate JavaScript bindings
echo "Step 2: Generating JavaScript bindings with wasm-bindgen..."
WASM_FILE="target/wasm32-unknown-unknown/release/json2rdf.wasm"
PKG_DIR="target/wasm32-unknown-unknown/release/pkg"

wasm-bindgen "$WASM_FILE" --out-dir "$PKG_DIR" --target web

# Create static directory if it doesn't exist
mkdir -p static

# Copy the generated files to static directory
echo "Step 3: Copying generated files to static directory..."
cp "$PKG_DIR/json2rdf_bg.wasm" static/json2rdf.wasm
cp "$PKG_DIR/json2rdf.js" static/json2rdf.js
cp "$PKG_DIR/json2rdf.d.ts" static/json2rdf.d.ts
cp "$PKG_DIR/json2rdf_bg.wasm.d.ts" static/json2rdf_bg.wasm.d.ts

echo "✓ WASM build complete!"
echo "  - WASM module: static/json2rdf.wasm"
echo "  - JavaScript bindings: static/json2rdf.js"
echo ""
echo "You can now start the Flask server with:"
echo "  python app.py"
echo "or"
echo "  uv run app.py"
