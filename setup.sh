#!/usr/bin/env bash
# One-shot setup for the multi-LLM chat (macOS).
# - Installs Ollama (native, GPU-accelerated) if missing
# - Starts the Ollama server
# - Pulls a recommended set of open-weight models
# - Starts Open WebUI in Docker
#
# Usage:  ./setup.sh
set -euo pipefail

cd "$(dirname "$0")"

say() { printf "\n\033[1;36m==> %s\033[0m\n" "$1"; }
warn() { printf "\033[1;33m! %s\033[0m\n" "$1"; }

# --- 1. Ollama ---------------------------------------------------------------
if ! command -v ollama >/dev/null 2>&1; then
  say "Ollama not found. Installing..."
  if command -v brew >/dev/null 2>&1; then
    brew install ollama
  else
    warn "Homebrew not found. Download Ollama from https://ollama.com/download"
    warn "Install it, then re-run this script."
    exit 1
  fi
else
  say "Ollama already installed: $(ollama --version 2>/dev/null || echo present)"
fi

# Start the Ollama server in the background if it isn't already responding.
if ! curl -fsS http://localhost:11434/api/tags >/dev/null 2>&1; then
  say "Starting Ollama server..."
  (ollama serve >/tmp/ollama.log 2>&1 &)
  for _ in $(seq 1 30); do
    curl -fsS http://localhost:11434/api/tags >/dev/null 2>&1 && break
    sleep 1
  done
fi
curl -fsS http://localhost:11434/api/tags >/dev/null 2>&1 \
  && say "Ollama is running on http://localhost:11434" \
  || { warn "Ollama did not start. Check /tmp/ollama.log"; exit 1; }

# --- 2. Models ---------------------------------------------------------------
say "Pulling recommended open-weight models (this downloads several GB)..."
./pull-models.sh

# --- 3. Open WebUI -----------------------------------------------------------
if ! docker info >/dev/null 2>&1; then
  warn "Docker is not running. Install/Start Docker Desktop: https://www.docker.com/products/docker-desktop/"
  warn "Then run:  docker compose up -d"
  exit 1
fi

say "Starting Open WebUI..."
docker compose up -d

say "Done. Open http://localhost:3000 in your browser."
echo "First account you create is the admin. Then follow README.md to add the free Gemini connection."
