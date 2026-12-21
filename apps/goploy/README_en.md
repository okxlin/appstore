## Introduction

**Goploy** (`go + deploy`) is a lightweight, self-hosted web deployment and server operations platform built with Go and Vue 3. It unifies code release, one-click rollback, health monitoring, and day-to-day server operations in a single web interface.

## Features

- **Multi-Source Deployment & Instant Rollback**: Supports Git, SVN, FTP, SFTP, and script-only projects; deploys to Linux, macOS, and Windows servers via Rsync, SFTP, or custom scripts with symlink-based atomic releases and fast rollback.
- **Automation & Notifications**: Includes Webhook auto-deployment, release review workflows, lifecycle hooks, and notifications for WeCom, DingTalk, Feishu (Lark), and custom Webhooks.
- **Monitoring & Operations**: Provides HTTP, TCP, Ping, process, and custom script health checks, recorded Web SSH terminals (Xterm), online SFTP file management, second-level cron jobs, and server metrics via Goploy-Agent.
- **Security & Audit**: Supports multi-namespace isolation, fine-grained RBAC, LDAP, API Key authentication, and audit logs for logins, operations, and deployments.

## Usage

- Install and start a **MySQL** or **MariaDB** service in the 1Panel App Store first, then link it in the installation form.
- On first startup, Goploy automatically initializes the database schema and writes `goploy.toml` inside the app's `data/` directory.
- Open `http://<server-ip>:<port>` after installation. The default credentials are `admin` / `admin!@#`; change the password immediately after your first login.
