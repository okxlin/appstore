# Jackett

## Introduction

Jackett is a tracker indexer proxy that provides search interfaces for download clients.

## Features

- Manage and query multiple trackers from one service.
- Provide compatible Torznab endpoints to download clients.
- Use the container image maintained by LinuxServer.io.

## Deployment

The HTTP interface uses `PANEL_APP_PORT_HTTP`. The `CONFIG_PATH` and `DOWNLOAD_PATH` host directories are mounted into the container and remain unchanged by image updates.

## Data and upgrades

Back up both configured directories before upgrading or migrating. This image update preserves the existing configuration and download mounts, so installed users continue using their current data paths.

## References

- Project: <https://github.com/Jackett/Jackett>
- LinuxServer image documentation: <https://docs.linuxserver.io/images/docker-jackett/>
- Source: <https://github.com/linuxserver/docker-jackett>
