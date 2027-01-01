# Calibre

## 产品介绍

Calibre 电子书管理与桌面服务，使用 LinuxServer.io 提供的镜像部署。

## 主要功能

- 通过浏览器访问 Calibre 桌面界面。
- 支持 HTTP、HTTPS 和 Webserver 端口配置。
- 将 `/config` 持久化到主机目录，保存应用配置与书库数据。
- 可配置 Basic Auth 账号、密码、时区和桌面语言区域。

## 部署说明

- 本应用通过 Docker Compose 在 1Panel 中部署。
- 支持 amd64、arm64。
- 桌面 Web UI 的 HTTPS 端口默认为 `8181`；`8080` 用于 HTTP/反向代理访问。Calibre 内置 Webserver 使用 `8081`，需在 Calibre 偏好设置中启用。

## 数据持久化

`CONFIG_PATH` 映射到容器内 `/config`，用于保存 Calibre 数据库、书库与配置。首次设置 Calibre 时，书库位置应使用 `/config/Calibre Library`。升级前建议备份该目录。

本次版本更新只更换 Calibre 镜像 tag；Compose 服务、端口、环境变量和 `/config` 挂载保持不变。已有安装继续沿用当前的 `CONFIG_PATH`、账号及其他环境变量，升级不会要求迁移数据目录。

## 配置项

| 变量 | 说明 | 默认值 |
| --- | --- | --- |
| `PANEL_APP_PORT_HTTP` | HTTP 端口 | `8080` |
| `PANEL_APP_PORT_HTTPS` | HTTPS 端口 | `8181` |
| `PANEL_APP_PORT_WEBSERVER` | Webserver 端口 | `8081` |
| `CONFIG_PATH` | 主机端配置与数据目录 | `./data/config` |
| `CUSTOM_USER` | Basic Auth 用户名 | `admin` |
| `PASSWORD` | Basic Auth 密码 | 新安装时由 1Panel 随机生成 |
| `TIME_ZONE` | 时区 | `Asia/Shanghai` |
| `CLI_ARGS` | Calibre 命令行参数 | 空 |
| `TITLE` | 浏览器页面标题 | `Calibre` |
| `SELKIES_UI_TITLE` | Selkies 页面标题 | `Selkies` |
| `DASHBOARD` | Selkies 仪表盘界面 | `selkies-dashboard` |
| `LC_ALL` | 桌面语言区域 | `zh_CN.UTF-8` |

## 使用说明

安装后使用 `CUSTOM_USER` 和 `PASSWORD` 登录 Basic Auth。修改端口或数据目录时，请通过 1Panel 应用表单调整，并在升级前确认现有数据目录已备份。

## 参考资料

- [Calibre 官网](https://calibre-ebook.com/)
- [LinuxServer.io Calibre 文档](https://docs.linuxserver.io/images/docker-calibre/)
- [LinuxServer.io Calibre 源码](https://github.com/linuxserver/docker-calibre)
