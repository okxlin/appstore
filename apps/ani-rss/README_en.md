# ANI-RSS

## Introduction

ANI-RSS provides anime rss subscription automation.

## Features

- Anime RSS subscriptions and automated downloads
- Connect qBittorrent or Transmission
- Metadata scraping, episode organization and release replacement

## Usage

Prepare an existing media directory and enter its absolute host path in the installation form. Change administrator credentials after the first login and connect an existing qBittorrent or Transmission instance in the interface. Map the same media directory to /Media in both applications. Back up config and media files. This application uses host networking; select its listener port in the installation form.

## Links

- [Website](https://github.com/wushuo894/ani-rss)
- [Documentation](https://docs.wushuo.top/deploy/docker)
- [Source](https://github.com/wushuo894/ani-rss)

## Security and Deployment Risks

Host networking connects the application to the downloader and uses a host listener port directly. Restrict access to the management port and change first-login credentials.

The upstream image still contains High severity dependency vulnerabilities. Restrict the management port to trusted networks and keep the image updated through 1Panel.

For current qBittorrent releases, create an API Key in its WebUI settings and enter the key beginning with qbt_ in the ANI-RSS downloader configuration.
