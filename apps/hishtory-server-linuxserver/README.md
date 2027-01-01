# hiSHtory Server

## 产品介绍
hiSHtory Shell 历史同步服务。

## 主要功能
- 在多台设备之间同步 shell 历史记录。
- 支持 SQLite 本地数据库，也可配置 PostgreSQL 连接 URI。
- 由 LinuxServer.io 维护容器镜像。

## 部署说明
- 本应用使用 Docker Compose 在 1Panel 中部署。
- 应用分类：运维。
- 支持架构：amd64、arm64。
- 可选版本：`latest`；固定版本以应用商店当前版本目录和安装表单为准。
- 安装后按应用表单中的端口访问 Web UI、SSH 或对应服务。

## 端口
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| PANEL_APP_PORT_HTTP | HTTP 端口 | 8080 | 是 |

## 数据持久化
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| CONFIG_PATH | 配置文件路径 | ./data/config | 是 |

升级或迁移前，请在 1Panel 中备份上述数据目录。`CONFIG_PATH` 到容器 `/config` 的挂载和默认 `HISHTORY_SQLITE_DB=/config/hishtory.db` 在本次镜像更新中保持不变；已有配置和 SQLite 数据会继续使用同一目录。

## 配置项
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| HISHTORY_SQLITE_DB | SQLite 数据库路径 | /config/hishtory.db | 是 |
| HISHTORY_POSTGRES_DB | PostgreSQL 连接 URI | - | 否 |
| TIME_ZONE | 时区 | Asia/Shanghai | 是 |

## 使用说明
- 安装完成后，在 1Panel 应用页面查看运行状态、端口和日志。
- 首次启用前，请按安装表单填写域名、账号、密码、Token、数据目录等参数。
- 如需对外开放访问，请同步检查防火墙、安全组和反向代理配置。

## 参考资料
- 官网: <https://github.com/ddworken/hishtory>
- 文档: <https://docs.linuxserver.io/images/docker-hishtory-server/>
- 源码: <https://github.com/linuxserver/docker-hishtory-server>
