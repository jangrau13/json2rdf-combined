#!/usr/bin/env python3
"""Minimal web server for browser-based JSON to RDF conversion.

The Flask server only serves static files and the WASM module.
All conversion happens in the browser via WebAssembly.
"""

from flask import Flask, render_template

app = Flask(__name__, static_folder="static")


@app.route("/")
def index():
    """Serve the main page."""
    return render_template("index.html")


if __name__ == "__main__":
    app.run(debug=True, host="127.0.0.1", port=5000)
