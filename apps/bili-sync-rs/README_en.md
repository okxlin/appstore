# bili-sync

## Introduction

bili-sync provides bilibili video synchronization.

## Features

- Subscribe to favorites, collections and uploader feeds
- Download using video quality and codec preferences
- Manage NFO, artwork, danmaku subtitles and uploader portraits

## Usage

Prepare an existing media directory and enter its absolute host path in the installation form. Read the authentication token from the first-start application logs, then authenticate in Web Settings and configure Bilibili credentials. Use /media for downloads and /app/.config/bili-sync/upper_face for uploader portraits. Back up data and media files.

## Links

- [Website](https://github.com/amtoaer/bili-sync)
- [Documentation](https://github.com/amtoaer/bili-sync/blob/c7540b725bdf87d0a728068c1d491c2710f2d9d8/docs/quick-start.md)
- [Source](https://github.com/amtoaer/bili-sync)

Uploader portraits remain in the application configuration directory. To share them with Emby/Jellyfin, enter its host metadata/people directory in the optional portraits field and set the matching container path in the application settings.

The upstream image still contains High severity dependency vulnerabilities. Restrict the management port to trusted networks and keep the image updated through 1Panel.
