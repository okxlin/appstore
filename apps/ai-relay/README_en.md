## Introduction

Lightweight, ready-to-use personal multi-relay AI API gateway built for Claude Code, Codex, Antigravity, Cursor, and Cherry Studio.

## Features

- **Tri-Protocol Engine**: Native OpenAI (`/v1/chat/completions`, `/v1/responses`), Claude (`/v1/messages`), and Gemini Native (`/v1beta`) endpoints.
- **Multi-Relay Hub**: Pool official APIs and third-party NewAPI / OneAPI relays with Tier 1→2→3 routing, `429` exponential cooldown, `402/401` key quarantine, unified balance probing, and Webhook alerts.
- **Visual Admin Console**: Open `http://<IP>:<PORT>/admin` after deployment to copy your access key and add upstream providers; persists directly to the data directory without an external database.
- **Live Demo (No Login)**: https://airelay.moyuday.com/demo

## Data Directory

`APP_DATA_DIR` must be a relative path inside the app's installation directory. The default is `./data`. Absolute paths, paths with a `..` parent-directory segment, and paths that escape through a symbolic link are rejected.
