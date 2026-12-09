## Introduction

**TSBot (NeteaseTSBot)** is an open-source, self-hosted **TeamSpeak 3 / 6 & Discord multi-platform music bot** built with Rust, FastAPI, and Vue 3, controlled via in-channel chat commands or a modern bilingual Web console.

## Features

- **TeamSpeak 3 / 6 & Discord Voice**: Standalone Rust `voice-service` streams native stereo Opus audio to TeamSpeak 3 / 6 channels, with a one-click install option to switch to the Discord voice driver (`discord-voice`) supporting mandatory DAVE E2EE.
- **Universal & Regional Audio Sources**: Built-in `yt-dlp` (YouTube, SoundCloud, podcasts, 1,000+ sites & playlists), direct HTTP/HTTPS audio & radio streams (SSRF-protected by default), read-only local audio library with sidecar `.lrc` lyrics, QQ Music, Bilibili audio (multi-P, collections, AI subtitles), and optional `NeteaseCloudMusicApi`.
- **Panoramic Player & Themes**: 5 switchable fullscreen layouts (AMLL Liquid Glass, Vinyl Turntable, Hi-Fi Cassette Deck, Split, Stage), 4 WebGL/Canvas ambient backdrops, OKLab cover palette extraction, 16 WCAG-checked light/dark themes, and live stereo Audio FX.
- **Full Bilingual UI (EN / ZH)**: Built-in English and Chinese interface with automatic language detection and instant switching.
- **First Login**: After startup, read the one-time initial `admin` password from `./data/logs/initial-admin-password.txt`, change the password, and configure your voice server in System Settings.
