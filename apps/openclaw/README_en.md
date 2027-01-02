## Introduction

**OpenClaw** is a **personal AI assistant** you run on your own devices.
It answers you on the channels you already use (WhatsApp, Telegram, Slack, Discord, Google Chat, Signal, iMessage, Microsoft Teams, WebChat), plus extension channels like BlueBubbles, Matrix, Zalo, and Zalo Personal. It can speak and listen on macOS/iOS/Android, and can render a live Canvas you control. The Gateway is just the control plane — the product is the assistant.

If you want a personal, single-user assistant that feels local, fast, and always-on, this is it.

## Features

- **Local-first Gateway** — single control plane for sessions, channels, tools, and events.
- **Multi-channel inbox** — WhatsApp, Telegram, Slack, Discord, Google Chat, Signal, iMessage, BlueBubbles, Microsoft Teams, Matrix, Zalo, Zalo Personal, WebChat, macOS, iOS/Android.
- **Multi-agent routing** — route inbound channels/accounts/peers to isolated agents (workspaces + per-agent sessions).
- **Voice Wake + Talk Mode** — always-on speech for macOS/iOS/Android with ElevenLabs.
- **Live Canvas** — agent-driven visual workspace with A2UI.
- **First-class tools** — browser, canvas, nodes, cron, sessions, and Discord/Slack actions.
- **Companion apps** — macOS menu bar app + iOS/Android nodes.
- **Onboarding + skills** — wizard-driven setup with bundled/managed/workspace skills.

## Available versions

- `2026.12.27-sandbox` — sandbox image with host Docker socket access; amd64 only.
- `2026.12.27` — regular fixed image.
- `latest` — rolling image.

## High-Risk Permission

> **High risk: only the `*-sandbox` version mounts the host Docker socket; the ordinary fixed versions and `latest` do not.**

A process inside a sandbox container with access to the socket can control the host Docker daemon and may obtain root-equivalent control of the host. Deploy that version only in a trusted environment and restrict who can access or change its configuration.

`DOCKER_GID` defaults to `999`. If the Docker socket uses another group ID, set this field to the value returned by `stat -c '%g' /var/run/docker.sock` on the Docker host, then recreate the container. Older installs without this variable keep Compose's `999` fallback; upgrades do not move configuration, workspace data, or ports. Socket access grants Docker daemon management privileges.

## Post-Deployment Guide

After deployment, to ensure OpenClaw operates correctly and can be accessed externally, please follow these configuration steps:

1. **Update Configuration File**:
   Locate and edit `./data/conf/openclaw.json` within your application's mounted data directory. Update the `"allowedOrigins"` section with the URL address of your actual reverse proxy to allow corresponding CORS requests.

2. **Access and Register Device**:
   Append your token to the URL in your browser's address bar, for example: `http://your_address:port?token=xxx`. Use this link with the token to access and register your device.

3. **Approve Device Requests**:
   After registering the device, you need to connect to the container's terminal environment and execute the following commands to check and approve pairing requests:
   
   Run below commands and check do you have any pending pairing request:
   ```bash
   openclaw devices list
   ```
   
   If you have any pending request approve by below command:
   ```bash
   openclaw devices approve <request id>
   ```

## Upgrade Notice
- Sandbox upgrades (including `2026.12.26-sandbox` to `2026.12.27-sandbox`) retain the existing configuration directory, workspace, and Bridge port. The old `.env` key `OPENCLAW_BRIDGE_PORT` remains a Compose fallback; new forms use `PANEL_APP_PORT_BRIDGE`.
- The sandbox upgrade calls the initialization script. Onboarding runs only when `openclaw.json` is missing or empty; a non-empty configuration and workspace are not recreated or moved.
- The sandbox form adds `DOCKER_GID` (default `999`). After upgrading, check and update it if the socket group differs; this only changes the container's supplementary group and does not migrate OpenClaw configuration or workspace data.
- Keep the existing `OPENCLAW_CONFIG_DIR` and `OPENCLAW_WORKSPACE_DIR` values. Default relative paths continue to point to the same 1Panel app data directory. Existing absolute paths must already exist; the script does not change their ownership or contents.
- Normal-version upgrades only migrate the legacy Bridge port field; they do not rerun first-time initialization or move existing configuration or workspace data.
- Back up `data/conf` and `data/workspace` in 1Panel before upgrading.
