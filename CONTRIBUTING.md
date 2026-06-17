# Contributing

Thanks for your interest! This repo is a thin, self-hosted setup that wires
[Open WebUI](https://github.com/open-webui/open-webui) and
[Ollama](https://github.com/ollama/ollama) into a "one prompt → many models"
chat. Contributions that keep it simple and free-to-run are very welcome.

## Ways to help

- Improve setup scripts or docs (especially for Linux/Windows, currently macOS-first).
- Add recommended model presets in `pull-models.sh`.
- Document connecting additional providers (Gemini, Kimi, Qwen, etc.).
- Report issues with reproducible steps and your OS / hardware.

## Ground rules

- **Never commit secrets.** No API keys, `.env` files, or exported chat data.
  `.gitignore` is set up to help; double-check your diffs anyway.
- Keep dependencies minimal — Docker + Ollama should remain the only requirements.
- Shell scripts should pass `bash -n`; YAML should be valid.
- Be respectful of upstream licenses (see README → Acknowledgements).

## Submitting changes

1. Fork and create a branch.
2. Make your change; test `./setup.sh` if you touched it.
3. Open a pull request describing what and why.
