# MeshChatX

## Introduction

MeshChatX is a Reticulum network client with a web interface for messaging, nodes, and network tools.

## Features

- Reticulum mesh communications, identity, and contact management.
- Browser-based messaging, calls, and network tools.

## Deployment

- The fixed version is `5.0.0`. The web service listens on container port `8000` and serves HTTPS.
- `PANEL_APP_PORT_HTTPS` sets the host port.
- `APP_DATA_DIR` is mounted at `/config` and stores Reticulum configuration, identity, and application data.
- Login authentication is enabled. Complete account setup after the first start as prompted by the application.

## Upgrade notes for existing users

- When upgrading from `4.13.0`, keep the existing 1Panel values for `APP_DATA_DIR` and `PANEL_APP_PORT_HTTPS`. The package continues to mount `APP_DATA_DIR` at `/config`; the port mapping and authentication setting are unchanged.
- Upstream `4.13.0` and `5.0.0` images both store Reticulum configuration and MeshChatX data below `/config`. Their source declares the same SQLite schema version, `59`; this app package does not relocate the data directory. Back up the existing `APP_DATA_DIR` in 1Panel before the first v5 start, and wait for the single upgraded instance to finish starting before accessing that data directory.

## References

- [MeshChatX installation documentation](https://github.com/Quad4-Software/MeshChatX/blob/v5.0.0/docs/en/installation.md)
- [MeshChatX v5.0.0 source](https://github.com/Quad4-Software/MeshChatX/tree/v5.0.0)
