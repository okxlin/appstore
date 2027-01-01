# OneDev

## Introduction

OneDev is a self-hosted Git server with integrated CI/CD and Kanban project management.

## Features

- Manage self-hosted Git repositories.
- Run CI/CD builds and manage work with Kanban boards.

## Deployment

- Deployed with Docker Compose in 1Panel.
- Supported architecture: amd64.
- Available versions: fixed `18.0.0` and `latest`.
- Use the ports configured in the 1Panel form to access the web interface and SSH service.

## Ports and data

| Variable | Purpose | Default |
| --- | --- | --- |
| `PANEL_APP_PORT_HTTP` | Web interface | `40085` |
| `PANEL_APP_PORT_SSH` | SSH | `40086` |
| `DATA_PATH` | Persistent application data | `./data` |

Back up the data directory in 1Panel before upgrading or migrating.

## Existing-user upgrades

- When upgrading from `17.2.13` to `18.0.0`, the existing data path, web port, and SSH port are preserved. The old `SSH_PORT` value remains a Compose fallback for existing installations; new installations use `PANEL_APP_PORT_SSH`. The complete data directory remains mounted at `/opt/onedev`.
- The OneDev `18.0.0` compatibility notes mention a MySQL driver migration in `17.2.12`, which is already included in the current `17.2.13` version. Review custom JDBC options against the upstream MariaDB Connector/J compatibility notes.

## Security

This app mounts the host Docker socket at `/var/run/docker.sock`. A container with this socket can control other containers on the host and may obtain host-root-equivalent access. Deploy only in a trusted environment and restrict access to the panel and app.

## References

- [Website](https://onedev.io)
- [Documentation](https://docs.onedev.io)
- [Source code](https://github.com/theonedev/onedev)
- [18.0.0 release](https://github.com/theonedev/onedev/releases/tag/v18.0.0)
- [Upgrade compatibility notes](https://code.onedev.io/onedev/server/~builds/9008/markdown/Incompatibilities/server-product/system/incompatibilities/incompatibilities.md)
