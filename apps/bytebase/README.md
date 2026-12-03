# Bytebase

## 应用简介
开源的数据库 DevOps 工具。

英文说明：An open-source database DevOps tool.

## 部署说明
- 本应用使用 Docker Compose 在 1Panel 中部署。
- 应用分类：运维。
- 支持架构：amd64。
- 可选版本以应用商店当前版本目录和安装表单为准。
- 安装后按应用表单中的端口访问 Web UI、SSH 或对应服务。

## 端口
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| POSTGRES_PORT | Postgres数据库服务端口 | 5432 | 是 |
| PANEL_APP_PORT_HTTP | 端口 | 40171 | 是 |

## 数据持久化
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| DATA_PATH | 数据存放文件夹 | ./data | 是 |

升级或迁移前，请在 1Panel 中备份上述数据目录。

Bytebase 元数据存放在所选的 PostgreSQL 数据库中；升级或迁移前也要备份该数据库。Bytebase 不支持原地降级。回退时先停止 Bytebase，再将 PostgreSQL 数据库和数据目录恢复到同一备份时间点。多实例部署请在升级前停止其他实例，避免旧版和新版同时使用同一数据目录。

## 配置项
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| POSTGRES_HOST | Postgres数据库服务 | - | 是 |
| PANEL_DB_NAME | 数据库名 | bytebase | 是 |
| PANEL_DB_USER | 数据库用户 | - | 是 |
| PANEL_DB_USER_PASSWORD | 数据库用户密码 | - | 是 |

## 使用说明
- 安装完成后，在 1Panel 应用页面查看运行状态、端口和日志。
- 首次启用前，请按安装表单填写域名、账号、密码、Token、数据目录等参数。
- 如需对外开放访问，请同步检查防火墙、安全组和反向代理配置。

## 参考资料
- 官网: <https://www.bytebase.com>
- 文档: <https://www.bytebase.com/docs>
- 源码: <https://github.com/bytebase/bytebase>
