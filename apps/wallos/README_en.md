# Wallos

## Introduction

Wallos is an open-source personal subscription manager for tracking recurring payments and spending.

## Features

- Manage subscriptions, billing cycles, categories, and payment methods.
- Support multiple currencies and exchange-rate conversion.
- Manage bills and reminder settings through the web interface.
- Version 6.4.0 saves dashboard widget order and visibility per account, and fixes API authentication handling and due-date behavior.

## Deployment

- The fixed version is `6.4.0`; `latest` is also available.
- The web service listens on container port `80`. `PANEL_APP_PORT_HTTP` sets the host port.
- `TIME_ZONE` sets the container time zone.

## Port

| Variable | Description | Default | Required |
| --- | --- | --- | --- |
| PANEL_APP_PORT_HTTP | Web interface port | 40212 | Yes |

## Persistent data

| Host path | Container path | Data |
| --- | --- | --- |
| `./data/db` | `/var/www/html/db` | Wallos database and settings |
| `./data/logos` | `/var/www/html/images/uploads/logos` | Uploaded images |

## Upgrade notes for existing users

- When upgrading from `6.3.4`, keep the existing `PANEL_APP_PORT_HTTP` and `TIME_ZONE` values. The database and uploaded images continue to use the same mounts: `./data/db` and `./data/logos`.
- On startup, `6.4.0` runs the upstream database migration that adds a nullable dashboard-layout field for each account. Existing accounts keep the default layout, and subscription data and other settings remain in the database. Back up the database and image directories in 1Panel before upgrading.

## Usage

Check the application status, port, and logs in 1Panel after installation. Create a Wallos account on first access, then configure subscriptions and reminders in the web interface.

## References

- [Wallos official project](https://github.com/ellite/Wallos)
- [Wallos 6.4.0 release notes](https://github.com/ellite/Wallos/releases/tag/v6.4.0)
