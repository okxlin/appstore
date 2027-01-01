# Calibre

## Introduction

Calibre ebook management and desktop service, packaged with the image maintained by LinuxServer.io.

## Features

- Access the Calibre desktop interface in a browser.
- Configure the HTTP, HTTPS, and Webserver ports.
- Persist the Calibre database, library, and configuration through the host directory mounted at `/config`.
- Configure Basic Auth credentials, timezone, and desktop locale.

## Deployment

- Deployed with Docker Compose in 1Panel.
- Supports `amd64` and `arm64`.
- The desktop UI uses HTTPS on port `8181` by default; port `8080` is for HTTP/reverse-proxy access. The built-in Calibre Webserver uses port `8081` and must be enabled in Calibre Preferences.

## Persistent data and upgrades

`CONFIG_PATH` is mounted at `/config` in the container and stores the Calibre database, library, and configuration. Select `/config/Calibre Library` as the library location during first-run setup. Back up this directory before upgrading.

This update changes only the Calibre image tag. The Compose service, port mappings, environment variable names, and `/config` mount remain the same. Existing installations keep their current `CONFIG_PATH`, credentials, and other environment values; no data-directory migration is required.

## Configuration

| Variable | Description | Default |
| --- | --- | --- |
| `PANEL_APP_PORT_HTTP` | HTTP port | `8080` |
| `PANEL_APP_PORT_HTTPS` | HTTPS port | `8181` |
| `PANEL_APP_PORT_WEBSERVER` | Webserver port | `8081` |
| `CONFIG_PATH` | Host configuration and data directory | `./data/config` |
| `CUSTOM_USER` | Basic Auth username | `admin` |
| `PASSWORD` | Basic Auth password | Set during installation |
| `TIME_ZONE` | Timezone | `Asia/Shanghai` |
| `CLI_ARGS` | Calibre command-line arguments | Empty |
| `TITLE` | Browser page title | `Calibre` |
| `SELKIES_UI_TITLE` | Selkies page title | `Selkies` |
| `DASHBOARD` | Selkies dashboard | `selkies-dashboard` |
| `LC_ALL` | Desktop locale | `zh_CN.UTF-8` |

## Usage

Sign in with `CUSTOM_USER` and `PASSWORD` through Basic Auth. Change ports or the data directory through the 1Panel application form, and verify that the existing data directory is backed up before an upgrade.

## References

- [Calibre website](https://calibre-ebook.com/)
- [LinuxServer.io Calibre documentation](https://docs.linuxserver.io/images/docker-calibre/)
- [LinuxServer.io Calibre source](https://github.com/linuxserver/docker-calibre)
