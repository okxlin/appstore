# Immich

## 产品介绍
Immich 是一个高性能的开源照片和视频管理平台，可将移动设备媒体备份到自托管服务器，并提供时间线、相册、搜索、人脸识别和机器学习功能。

## 主要功能
- 自动备份和管理照片、视频
- 支持时间线、相册、分享和地图
- 提供人脸识别、智能搜索和机器学习服务
- 使用 PostgreSQL、VectorChord 和 Valkey 保存索引与任务状态

## 访问说明
- Web 入口：安装后通过 `http://<服务器 IP>:<HTTP 端口>` 访问。
- 实际端口以安装时填写的 `PANEL_APP_PORT_HTTP` 为准。

## Introduction
Immich is a high-performance open source photo and video management platform for backing up mobile media to a self-hosted server. It includes timelines, albums, search, facial recognition and machine-learning features.

## Features
- Automatically backs up and manages photos and videos
- Supports timelines, albums, sharing and maps
- Provides facial recognition, smart search and machine learning
- Uses PostgreSQL, VectorChord and Valkey for indexes and job state

## 部署说明
- 本应用使用 Docker Compose 在 1Panel 中部署。
- `1.122.3` 和 `release` 使用 Immich 创始人 Alex Tran 的旧 Docker Hub 发布命名空间 `altran1502/immich-*`，不是普通社区重构镜像；当前官方 Compose 已使用 `ghcr.io/immich-app/*`，新安装应优先选择对应的 `3.x` 固定版本。
- 应用分类：媒体。
- 支持架构：amd64。
- 可选版本以应用商店页面为准。
- 安装后按应用表单中的端口访问 Web UI、SSH 或对应服务。

## 端口
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| PANEL_APP_PORT_HTTP | 端口 | 40194 | 是 |

## 数据持久化
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| UPLOAD_LOCATION | 上传用文件夹路径 | ./data/upload | 是 |
| CACHE_PATH | 缓存文件夹路径 | ./data/cache | 是 |
| SERVER_CACHE_PATH | Immich 服务端缓存文件夹路径 | ./data/server-cache | 是 |
| DB_PATH | 数据库文件夹路径 | ./data/data | 是 |

升级或迁移前，请在 1Panel 中备份上述数据目录。

从 `1.132.3` 升级到 `release` 或新版本前请特别注意：

- 仍在 `1.122.3` 或更早 1.x 版本的实例，应先升级到 `1.132.3` 并确认服务正常，再迁移到 `release` 或当前固定版本；不要跳过此过渡版本。

- 必须先备份 `UPLOAD_LOCATION`，并通过 PostgreSQL 导出方式备份数据库；运行中的 `DB_PATH` 热拷贝不能作为可靠数据库备份。
- 数据库镜像会从已弃用的 `pgvecto-rs` 切换到官方 VectorChord 兼容镜像。首次启动会执行扩展迁移和索引重建，大型图库可能需要较长时间。
- 完成 VectorChord 迁移后不可降级到低于 `1.133.0` 的 Immich 版本。
- v3 包含 API 等破坏性变更，依赖 Immich API 的第三方工具需要按官方 v3 migration guide 检查兼容性。
- 移动客户端应在服务器升级前更新到与服务器主版本兼容的版本。

从 `3.1.0` 升级到 `3.4.2` 保持四服务拓扑、上传/缓存/数据库路径和 PostgreSQL 镜像不变，仅更新 Immich server 与 machine-learning 镜像。首次启动仍可能执行数据库迁移；升级前请备份上传目录和 PostgreSQL 数据库，并等待所有服务恢复健康。

### 4.0.0 迁移提醒

- 从 `3.4.3` 升级到 `4.0.0` 前，先备份 `UPLOAD_LOCATION`，并用 `pg_dump` 等 PostgreSQL 导出方式备份数据库；不要把运行中的 `DB_PATH` 热拷贝当作数据库备份。
- 此版本保留现有 PostgreSQL 14 镜像，Immich v4 仍支持 PostgreSQL 14。升级 PostgreSQL 19 是单独的可选迁移；必须按官方步骤停服务并使用 `19-vectorchord1.5.0-upgrade` 镜像完成转换，不能只把数据库镜像标签改成普通 PostgreSQL 19。
- `SERVER_CACHE_PATH` 给 Immich server 挂载 `/cache`，`CACHE_PATH` 继续给 machine-learning 挂载 `/cache`。服务端缓存可重新下载，建议放在本地 SSD；新建路径默认为 `./data/server-cache`。
- v4 服务端不支持 v2 移动客户端，请先升级客户端到 v3 或 v4。Helmet 安全响应头默认启用，使用自定义地图样式或跨站 iframe 时需按官方说明调整配置。

### v4.0.0 migration notes

- Before upgrading from `3.4.3` to `4.0.0`, back up `UPLOAD_LOCATION` and export PostgreSQL with `pg_dump` or an equivalent database-aware method. A hot copy of the running `DB_PATH` is not a reliable database backup.
- This release keeps the existing PostgreSQL 14 image, which remains supported by Immich v4. PostgreSQL 19 is an optional, separate migration: stop the services and use the official `19-vectorchord1.5.0-upgrade` image as documented. Do not change only the image tag to a regular PostgreSQL 19 image.
- `SERVER_CACHE_PATH` mounts `/cache` for Immich server; `CACHE_PATH` remains the machine-learning `/cache`. Server cache data can be downloaded again, and local SSD storage is recommended. The new path defaults to `./data/server-cache`.
- Immich v4 does not support v2 mobile clients; update clients to v3 or v4 first. Helmet security headers are enabled by default, so custom map styles or cross-origin iframe embedding may need configuration changes.

## 配置项
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| PANEL_DB_NAME | 数据库名 | immich | 是 |
| PANEL_DB_USER | Postgres 数据库用户 | postgres | 是 |
| PANEL_DB_USER_PASSWORD | Postgres 数据库用户密码 | immich | 是 |
| DB_STORAGE_TYPE | 数据库存储介质类型 | SSD | 是 |

## 使用说明
- 安装完成后，在 1Panel 应用页面查看运行状态、端口和日志。
- 数据库位于机械硬盘时将 `DB_STORAGE_TYPE` 设为 `HDD`，SSD 或 NVMe 保持 `SSD`。
- 首次启用前，请按安装表单填写域名、账号、密码、Token、数据目录等参数。
- 如需对外开放访问，请同步检查防火墙、安全组和反向代理配置。

## 参考资料
- 官网: <https://immich.app>
- 文档: <https://docs.immich.app>
- v3 迁移指南: <https://immich.app/blog/v3-migration>
- v4 迁移指南: <https://immich.app/blog/v4-migration>
- VectorChord 升级说明: <https://docs.immich.app/install/upgrading/#migrating-to-vectorchord>
- 源码: <https://github.com/immich-app/immich>
