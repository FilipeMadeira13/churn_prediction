#!/usr/bin/env bash
# Install or reuse a local venv and install project dependencies (Linux/WSL/macOS).
set -e
cd "$(dirname "$0")"

PY=$(command -v python3.11 || command -v python3)

if [ ! -d venv ]; then
    "$PY" -m venv venv || { echo "Failed to create virtual environment."; exit 1; }
fi

source venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt nbconvert ipykernel \
    || { echo "Failed to install dependencies."; exit 1; }
echo "Dependencies installed successfully."
