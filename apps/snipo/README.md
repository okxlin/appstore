# Snipo

## 产品介绍

Snipo 是一个面向单用户的轻量级代码片段管理器，支持在一个自托管实例中组织、搜索和分享多文件代码片段。

## 主要功能

- 多文件代码片段、语法高亮、文件夹、标签、搜索和历史记录
- 公开链接、软删除、过期时间和备份恢复
- 可按权限创建读、写和管理 API Token
- 使用内置 SQLite 数据库，无需外部数据库

## 访问说明

安装时设置主密码，随后通过 `http://<服务器 IP>:<端口>` 访问并登录。Snipo 只有一个共享的主密码和数据库，不提供多用户或租户隔离。默认绑定 `127.0.0.1`；远程访问应通过 1Panel 的 HTTPS 反向代理发布。

## 数据与安全

- 数据库、自动生成的加密盐和备份数据保存在 `APP_DATA_DIR` 中。相对路径会在安装时解析到应用级 `retained-data/<容器名>` 目录；初始化和升级钩子会保留并恢复该数据路径。已有绝对路径会规范化到同一实际目录，升级时不会新建空目录替代丢失的数据目录。首次使用自定义绝对路径时，先创建目录并将所有者设为 UID/GID `1000:1000`。升级或迁移前应备份 SQLite 数据库、WAL/SHM 文件、`.encryption_salt` 和重要备份。
- 容器以 UID/GID `1000:1000` 运行，根文件系统只读，丢弃全部 Linux capabilities，并只提供一个小型可写 `/tmp`。
- 默认启用公开片段、API Token 和备份恢复功能，可在安装表单中关闭不需要的功能。
- 从 2.2.10 升级到 2.2.11 时，保持 `APP_DATA_DIR`、`SNIPO_SESSION_SECRET` 和 `SNIPO_ENCRYPTION_SALT` 不变。2.2.11 启动时会自动执行数据库迁移；升级后检查 `/health`，并验证现有片段读写、备份恢复和重启持久化。新版本的密码保护备份采用带版本标记的加密格式，旧 `.enc` 备份仍可解密。
- 公开片段可由持有链接的任何人访问。对公网部署时应启用 HTTPS，并避免绕过反向代理直接访问应用端口。

## Introduction

Snipo is a lightweight, single-user snippet manager for organizing, searching, and sharing multi-file code snippets in one self-hosted instance.

## Features

- Multi-file snippets, syntax highlighting, folders, tags, search, and history
- Public links, soft deletion, expiration, and backup/restore
- Read, write, and administrative API tokens
- Embedded SQLite storage without an external database

## Usage And Security

- Set the master password during installation, then sign in at `http://<server-ip>:<port>`. Snipo has one shared password and database; it does not provide multi-user isolation.
- The service binds to `127.0.0.1` by default. Publish it remotely through a 1Panel HTTPS reverse proxy.
- `APP_DATA_DIR` stores the SQLite database, generated encryption salt, and backups. Relative paths resolve under the app-level `retained-data/<container-name>` directory. The init and upgrade hooks preserve and restore this path. Existing absolute paths resolve to the same actual directory; an upgrade fails instead of creating an empty replacement when that directory is missing. For a new custom absolute path, create the directory first and set its owner to UID/GID `1000:1000`.
- The container runs as UID/GID `1000:1000`, uses a read-only root filesystem, drops all Linux capabilities, and receives only a small writable `/tmp`.
- For an upgrade from 2.2.10 to 2.2.11, keep `APP_DATA_DIR`, `SNIPO_SESSION_SECRET`, and `SNIPO_ENCRYPTION_SALT` unchanged. The application runs its database migration at startup. After upgrading, check `/health`, existing snippet reads and writes, backup restore, and persistence after restart. Version 2.2.11 uses a versioned encryption format for password-protected backups and can still decrypt legacy `.enc` backups.
- Public snippets are accessible to anyone with their link. Review the public-sharing, API-token, and backup switches before exposing the service.

## References

- Project: <https://github.com/MohamedElashri/snipo>
- Stable release: <https://github.com/MohamedElashri/snipo/releases/tag/v2.2.11>
- Deployment guide: <https://github.com/MohamedElashri/snipo/blob/v2.2.11/docs/deployment.md>
- Security model: <https://github.com/MohamedElashri/snipo/blob/v2.2.11/SECURITY.md>
- License: <https://github.com/MohamedElashri/snipo/blob/v2.2.11/LICENSE> (AGPL-3.0)
