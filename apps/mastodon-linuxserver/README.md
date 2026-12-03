# Mastodon

## 产品介绍

Mastodon 是由 LinuxServer.io 打包维护的 ActivityPub 社交网络服务，可用于部署独立的联邦社交实例。

## 主要功能

- 通过 ActivityPub 与其他 Mastodon 及兼容服务器组成联邦网络。
- 提供时间线、媒体上传、通知、内容审核和管理功能。
- 使用 PostgreSQL、Redis 和持久化配置目录保存实例数据。

## 访问说明

- 本应用使用 Docker Compose 在 1Panel 中部署。
- 应用分类：网站。
- 支持架构：amd64、arm64。
- 可选版本：`latest`；固定版本以应用商店当前版本目录和安装表单为准。
- 安装后按应用表单中的端口访问 Web UI、SSH 或对应服务。

## 端口
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| PANEL_APP_PORT_HTTP | HTTP 端口 | 80 | 是 |
| PANEL_APP_PORT_HTTPS | HTTPS 端口 | 443 | 是 |
| SMTP_PORT | SMTP 端口 | 25 | 是 |

## 数据持久化
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| CONFIG_PATH | 配置文件路径 | ./data/config | 是 |
| DB_DATA_PATH | 数据库数据目录 | ./data/db | 是 |
| REDIS_DATA_PATH | Redis 数据目录 | ./data/redis | 是 |

升级或迁移前，请在 1Panel 中备份上述数据目录。

## 5.0.0 升级说明

从 4.7.6 升级到 5.0.0 是主版本升级。上游发布说明标记了数据库迁移和 streaming 服务重启。升级前请在 1Panel 中备份并确认可恢复 `CONFIG_PATH`、`DB_DATA_PATH` 和 `REDIS_DATA_PATH`。等待新版本完成启动后再使用实例，不要让旧版本与新版本同时连接同一数据库。数据库迁移完成后，不要只切回 4.7.6 镜像；如需回滚，请停止应用、恢复升级前的三份数据备份，再启动旧版本。详见 [Mastodon 5.0.0 发布说明](https://github.com/mastodon/mastodon/releases/tag/v5.0.0)。

## 配置项
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| LOCAL_DOMAIN | 实例域名 | - | 是 |
| WEB_DOMAIN | Web 域名 | - | 否 |
| MASTODON_PROMETHEUS_EXPORTER_ENABLED | Prometheus 导出器 | false | 否 |
| DB_HOST | 数据库主机 | mastodon-db | 是 |
| DB_PORT | 数据库端口 | 5432 | 是 |
| DB_USER | 数据库用户名 | mastodon | 是 |
| DB_NAME | 数据库名称 | mastodon | 是 |
| REDIS_HOST | Redis 主机 | mastodon-redis | 是 |
| REDIS_PORT | Redis 端口 | 6379 | 是 |
| DB_PASSWORD | 数据库密码 | 安装时自动生成 | 是 |
| ACTIVE_RECORD_ENCRYPTION_PRIMARY_KEY | 密钥值 | 安装时自动生成 | 是 |
| ACTIVE_RECORD_ENCRYPTION_DETERMINISTIC_KEY | 密钥值 | 安装时自动生成 | 是 |
| ACTIVE_RECORD_ENCRYPTION_KEY_DERIVATION_SALT | 密钥值 | 安装时自动生成 | 是 |
| SECRET_KEY_BASE | 密钥值 | 安装时自动生成 | 是 |
| OTP_SECRET | 密钥值 | 安装时自动生成 | 是 |
| VAPID_PRIVATE_KEY | 密钥值 | 安装时自动生成 | 是 |
| VAPID_PUBLIC_KEY | 密钥值 | 安装时自动生成 | 是 |

## 使用说明
- 安装完成后，在 1Panel 应用页面查看运行状态、端口和日志。
- 首次安装时请填写 `LOCAL_DOMAIN`、SMTP、数据库/Redis 与数据目录等参数；密钥类字段可留空由脚本按上游格式自动生成。
- 对外访问时，请确保反向代理、DNS 与 `LOCAL_DOMAIN` 保持一致，否则首页可能返回 403 或跳转异常。
- 如需对外开放访问，请同步检查防火墙、安全组和反向代理配置。

## 参考资料
- 官网: <https://joinmastodon.org/>
- 文档: <https://docs.linuxserver.io/images/docker-mastodon/>
- 源码: <https://github.com/linuxserver/docker-mastodon>

## Introduction

Mastodon is an ActivityPub social network server packaged and maintained by LinuxServer.io for running an independent federated social instance.

## Upgrade notes

Upgrading from 4.7.6 to 5.0.0 is a major release change. The upstream release notes flag database migrations and a streaming-server restart. Before upgrading, make and verify 1Panel backups of `CONFIG_PATH`, `DB_DATA_PATH`, and `REDIS_DATA_PATH`. Wait for the new version to finish starting before using the instance, and do not run old and new versions against the same database at the same time. After database migration, do not roll back by changing only the image tag; stop the app, restore all three pre-upgrade data backups, and then start the old version. See the [Mastodon 5.0.0 release notes](https://github.com/mastodon/mastodon/releases/tag/v5.0.0).

## Features

- Federate with Mastodon and other compatible ActivityPub servers.
- Provide timelines, media uploads, notifications, moderation, and administration.
- Persist instance data with PostgreSQL, Redis, and a dedicated configuration directory.
