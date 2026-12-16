## Introduction

[Lazu](https://lazu.ai) ([lazu-ai/lazu](https://github.com/lazu-ai/lazu), AGPL-3.0) is an open-source AI gateway and usage ledger written in Go, built for coding agents (Claude Code, Codex, OpenCode), video generation APIs, and automated pipelines.

## Features

- **Four native protocols behind one key**: Anthropic Messages (`/v1/messages`), OpenAI Responses (`/v1/responses`), OpenAI Chat Completions, and Gemini without silent parameter dropping.
- **Hard per-key spend caps**: Exhausted budgets return non-retryable `402`/`429` with `x-should-retry: false` so unattended agents stop cleanly.
- **Double-entry billing ledger**: Inspect fresh input, cache write/read, output tokens, and itemized costs for every request.
- **Text, image, and async video APIs**: Route Claude, GPT, Gemini, DeepSeek, and async video models behind one account with automatic refund on failed video jobs.
- **Session affinity for prompt caches**: Keep multi-turn agent sessions pinned to preserve upstream prompt cache hits.

## First Run

1. Open the Lazu console at `http://<server-ip>:<web-port>` once all services are healthy.
2. Sign in with `ROOT_USERNAME` (default `root`) and `ROOT_PASSWORD` configured during installation to add upstream provider keys and issue API keys.
3. During installation, set `FRONTEND_BASE_URL` to the complete address users will open, such as `http://<server-ip>:<web-port>` or `https://<your-domain>`.
4. `API Port` defaults to `3001`; direct API access is available at `http://<server-ip>:<api-port>`. The console web port also proxies API routes.
5. Existing installs need no database migration or data-directory move. If an old install still uses the default `http://localhost:3000`, change it to the complete address users actually open. The API port defaults to `3001`; older `.env` files without `PANEL_APP_PORT_API` also fall back to that port. Recreate the services after changing the address or port. Keep existing database passwords, `SESSION_SECRET`, and `CRYPTO_SECRET`; do not rotate them for a port or URL change.

> `.env.sample` is only for standalone Docker Compose. Its passwords and secrets are examples; replace them with unique, stable values before use. `POSTGRES_PASSWORD` and `REDIS_PASSWORD` are interpolated into connection URLs, so standalone deployments should use only letters, digits, dots, underscores, or hyphens for these values. 1Panel installs use the install form, which restricts their character set.

> Note: Official `ghcr.io/lazu-ai/lazu/*` images are currently published for `linux/amd64`.
