# 2FAuth

## 应用简介
开源双因素认证管理器。

英文说明：Open-source two-factor authentication manager.

## 部署说明
- 本应用使用 Docker Compose 在 1Panel 中部署。
- 应用分类：安全。
- 支持架构：amd64、arm64。
- 可选版本：`latest`；固定版本以应用商店当前版本目录和安装表单为准。
- 安装后按应用表单中的端口访问 Web UI、SSH 或对应服务。

## 端口
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| PANEL_APP_PORT_HTTP | 端口 | 40273 | 是 |
| MAIL_PORT | 邮件端口 | - | 否 |
| REDIS_PORT | Redis服务端口 | 6379 | 是 |

## 数据持久化
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| SITE_OWNER | 站点拥有者 | admin@localhost.com | 是 |
| DB_DATABASE | 数据库路径 | /srv/database/database.sqlite | 是 |

升级或迁移前，请备份应用目录中的 `.env` 和 `data` 目录，并保持 `APP_KEY` 不变。

## 从 9.1.0 升级到 v10
- 已有账号会保留已验证状态；新注册账号默认需要验证邮箱。默认邮件驱动 `log` 不会投递邮件。需要新用户注册时，请先配置 SMTP；如不启用邮件验证，可在表单中将 `ENFORCE_EMAIL_VERIFICATION` 设为 `false`。
- `MAIL_ENCRYPTION` 仍兼容旧配置，但 `TLS` 现在会强制要求 STARTTLS。升级前确认 SMTP 服务器支持该连接方式；STARTTLS 使用 `MAIL_SCHEME=smtp`、`MAIL_REQUIRE_TLS=true`，隐式 TLS 使用 `MAIL_SCHEME=smtps`。
- 使用 SSO 的实例请核对提供方返回的账号 ID 和邮箱。v10 对 SSO ID 区分大小写，并拒绝提供方明确标记为未验证的邮箱。可在容器终端运行 `php artisan 2fauth:list-sso-users` 和 `php artisan 2fauth:find-duplicate-emails` 检查账号。
- 使用 Passkey 的用户应在升级后生成 WebAuthn recovery codes。若用户通过多个外部域名访问，请在 `WEBAUTHN_ORIGINS` 中填写逗号分隔的精确 origin。
- 反向代理认证的远程用户 ID 现在必须少于 191 字节；升级前确认代理发送的标识符合限制。

## 配置项
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| APP_NAME | 应用名 | 2FAuth | 是 |
| APP_ENV | 应用环境 | local | 是 |
| APP_TIMEZONE | 时区 | Asia/Shanghai | 是 |
| APP_DEBUG | 调试模式 | false | 是 |
| APP_KEY | 应用密钥 (32 位字符) | yuBiR9dlyokasPeguSPl8oPRLpHiqAbr | 是 |
| APP_URL | 应用网址 (外部访问地址) | http://localhost:40273 | 是 |
| IS_DEMO_APP | 演示模式 | false | 是 |
| LOG_CHANNEL | 日志通道 | daily | 是 |
| LOG_LEVEL | 日志级别 | notice | 是 |
| CACHE_DRIVER | 缓存驱动 | file | 是 |

## 使用说明
- 安装完成后，在 1Panel 应用页面查看运行状态、端口和日志。
- 首次启用前，请按安装表单填写域名、账号、密码、Token、数据目录等参数。
- 如需对外开放访问，请同步检查防火墙、安全组和反向代理配置。

## 参考资料
- 官网: <https://docs.2fauth.app>
- 源码: <https://github.com/Bubka/2FAuth>
