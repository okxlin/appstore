## Introduction

[Lazu](https://lazu.ai) ([lazu-ai/lazu](https://github.com/lazu-ai/lazu), AGPL-3.0) is an open-source AI gateway and usage ledger written in Go, built for coding agents (Claude Code, Codex, OpenCode), video generation APIs, and automated pipelines.

## Features

- **Four native protocols behind one key**: Anthropic Messages (`/v1/messages`), OpenAI Responses (`/v1/responses`), OpenAI Chat Completions, and Gemini without silent parameter dropping.
- **Hard per-key spend caps**: Exhausted budgets return non-retryable `402`/`429` with `x-should-retry: false` so unattended agents stop cleanly.
- **Double-entry billing ledger**: Inspect fresh input, cache write/read, output tokens, and itemized costs for every request.
- **Text, image, and async video APIs**: Route Claude, GPT, Gemini, DeepSeek, and async video models behind one account with automatic refund on failed video jobs.
- **Session affinity for prompt caches**: Keep multi-turn agent sessions pinned to preserve upstream prompt cache hits.

## First Run

1. Open the Lazu console at `http://<server-ip>:<port>` once all services are healthy.
2. Sign in with `ROOT_USERNAME` (default `root`) and `ROOT_PASSWORD` configured during installation to add upstream provider keys and issue API keys.
3. If you bind an HTTPS domain, update `FRONTEND_BASE_URL` to `https://<your-domain>` and recreate the container.

> Note: Official `ghcr.io/lazu-ai/lazu/*` images are currently published for `linux/amd64`.
