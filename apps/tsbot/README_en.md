## Introduction

**TSBot (NeteaseTSBot)** is an open-source, self-hosted **TeamSpeak 3 / 6 & Discord multi-platform music bot** built with Rust, FastAPI, and Vue 3, controlled via in-channel chat commands or a modern bilingual Web console.

## Features

- **TeamSpeak 3 / 6 & Discord Voice**: Standalone Rust `voice-service` streams native stereo Opus audio to TeamSpeak 3 / 6 channels, with a one-click install option to switch to the Discord voice driver (`discord-voice`) supporting mandatory DAVE E2EE.
- **Universal & Regional Audio Sources**: Built-in `yt-dlp` (YouTube, SoundCloud, podcasts, 1,000+ sites & playlists), direct HTTP/HTTPS audio & radio streams (SSRF-protected by default), read-only local audio library with sidecar `.lrc` lyrics, QQ Music, Bilibili audio (multi-P, collections, AI subtitles), and optional `NeteaseCloudMusicApi`.
- **Panoramic Player & Themes**: 5 switchable fullscreen layouts (AMLL Liquid Glass, Vinyl Turntable, Hi-Fi Cassette Deck, Split, Stage), 4 WebGL/Canvas ambient backdrops, OKLab cover palette extraction, 16 WCAG-checked light/dark themes, and live stereo Audio FX.
- **Full Bilingual UI (EN / ZH)**: Built-in English and Chinese interface with automatic language detection and instant switching.
- **First Login**: After startup, read the one-time initial `admin` password from `./data/logs/initial-admin-password.txt`, change the password, and configure your voice server in System Settings.

## v1.4.0 Upgrade Notice

Before upgrading from v1.3.1, back up the application data directory, especially `data/app/tsbot.db`, `data/logs`, and identity files. Keep the existing `TSBOT_COOKIE_KEY`; changing it prevents stored platform cookies from being decrypted. v1.4.0 automatically adds the database table and default configuration needed for saved queues. Application data stays mounted under the same installation directory. The backend, Web, and selected voice-driver images are upgraded together to v1.4.0 to keep service versions aligned.
