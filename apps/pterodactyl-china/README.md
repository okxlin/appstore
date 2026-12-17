# Pterodactyl (翼龙中国版)

## 应用简介
一个免费的开源游戏服务器管理面板（前端）。

英文说明：open-source game server management panel(panel).

## 部署说明
- 本应用使用 Docker Compose 在 1Panel 中部署。
- 应用分类：游戏。
- 支持架构：amd64、arm64。
- 可选版本：`latest`；固定版本以应用商店当前版本目录和安装表单为准。
- 安装后按应用表单中的端口访问 Web UI、SSH 或对应服务。

## 端口
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| PANEL_APP_PORT_HTTP | HTTP 端口 | 40222 | 是 |
| MAIL_PORT | 邮件端口 | 1025 | 是 |

## 数据持久化
- `./data/var/:/app/var/`
- `./data/nginx/:/etc/nginx/http.d/`
- `./data/certs/:/etc/letsencrypt/`
- `./data/logs/:/app/storage/logs`

升级或迁移前，请在 1Panel 中备份上述数据目录。

## 从 1.x 升级到 2.0

这是主版本迁移，请先在隔离副本上完成升级并确认数据可用，再升级正式实例。升级前备份外部 MySQL/MariaDB 数据库和本应用的数据目录；测试副本使用独立数据库和 Redis，并与正式 Wings 节点、邮件、备份存储及 webhook 隔离。

Pterodactyl 2.0 上游测试的数据库版本为 MySQL 8/9 和 MariaDB 10.11/11；更旧的数据库先升级。此版本 Compose 会在容器启动时运行数据库迁移，请勿再执行 `php artisan p:upgrade`。升级时保留现有数据库配置和 `data/var/` 中的应用状态。

2.0 会将 nests 转换为 tags，并移除 Application API 的 `/api/application/nests` 接口。依赖该接口的计费模块、自动化或扩展，请先确认兼容 2.0；升级后检查 egg/tag 配置。详见 [1.x 升级指南](https://docs.pterodactyl.top/v2/upgrading/upgrading-from-v1)、[升级测试指南](https://docs.pterodactyl.top/v2/upgrading/testing-the-upgrade) 和 [1.x 变更说明](https://docs.pterodactyl.top/v2/upgrading/changes-from-v1)。

## 配置项
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| USER_UID | 用户 UID | 1000 | 是 |
| USER_GID | 用户 GID | 1000 | 是 |
| PANEL_DB_TYPE | 数据库服务 | mysql | 是 |
| PANEL_DB_NAME | 数据库名 | pterodactyl | 是 |
| PANEL_DB_USER | 数据库用户 | pterodactyl | 是 |
| PANEL_DB_USER_PASSWORD | 数据库用户密码 | pterodactyl | 是 |
| PANEL_DB_SSL_CA | 可选 MySQL CA 证书路径；证书放在现有 `./data/var/` 挂载目录，并填写容器内路径，例如 `/app/var/mysql-ca.pem`。 | 空 | 否 |
| PANEL_APP_URL | 外部访问地址 | http://localhost:40222 | 是 |
| PANEL_ADMIN_PASSWORD | 首次初始化管理员密码；留空时自动生成并保存到 `./data/var/.admin-password` | 自动生成 | 否 |
| PANEL_REDIS_DB_HOST | 缓存服务服务 | - | 是 |
| PANEL_REDIS_ROOT_PASSWORD | 缓存服务服务密码 | - | 是 |
| MAIL_FROM | 预设作者邮箱 | noreply@example.com | 是 |

## 使用说明
### 默认账户

- 账户：**admin**
- 安装时可在 `PANEL_ADMIN_PASSWORD` 中填写初始密码；留空时会生成随机密码。首轮安装使用的密码会保存到应用目录下的 `./data/var/.admin-password`，文件权限仅允许容器所有者读取。登录后请修改密码，确认新密码可用后再删除该文件。
- 已有 `./data/var/initialized` 标记的实例升级时会保留现有账户和密码，不会重置。若旧实例仍在使用历史默认密码 `123456`，请登录后立即更改。

初始管理员密码至少 8 个字符。

## 参考资料
- 官网: <https://pterodactyl.top>
- 文档: <https://docs.pterodactyl.top>
- 源码: <https://github.com/pterodactyl-china/panel>
