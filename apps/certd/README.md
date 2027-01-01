# Certd

## 产品介绍

Certd 是开源 SSL 证书管理工具，可自动申请、部署和续期 SSL 证书。

## 主要功能

- 管理证书及其申请、部署和续期流程。
- 查看证书状态并配置自动化任务。
- 支持 Docker 部署的固定版本、滚动 `latest` 版本和独立 PostgreSQL 版本。

## 部署说明
- 本应用使用 Docker Compose 在 1Panel 中部署。
- 应用分类：安全。
- 支持架构：amd64。
- 可选版本：`latest`、`latest-postgres`；固定版本以应用商店当前版本目录和安装表单为准。
- 安装后按应用表单中的端口访问 Web UI、SSH 或对应服务。

## 端口
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| PANEL_APP_PORT_HTTP | 端口 | 40311 | 是 |

## 数据持久化与升级
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| DATA_PATH | 数据路径 | ./data | 是 |

SQLite 版本将 `DATA_PATH` 挂载到容器的 `/app/data`。从 1.48.0 升级到 1.49.0 时镜像标签更新，数据挂载路径保持不变。升级前请在 1Panel 备份 `DATA_PATH` 指向的目录；原位升级并保留当前自定义路径，不要卸载后重装。升级后检查是否能登录并看到原有证书和任务。

`latest-postgres` 是单独的 PostgreSQL 部署变体，需要配置外部 PostgreSQL 服务。升级已有安装时保持原数据库变体和连接配置，不要把 PostgreSQL 版本与 SQLite 版本互换。

## 配置项
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| DNS_1 | 主 DNS | 223.5.5.5 | 是 |
| DNS_2 | 次 DNS | 119.29.29.29 | 是 |
| TIME_ZONE | 时区 | Asia/Shanghai | 是 |
| HTTPS_PROXY | HTTPS 代理 | - | 否 |
| HTTP_PROXY | HTTP 代理 | - | 否 |
| RESET_ADMIN_PASSWD | 重置管理员密码 | false | 是 |
| IMMEDIATE_TRIGGER | 立即触发定时任务 | false | 是 |

## 使用说明

默认账户为 `admin`，默认密码为 `123456`。首次登录后请立即修改密码。

## 参考资料
- 官网: <https://certd.docmirror.cn>
- 源码: <https://github.com/certd/certd>
