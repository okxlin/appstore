# Jackett

## 产品介绍
Jackett 是一个 tracker 索引器代理，可将多种 tracker 搜索接口统一提供给下载客户端。

## 主要功能
- 统一管理并查询多种 tracker。
- 向下载客户端提供 Torznab 等兼容接口。
- 使用由 LinuxServer.io 维护的容器镜像。

## 部署说明
- 本应用使用 Docker Compose 在 1Panel 中部署。
- 应用分类：媒体。
- 支持架构：amd64、arm64。
- 可选版本：`latest`；固定版本以应用商店当前版本目录和安装表单为准。
- 安装后按应用表单中的端口访问 Web UI、SSH 或对应服务。

## 端口
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| PANEL_APP_PORT_HTTP | HTTP 端口 | 9117 | 是 |

## 数据持久化
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| CONFIG_PATH | 配置文件路径 | ./data/config | 是 |
| DOWNLOAD_PATH | 黑洞下载目录 | ./data/downloads | 是 |

升级或迁移前，请在 1Panel 中备份配置和下载目录。本次镜像更新不改变 `CONFIG_PATH`、`DOWNLOAD_PATH` 的挂载目标和现有配置；升级后继续沿用原有目录。

## 配置项
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| TIME_ZONE | 时区 | Asia/Shanghai | 是 |
| AUTO_UPDATE | 自动更新 | true | 是 |
| RUN_OPTS | 额外运行参数 | - | 否 |

## 使用说明
- 安装完成后，在 1Panel 应用页面查看运行状态、端口和日志。
- 首次启用前，请按安装表单填写域名、账号、密码、Token、数据目录等参数。
- 如需对外开放访问，请同步检查防火墙、安全组和反向代理配置。

## 参考资料
- 官网: <https://github.com/Jackett/Jackett>
- 文档: <https://docs.linuxserver.io/images/docker-jackett/>
- 源码: <https://github.com/linuxserver/docker-jackett>
