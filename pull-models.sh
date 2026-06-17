#!/usr/bin/env bash
# Pull a recommended set of open-weight models for local, free chat.
#
# These run on your Mac via Ollama with no per-token cost and no ToS issues.
# Sizes are approximate downloads. Comment out any you don't want, or add more
# from the library at https://ollama.com/library
#
# Rough guide by RAM:
#   8 GB  : stick to the 1.5b–3b models
#   16 GB : the 7b–8b models are comfortable
#   32 GB+: you can add larger variants (e.g. qwen2.5:14b, gemma2:27b)
set -euo pipefail

MODELS=(
  "qwen2.5:7b"          # Qwen   (Alibaba)        ~4.7 GB
  "deepseek-r1:8b"      # DeepSeek reasoning      ~5.2 GB
  "llama3.1:8b"         # Llama  (Meta)           ~4.9 GB
  "gemma2:9b"           # Gemma  (Google, open)   ~5.4 GB
  "mistral:7b"          # Mistral                 ~4.1 GB
  "phi4"                # Phi-4  (Microsoft)      ~9.1 GB
)

for m in "${MODELS[@]}"; do
  printf "\n\033[1;36m==> Pulling %s\033[0m\n" "$m"
  ollama pull "$m" || printf "\033[1;33m! Skipped %s (not found or download failed)\033[0m\n" "$m"
done

printf "\n\033[1;32mInstalled models:\033[0m\n"
ollama list
