# OneDev

## 产品介绍
具有 CI/CD 和 Kanban 的自托管 Git 服务器。

## 主要功能
- 自托管 Git 仓库管理。
- 集成 CI/CD 构建和 Kanban 项目管理。

## 部署说明
- 本应用使用 Docker Compose 在 1Panel 中部署。
- 应用分类：运维。
- 支持架构：amd64。
- 可选版本：固定版 `18.0.0` 和 `latest`。
- 安装后按应用表单中的端口访问 Web UI、SSH 或对应服务。

## 端口
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| PANEL_APP_PORT_HTTP | 端口 | 40085 | 是 |
| PANEL_APP_PORT_SSH | SSH端口 | 40086 | 是 |

## 数据持久化
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| DATA_PATH | 数据文件夹路径 | ./data | 是 |

升级或迁移前，请在 1Panel 中备份上述数据目录。

## 老用户升级

- 从 `17.2.13` 升级到 `18.0.0` 时，保留现有 `DATA_PATH`、Web 端口和 SSH 端口。旧安装的 `SSH_PORT` 会作为兼容回退值供新 Compose 使用，不需要手工改写旧 `.env`；新安装使用 `PANEL_APP_PORT_SSH`。服务仍将完整数据目录挂载到 `/opt/onedev`；升级前请先在 1Panel 备份该目录。
- OneDev `18.0.0` 的上游兼容说明列出了 `17.2.12` 的 MySQL 驱动迁移；当前固定版 `17.2.13` 已包含该改动。若自定义了 JDBC 选项，请按上游说明确认 MariaDB Connector/J 兼容性。

## 安全风险

- 本应用将宿主机 `/var/run/docker.sock` 挂载到容器。容器可通过 Docker API 控制宿主机上的其他容器，通常等同于获得宿主机 root 权限。仅在可信环境部署，并限制对面板和应用的访问。

## 使用说明
- 安装完成后，在 1Panel 应用页面查看运行状态、端口和日志。
- 首次启用前，请按安装表单填写域名、账号、密码、Token、数据目录等参数。
- 如需对外开放访问，请同步检查防火墙、安全组和反向代理配置。

## 参考资料
- 官网: <https://onedev.io>
- 文档: <https://docs.onedev.io>
- 源码: <https://github.com/theonedev/onedev>
- 18.0.0 发布: <https://github.com/theonedev/onedev/releases/tag/v18.0.0>
- 升级兼容说明: <https://code.onedev.io/onedev/server/~builds/9008/markdown/Incompatibilities/server-product/system/incompatibilities/incompatibilities.md>
