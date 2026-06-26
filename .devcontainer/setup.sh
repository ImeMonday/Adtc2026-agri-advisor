#!/usr/bin/env bash
# Runs automatically the first time the dev container builds.
set -e

echo "==> Installing Python dependencies"
pip install --no-cache-dir -r requirements.txt

echo "==> Installing Ollama (CPU-only local inference runtime)"
curl -fsSL https://ollama.com/install.sh | sh

echo "==> Starting Ollama server in background"
nohup ollama serve > logs/ollama.log 2>&1 &
sleep 3

echo "==> Setup complete."
echo "    Next: run scripts/setup_model.sh to pull your model, then python app/main.py"
