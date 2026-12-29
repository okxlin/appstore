# Beszel-Agent

## 应用简介
一个轻量级服务器资源监控工具 (客户端)。

英文说明：A lightweight server resource monitoring hub (Agent).

## 部署说明
- 本应用使用 Docker Compose 在 1Panel 中部署。
- 应用分类：工具。
- 支持架构：amd64。
- 可选版本：`latest`；固定版本以应用商店当前版本目录和安装表单为准。
- 安装后按应用表单中的端口访问 Web UI、SSH 或对应服务。

## 高风险权限

> **高风险：本应用挂载宿主机 Docker Socket，并使用 host 网络。**

容器内能访问 `/var/run/docker.sock` 的进程可以调用宿主机 Docker API 管理容器和镜像，通常等同于获得宿主机 root 控制能力。`network_mode: host` 共享宿主机网络命名空间，绕过端口发布隔离。请只在可信环境部署，并限制可修改应用配置的用户。

## 端口
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| PANEL_APP_PORT_HTTP | 端口 | 40332 | 是 |

## 数据持久化
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| DOCKER_SOCK_PATH | Docker 套接字路径 | /var/run/docker.sock | 是 |

升级或迁移前，请在 1Panel 中备份上述数据目录。

## 配置项
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| KEY | 密钥 | ssh-xxx | 是 |

## 使用说明
- 安装完成后，在 1Panel 应用页面查看运行状态、端口和日志。
- 首次启用前，请按安装表单填写域名、账号、密码、Token、数据目录等参数。
- 如需对外开放访问，请同步检查防火墙、安全组和反向代理配置。

## 参考资料
- 官网: <https://github.com/henrygd/beszel>
