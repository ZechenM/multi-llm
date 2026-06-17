# Multi-LLM Chat (self-hosted)

![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)
![Platform: macOS](https://img.shields.io/badge/platform-macOS-lightgrey)
![Built on Open WebUI + Ollama](https://img.shields.io/badge/built%20on-Open%20WebUI%20%2B%20Ollama-success)

A local chat app where you type **one prompt and get answers from several models side by side** — Qwen, DeepSeek, Llama, Gemma, Mistral, Phi, plus Google **Gemini** on its free tier. It runs entirely on your Mac using [Open WebUI](https://docs.openwebui.com) for the interface and [Ollama](https://ollama.com) for the local open-weight models.

This is a **free & safe** setup: no per-token costs for the local models, and nothing that violates any provider's terms of service.

> **No keys in this repo.** This project is just configuration and scripts. Your API keys are entered in the Open WebUI admin panel and stored locally in a Docker volume — they are never part of the code. Keep it that way (see [Security](#security)).

---

## Read this first — what's included and what isn't

| Model | Included here? | Why |
|---|---|---|
| Qwen, DeepSeek, Llama, Gemma, Mistral, Phi | ✅ Local via Ollama | Open-weight, run free on your machine |
| Gemini (Flash / Flash-Lite) | ✅ Free Google API tier | Google offers a real free API tier, no credit card |
| **GPT (ChatGPT)** | ❌ | No free API. ChatGPT **Plus does not include API access** — it's a separate, pay-per-token product. |
| **Claude Opus** | ❌ | Same: Claude Pro is for the web/desktop app only and grants no API access. |

Your ChatGPT Plus / Claude Pro / Gemini Advanced subscriptions are tied to *their own apps* and can't legitimately be plugged into a third-party chat app. The only no-cost way to reach GPT/Opus would be to script your logged-in browser sessions, which breaks their terms and risks account bans — so it's deliberately left out. You can still use those two in their own apps; this tool covers everything else in one place.

> Want GPT and Opus in here later? The clean way is to add a few dollars of official **API** credit (separate from your subscriptions). The README's last section explains how — but it's optional and costs per use.

---

## What you need

- A Mac (Apple Silicon recommended for speed; works on Intel too)
- [Docker Desktop](https://www.docker.com/products/docker-desktop/) — runs the web app
- [Ollama](https://ollama.com/download) — runs the local models (the setup script installs it for you if you have Homebrew)
- ~25 GB free disk for the recommended models (you can pull fewer)

Rough RAM guide: **8 GB** → use the small (1.5b–3b) models; **16 GB** → the 7b–8b models are comfortable; **32 GB+** → you can add larger ones.

---

## Quick start

1. **Install Docker Desktop** and open it once so it's running.
2. In Terminal, from this folder:
   ```bash
   chmod +x setup.sh pull-models.sh
   ./setup.sh
   ```
   This installs/starts Ollama, downloads the recommended models, and launches Open WebUI.
3. Open **http://localhost:3000** in your browser.
4. Create your account (the **first** account becomes the admin).

That's it for the local models — they'll already show up. Next, add the free Gemini connection.

### If you'd rather do it by hand

```bash
# 1. start Ollama (native, GPU-accelerated)
ollama serve &

# 2. pull a couple of models
ollama pull qwen2.5:7b
ollama pull deepseek-r1:8b

# 3. start the web app
docker compose up -d
```

---

## Add Gemini (free tier)

1. Get a free API key at **https://aistudio.google.com/apikey** (sign in with your Google account, click *Create API key*). No credit card required.
2. In Open WebUI, go to **⚙️ Admin Settings → Connections (外部连接) → OpenAI** and click **➕ Add Connection**.
   > ⚠️ Add it under **Connections / 外部连接**, **NOT** under "Tool Servers / 管理工具服务器". Tool Servers is for OpenAPI function tools — a key added there will *not* show up as a chat model.
3. Fill in:
   - **URL:** `https://generativelanguage.googleapis.com/v1beta/openai`
     *(no trailing slash — a trailing `/` breaks model detection)*
   - **API Key:** your Gemini key
4. Save. Open WebUI auto-detects the Gemini models. Good free-tier picks: **`gemini-2.5-flash`** and **`gemini-2.5-flash-lite`**. (Gemini 2.5 *Pro* is heavily limited/paywalled on the free tier — Flash is the one to rely on.)

Free-tier limits at the time of writing: ~15 requests/min and ~1,500 requests/day for Flash. Plenty for personal use, and Google can change these without notice.

---

## Get all models to answer one prompt

Open WebUI can send the same prompt to several models at once and show the replies side by side:

- At the top of a new chat, click the model name and **select multiple models** (checkbox list). Each one you add gets its own response column.
- Type your prompt once → every selected model answers in parallel.
- Save a default set: **⚙️ Settings → General / Models**, or just keep your multi-select; Open WebUI remembers recent selections per chat.

Tip: make one chat your "ask everyone" chat with Qwen + DeepSeek + Llama + Gemma + Gemini-Flash all selected, and you've got your six-way comparison.

---

## Using it from the Claude desktop app

Open WebUI is a normal local web app at `http://localhost:3000`. The simplest "ported through Claude desktop" experience:

- **Bookmark / open in your browser** — it behaves like any web app, alongside Claude.
- **Make it feel like a native app:** in Chrome/Edge, visit `http://localhost:3000` → menu → *Install / Create shortcut* → check *Open as window*. You now have a standalone Multi-LLM window in your dock, separate from the browser.
- The Claude desktop app itself doesn't host third-party web apps inside it, so there's no way to literally embed this *inside* Claude — but the installed-app shortcut gets you a clean, dedicated window next to it.

---

## Everyday use

```bash
docker compose up -d     # start the web app
docker compose down      # stop it (chats & settings persist)
docker compose pull && docker compose up -d   # update Open WebUI
ollama pull <model>      # add a model, e.g. ollama pull qwen2.5:14b
ollama list              # see installed models
```

Browse more models at **https://ollama.com/library**.

---

## Optional: add GPT and Claude Opus later (costs money)

This requires **official API access**, which is billed per token and is *separate from* your Plus/Pro subscriptions. If you decide it's worth a few dollars:

- **OpenAI (GPT):** create a key at platform.openai.com → in Open WebUI add an OpenAI connection with URL `https://api.openai.com/v1` and your key.
- **Anthropic (Claude Opus):** Open WebUI reaches Anthropic through a small "function/pipe" or an OpenAI-compatible proxy (e.g. LiteLLM). Ask and I can wire that up.

You stay in control of spend by setting hard billing limits in each provider's dashboard.

---

## Troubleshooting

- **No local models appear:** make sure Ollama is running (`curl http://localhost:11434/api/tags`) and that Open WebUI's `OLLAMA_BASE_URL` is `http://host.docker.internal:11434` (already set in `docker-compose.yml`).
- **Gemini models don't show:** make sure you added the key under **Connections (外部连接)**, *not* Tool Servers (管理工具服务器), and that the URL has **no trailing slash**.
- **Slow responses:** local model speed depends on your RAM/GPU. Use smaller models, or lean on Gemini Flash for heavier prompts.
- **Port 3000 in use:** change the left side of `"3000:8080"` in `docker-compose.yml` to e.g. `"3001:8080"`.

---

## Security

- **No API keys live in this repository.** Keys are entered in the Open WebUI admin panel and stored in the `open-webui` Docker volume on your machine.
- `.env` and anything matching `*secret*`, `*credentials*`, `*.key` are git-ignored. Use `.env.example` as a template and keep your real `.env` local.
- Before pushing, sanity-check with `git status` and `git diff --cached` that no secrets are staged.
- Treat free-tier providers as non-private: some (e.g. Gemini's free tier) may use your prompts to improve their models. Don't send sensitive data to them — use local Ollama models for anything private.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Issues and PRs welcome — especially Linux/Windows setup notes and new model presets.

## License

[MIT](LICENSE) © 2026 Zee. You're free to use, modify, and redistribute this configuration.

This license covers **only the scripts and documentation in this repo.** It does **not** relicense the software it runs:

## Acknowledgements

This project is a thin wrapper around excellent open-source work — please respect their licenses:

- **[Open WebUI](https://github.com/open-webui/open-webui)** — the chat interface (see its repo for its license terms).
- **[Ollama](https://github.com/ollama/ollama)** — local model runtime (MIT).
- The open-weight models (Qwen, DeepSeek, Llama, Gemma, Mistral, Phi) each carry **their own model licenses** — review them before any commercial use.
- Gemini is a Google service used via its official API under Google's terms.
