## Introduction

**ScreenCast** is a lightweight, zero-database open-source remote digital signage and screen broadcast system for meeting room door tablets, lobby displays, office dashboards, and spare iPads/Android tablets.

## Access URLs

- **Admin Console**: `http://<IP>:<PORT>/admin` (initialize your admin password on first visit)
- **Player Display**: `http://<IP>:<PORT>/player` (password-free, auto-resumes last opened screen, PWA fullscreen & Wake Lock supported)
- **Change Password**: `http://<IP>:<PORT>/admin/password`

## Key Features

- **Zero External Database**: Single container (`amd64` / `arm64`) storing config atomically in `data/db.json` and local `uploads/`.
- **Real-Time SSE Push**: Instant screen updates in milliseconds with 30s polling fallback and `localStorage` offline cache.
- **4 Content Types + Marquee**: Keep-alive web `url` iframes, images, muted autoplay videos, fullscreen welcome banners, temporary overrides, and scrolling bottom marquees.
- **Batch-First Control**: Multi-select group filtering, per-screen overrides, floating 16:9 live preview dock, and offline QR code pairing.
