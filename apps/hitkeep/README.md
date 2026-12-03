# HitKeep

## 产品介绍

HitKeep 是一个注重隐私的网站与产品分析平台。它将仪表盘、DuckDB 存储和事件队列整合在单个容器中，不需要额外部署数据库或缓存服务。

## 主要功能

- 无 Cookie 的页面访问、访客、事件、转化和渠道分析
- 多站点仪表盘、目标、漏斗、UTM 与 Web Vitals 报表
- 团队权限、共享链接、API 客户端和只读 MCP 接口
- 内置 DuckDB，数据库通过持久卷保存；归档与备份保存在配置的数据目录中

## 访问说明

- 安装后通过配置的端口打开 HitKeep，并创建首个管理员账户。
- 公开访问地址必须与浏览器实际使用的协议、域名和端口一致；通过反向代理访问时建议填写 HTTPS 地址。
- JWT 密钥用于会话签名，升级或重启时必须保持不变。

## 升级注意事项

2.20.2 起，DuckDB 数据迁移到 `HITKEEP_DATA_DIR/database`。旧版本把数据库放在 Docker 自动创建的匿名卷中；升级脚本会在停机期间迁移唯一匹配的旧卷，并保留原卷作为恢复副本。若检测到多个候选卷，升级会中止；请在升级表单的 `HITKEEP_LEGACY_VOLUME` 中填写旧容器挂载在 `/var/lib/hitkeep/data` 的卷名后重试。可在升级前用 `docker inspect <容器名> --format '{{range .Mounts}}{{if eq .Destination "/var/lib/hitkeep/data"}}{{.Name}}{{end}}{{end}}'` 查看该卷名。

升级前请备份 `HITKEEP_DATA_DIR` 指向的整个目录，并单独备份 Docker 数据卷中的数据库。升级期间不要让新旧实例同时写入同一数据。若需回退到 2.20.1，请保留旧卷和 `HITKEEP_JWT_SECRET`，并在旧版 Compose 的 `volumes` 中增加 `"${HITKEEP_DATA_DIR}/database:/var/lib/hitkeep/data"` 后再启动；否则 1Panel 重建容器时会重新挂载一个空匿名卷。

## Introduction

HitKeep is a privacy-first web and product analytics platform that combines its dashboard, DuckDB storage, and event queue in a single container.

## Features

- Cookie-free pageview, visitor, event, conversion, and acquisition analytics
- Multi-site dashboards, goals, funnels, UTM reporting, and Web Vitals
- Team permissions, share links, API clients, and a read-only MCP endpoint
- Persistent embedded storage without a separate database or cache service
