# OpenClaw

## 产品介绍
开源、自托管的个人 AI 助手。

## 主要功能
- 通过多个消息渠道使用个人 AI 助手。
- 管理持久化配置和工作区。

英文说明：Your own personal AI assistant.

## 部署说明
- 本应用使用 Docker Compose 在 1Panel 中部署。
- 应用分类：AI。
- 支持架构：amd64、arm64。
- 当前固定版本 `*-sandbox` 镜像仅提供 `linux/amd64`；arm64 主机请选择其他支持该架构的版本。
- 可选版本：`2026.12.27-sandbox`、`2026.12.27` 和 `latest`。Sandbox 镜像只支持 amd64。
- 安装后按应用表单中的端口访问 Web UI、SSH 或对应服务。

## 高风险权限

> **高风险：仅 `*-sandbox` 版本挂载宿主机 Docker Socket；普通固定版本与 `latest` 不挂载。**

Sandbox 容器内能访问 Docker Socket 的进程可以调用宿主机 Docker API 管理容器和镜像，通常可借此获得等同宿主机 root 的控制能力。请只在可信环境部署该版本，并限制可访问和修改本应用配置的用户。

`DOCKER_GID` 默认是 `999`。若 Docker Socket 的组 ID 不同，请在应用表单中填写宿主机执行 `stat -c '%g' /var/run/docker.sock` 的结果，再重建容器。旧安装未设置该变量时仍使用 Compose 的 `999` 回退值；升级不会改动配置目录、工作区或端口。开放 Docker Socket 等同授予 Docker daemon 管理权限。

## 端口
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| PANEL_APP_PORT_HTTP | Web UI 端口 | 18789 | 是 |
| PANEL_APP_PORT_BRIDGE（旧版 `OPENCLAW_BRIDGE_PORT`） | Bridge 端口 | 18790 | 是 |

## 数据持久化
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| OPENCLAW_CONFIG_DIR | OpenClaw 配置文件路径 | ./data/conf | 是 |
| OPENCLAW_WORKSPACE_DIR | OpenClaw 工作区路径 | ./data/workspace | 是 |

升级或迁移前，请在 1Panel 中备份上述数据目录。

## 升级提醒
- Sandbox 升级（包括从 `2026.12.26-sandbox` 升级到 `2026.12.27-sandbox`）会保留现有配置目录、工作区和 Bridge 端口。旧 `.env` 中的 `OPENCLAW_BRIDGE_PORT` 会作为兼容回退值；新表单使用 `PANEL_APP_PORT_BRIDGE`。
- Sandbox 升级会调用初始化脚本；只有 `openclaw.json` 缺失或为空时才执行首次 onboard。非空配置文件和工作区内容不会被重建或搬移。
- Sandbox 表单新增 `DOCKER_GID`（默认 `999`）。升级后若 Socket 组 ID 不同，请按上文查询并更新该值；这只调整容器附加组，不迁移 OpenClaw 配置或工作区。
- 升级时保持 `OPENCLAW_CONFIG_DIR` 和 `OPENCLAW_WORKSPACE_DIR` 原值。默认相对路径继续指向同一 1Panel 应用数据目录；已有绝对路径必须存在，脚本不会更改该路径下的属主或文件内容。
- 普通版本升级只迁移旧 Bridge 端口字段，不重新执行首次初始化，也不搬移已有配置或工作区数据。
- 升级前请在 1Panel 中备份 `data/conf` 和 `data/workspace`。

## 配置项
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| OPENCLAW_GATEWAY_BIND | OpenClaw 网关绑定 | lan | 是 |
| OPENCLAW_MODE | OpenClaw 模式 | local | 是 |
| OPENCLAW_GATEWAY_TOKEN | 网关令牌 (建议越复杂越好，可使用 `openssl rand -hex 32` 生成) | - | 是 |

## 使用说明
- 安装完成后，在 1Panel 应用页面查看运行状态、端口和日志。
- 首次启用前，请按安装表单填写域名、账号、密码、Token、数据目录等参数。
- 如需对外开放访问，请同步检查防火墙、安全组和反向代理配置。

## 参考资料
- 官网: <https://openclaw.ai/>
- 文档: <https://docs.openclaw.ai/>
- 源码: <https://github.com/openclaw/openclaw>
