## Introduction

**Mediary Scout** is an open-source, self-hosted media library. Connect your cloud drives to browse movies and shows in one place and pick up where you left off.

## Features

- Group movies and shows by title and season, with posters and summaries.
- Connect your own source to check for new episodes on a schedule. No public media sources are included.
- Enable direct playback in Settings → Playback to watch videos from your drives in a browser or an Emby-compatible player.

## Usage

Select a PostgreSQL service in 1Panel. Generate a separate workflow secret with `openssl rand -hex 32` and enter it in the installation form. This key protects the background job endpoints. Keep it separate from the database password.

The admin interface allows passwordless access. During installation, turn off **External access** under **Advanced settings** to bind the port to `127.0.0.1`. 1Panel rewrites the bind address based on this setting. Enabling external access with **Bind Host IP** left blank publishes the port on all interfaces.

For LAN access, create a reverse proxy in 1Panel on the same host and point it to `http://127.0.0.1:3000`. If you changed the HTTP port during installation, replace `3000` with that port. Restrict the proxy to trusted devices and keep both the proxy and the management port off the public internet.

Use 1Panel for upgrades. Back up the PostgreSQL database, the application’s `data` directory and the installation settings together. The standalone server is free. Hosted multi-device sync is optional and paid.
