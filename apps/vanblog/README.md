# VanBlog

## 产品介绍
一款简洁实用优雅的个人博客系统。

## 主要功能
- 发布和管理个人博客内容。
- 使用 MongoDB 保存博客数据，并可配置内嵌评论数据库。
- 支持自定义 CDN、时区和 HTTPS 证书申请邮箱。

## 部署说明
- 本应用使用 Docker Compose 在 1Panel 中部署。
- 应用分类：网站。
- 支持架构：amd64。
- 可选版本：`latest`；固定版本以应用商店当前版本目录和安装表单为准。
- 安装后按应用表单中的 HTTP/HTTPS 端口访问 Web UI。

## 端口
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| PANEL_APP_PORT_HTTP | HTTP 端口 | 40233 | 是 |
| PANEL_APP_PORT_HTTPS | HTTPS 端口 | 40234 | 是 |

## 数据持久化
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| DATA_PATH | 数据路径 | ./data | 是 |

升级或迁移前，请在 1Panel 中备份上述数据目录。
`MONGO_HOST` 关联的 MongoDB 服务也保存博客和评论数据，且不包含在 `DATA_PATH` 中；请分别备份两处。2.0.0 安装包继续使用当前 MongoDB 连接，不会自动把数据迁移到 SQLite。升级后确认文章、评论和图片正常，再清理旧镜像。

## 配置项
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| TIME_ZONE | 时区 | Asia/Shanghai | 是 |
| EMAIL | 用于自动申请 https 证书的邮箱 | - | 否 |
| VAN_BLOG_CDN_URL | CDN 地址 | - | 否 |
| VAN_BLOG_WALINE_DB | 内嵌评论系统的数据库名 | waline | 否 |
| MONGO_HOST | 数据库服务 | - | 是 |
| MONGO_DB | 数据库名 | vanblog | 是 |
| PANEL_DB_ROOT_USER | 数据库用户名 | - | 是 |
| PANEL_DB_ROOT_PASSWORD | 数据库密码 | - | 是 |

## 使用说明
- 安装完成后，在 1Panel 应用页面查看运行状态、端口和日志。
- 首次启用前，请按安装表单选择 MongoDB 服务并填写数据库名、账号和密码。
- 如需对外开放访问，请同步检查防火墙、安全组和反向代理配置。

## 参考资料
- 官网: <https://vanblog.mereith.com>
- 源码: <https://github.com/Mereithhh/vanblog>
