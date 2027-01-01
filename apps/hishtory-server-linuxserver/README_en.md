# hiSHtory Server

## Introduction

hiSHtory Server synchronizes shell history across devices. The container image is maintained by LinuxServer.io.

## Features

- Synchronize shell history between multiple devices.
- Store data in SQLite or configure a PostgreSQL connection URI.
- Deploy and manage the service with 1Panel.

## Deployment

The service uses the `linuxserver/hishtory-server` image and exposes its web interface on the configured `PANEL_APP_PORT_HTTP` port. The `CONFIG_PATH` bind mount remains mapped to `/config` across image updates.

## Data and upgrades

Back up the full `CONFIG_PATH` directory before upgrading or migrating. `HISHTORY_SQLITE_DB` defaults to `/config/hishtory.db`; this image update keeps both the mount and database path unchanged, so existing configuration and SQLite data remain in place.

## References

- Project: <https://github.com/ddworken/hishtory>
- LinuxServer image documentation: <https://docs.linuxserver.io/images/docker-hishtory-server/>
- Source: <https://github.com/linuxserver/docker-hishtory-server>
