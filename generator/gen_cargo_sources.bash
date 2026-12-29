#!/bin/bash
python3 -m venv .venv
source .venv/bin/activate
pip install poetry tomlkit aiohttp
cd flatpak-builder-tools/cargo
poetry env activate
cd ../..
python flatpak-builder-tools/cargo/flatpak-cargo-generator.py aeri/Cargo.lock -o ../cargo_sources.json
