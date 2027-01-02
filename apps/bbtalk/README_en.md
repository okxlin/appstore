## Introduction

**BBTalk** is an open-source (MIT), self-hosted private microblog and fleeting notes application with official **Web / Windows / iOS / Android** clients and single-container deployment.

## Features

- **Privacy Blur Lock & Locked Quick-Compose**: Automatically blurs your feed after configurable inactivity (default 5 min, 1–60 min) and stays blurred across refreshes—while still allowing you to type and publish a new note without unlocking.
- **Official Multi-Platform Clients**:
  - **Web**: Responsive React 18 + TypeScript + Vite app with IndexedDB persistent local drafts and calendar heatmap.
  - **Windows Desktop** (Microsoft Store): System tray and global shortcut quick-capture window.
  - **iOS** (Apple App Store): Native app with Face ID unlock, lock/home screen widgets, Share Extension, audio recording, and offline cache.
  - **Android**: Native app with audio recording, biometric unlock, and offline outbox queue.
- **Full Data Ownership**: Supports SQLite (default), PostgreSQL, and MySQL; built-in local ↔ S3-compatible storage migration; full JSON and ZIP (with attachments) export, validation, and restore.
- **Secure Defaults**: Self-registration is disabled by default with built-in auth rate limiting; generated initial admin credentials are saved to `/app/data/credentials/initial-admin.json`.

## Initial Admin Credentials

If `ADMIN_PASSWORD` is left blank, retrieve the generated admin credentials with:

```bash
docker exec <container_name> cat /app/data/credentials/initial-admin.json
```
