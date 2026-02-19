# JSON to RDF Web Server

A minimal Flask web server that serves a browser-based WASM application for JSON/document to RDF conversion.

The browser loads the compiled Rust WASM module and performs all conversions client-side, supporting 56+ file formats (PDF, Office docs, images, archives, email, and more) via Kreuzberg.

## Quick Start

### Prerequisites

- Python 3.11+
- `uv` package manager (https://docs.astral.sh/uv/)
- Rust (for building WASM module)

### Setup

1. **Build the WASM module**:

```bash
./build-wasm.sh
```

This script will:
- Compile the Rust library to WebAssembly
- Generate JavaScript bindings with `wasm-bindgen`
- Copy all generated files to the `static/` directory

2. **Install Python dependencies and run Flask**:

```bash
uv run app.py
```

### Running the Server

```bash
python app.py
```

Or with uv:

```bash
uv run app.py
```

The server will start at `http://127.0.0.1:5000`

## Features

- **Drag & Drop Upload**: Drop any file type onto the upload area
- **Browser-Based Conversion**: All processing happens client-side via WASM
- **56+ Format Support**: PDF, Office (Word/Excel/PowerPoint), images, archives, email, and more
- **Real-time Processing**: Fast, local conversion with no uploads to server
- **Copy to Clipboard**: Quick copy of RDF output
- **Responsive UI**: Works on desktop and mobile

## File Structure

```
.
├── app.py                           # Flask web server (serves static files & WASM)
├── pyproject.toml                   # Python dependencies
├── templates/
│   └── index.html                   # Web interface (Tailwind CSS + WASM JS)
└── target/wasm32-unknown-unknown/
    └── release/
        └── json2rdf.wasm            # Compiled WASM module (built by cargo)
```

## How It Works

1. **Build Phase**: `cargo build --target wasm32-unknown-unknown --release --features document-extraction` compiles the Rust library to WASM
2. **Server Start**: Flask starts and serves `index.html` and the WASM module
3. **Browser Load**: Browser loads the HTML page and WASM module
4. **User Upload**: User drops/selects a file
5. **Client Conversion**: Browser's JavaScript calls the WASM module's conversion functions
6. **Display Result**: RDF output is displayed and can be copied

## Configuration

Edit `app.py` to customize:

- `WASM_FILE`: Path to compiled WASM module
- `app.run()`: Port, host, and debug settings

## Building WASM Module

Build with full document extraction support (required for all formats):

```bash
cargo build --target wasm32-unknown-unknown --release --features document-extraction,wasm
```

Output: `target/wasm32-unknown-unknown/release/json2rdf.wasm`

### Optional: JSON-only WASM (smaller binary)

For JSON-only conversion without document support:

```bash
cargo build --target wasm32-unknown-unknown --release --features wasm
```

## Supported Formats

With `--features document-extraction`, the WASM module supports:

- **Documents**: PDF, Word (DOCX), Excel, PowerPoint, OpenDocument, RTF
- **Images**: PNG, JPEG, TIFF, WebP, SVG (with OCR)
- **Markup**: HTML, XML, Markdown, JSON
- **Archives**: ZIP, TAR, RAR, 7Z
- **Email**: EML, MSG
- **And 40+ more formats** including source code and config files

## Notes

- Files are processed entirely in the browser; no data is uploaded to the server
- RDF is generated in N-Triples format with blake3-hashed root nodes
- Namespace defaults to `https://purl.org/wiser/json2rdf/model`
- The WASM module is loaded once and cached by the browser for subsequent conversions
