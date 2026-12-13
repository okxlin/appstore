# VanBlog

## Introduction
A simple, practical, and elegant personal blogging system.

## Features
- Publish and manage personal blog content.
- Store blog data in MongoDB and configure a database for the built-in comment system.
- Configure a CDN, time zone, and email address for HTTPS certificate requests.

## Deployment
- This app runs in Docker Compose through 1Panel.
- Supported architecture: amd64.
- Select a MongoDB service and provide the database name, user, and password in the install form.
- Use the HTTP or HTTPS port from the form to open the web UI.

## Ports
| Variable | Description | Default | Required |
| --- | --- | --- | --- |
| PANEL_APP_PORT_HTTP | HTTP port | 40233 | Yes |
| PANEL_APP_PORT_HTTPS | HTTPS port | 40234 | Yes |

## Persistent Data and Upgrades
| Variable | Description | Default | Required |
| --- | --- | --- | --- |
| DATA_PATH | Data path | ./data | Yes |

Back up this data directory before upgrading or migrating. The MongoDB service selected by `MONGO_HOST` stores blog and comment data outside `DATA_PATH`, so back it up separately. The 2.0.0 package continues using the configured MongoDB connection and does not automatically migrate its contents to SQLite. After upgrading, verify posts, comments, and images before removing the old image.

## Configuration
| Variable | Description | Default | Required |
| --- | --- | --- | --- |
| TIME_ZONE | Time zone | Asia/Shanghai | Yes |
| EMAIL | Email for automatic HTTPS certificate requests | - | No |
| VAN_BLOG_CDN_URL | CDN URL | - | No |
| VAN_BLOG_WALINE_DB | Database name for the built-in comment system | waline | No |
| MONGO_HOST | MongoDB service | - | Yes |
| MONGO_DB | Database name | vanblog | Yes |
| PANEL_DB_ROOT_USER | Database username | - | Yes |
| PANEL_DB_ROOT_PASSWORD | Database password | - | Yes |

## Usage
- Check the app status, ports, and logs in the 1Panel app page.
- Set the domain and reverse proxy as needed, and check firewall or security-group rules before exposing the service.

## References
- Website: <https://vanblog.mereith.com>
- Source: <https://github.com/Mereithhh/vanblog>
