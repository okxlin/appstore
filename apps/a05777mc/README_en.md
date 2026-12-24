## Introduction

**a05777MC** is an open-source (**AGPL-3.0**), lightweight, multi-version Minecraft BedWars server written in **Rust**. It requires no Java runtime and runs comfortably on low-RAM cloud servers (256MB–2GB RAM).

## Features

- **Zero Java & Low Memory Footprint**: Native Rust binary with no JVM overhead, well-suited for budget 1C1G / 2C2G hosts.
- **Native Cross-Version Play (`1.8.9–26.4.1+`)**: Built-in edge protocol translation lets Minecraft Java clients from 1.8.9 through 26.4.1+ join the same match without ViaVersion, automatically adapting modern clients to 1.8.9 combat feel.
- **Ready Out of the Box**: Ships with a hub lobby, 18 original procedural BedWars maps (36 mode configs), full shop/upgrade/trap mechanics, offline auth, skin restore, and predictive anti-cheat v2.
- **Bilingual & Persistent Data**: Switch between Simplified Chinese (`zh`) and English (`en`) via `A05777MC_LANG`. 1Panel mounts the app's `data/` directory at `/data` for persistent configuration and world data.

## Usage & Limitations

- After installation, allow the configured TCP port (default `25565`) in your server firewall and connect with any Minecraft Java Edition `1.8.9–26.4.1+` client to `<server-ip>:<port>`.
- First startup initializes `server.toml` in the mounted data directory (`online_mode = false` by default for quick testing; set `online_mode = true` and restart if exposing publicly with Mojang auth).
- **Note**: This is a native Rust BedWars server—not Paper/Spigot. It **does not load traditional Java `.jar` plugins or mods** and is not intended for vanilla survival gameplay.
