# Jackett

## 产品介绍

Jackett 是一个种子索引器代理，为媒体管理工具提供统一的 Tracker 搜索接口。

## 主要功能

- 连接多个 Tracker，并通过统一接口转发索引查询。
- 提供 Web 管理界面，用于配置和管理索引器。

## 访问说明

- 安装后通过应用表单配置的 HTTP 端口访问 Web 界面，默认端口为 `9117`。
- `CONFIG_PATH` 保存 Jackett 配置，`DOWNLOAD_PATH` 用作黑洞下载目录。升级前请备份这两个目录。
- 详细说明见 [Jackett 文档](https://docs.linuxserver.io/images/docker-jackett/) 和 [上游项目](https://github.com/Jackett/Jackett)。
