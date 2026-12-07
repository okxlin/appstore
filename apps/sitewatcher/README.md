## 产品介绍

SiteWatcher 是网站监控工具，可定时检查网站可用性、响应时间、证书与域名到期情况，并通过仪表盘查看监控历史和状态页。

## 主要功能

- HTTP 状态、响应时间、页面关键词、内容变化、证书与域名检查。
- 后台定时检查、监控历史、站点分组及公开或私有状态页。
- 在应用设置中配置邮件、Telegram 通知以及需要 API 密钥的外部检查。

## 访问说明

安装后，在 1Panel 的容器列表找到应用的 Web 容器，打开交互终端并执行：

```sh
sitewatcher setup
```

按提示输入用户名，再输入两次密码。密码输入不会显示；请使用至少 8 位且非常见、非纯数字的密码。完成后访问 `/login/` 登录，并通过 **Add domain** 添加网站。Worker 会在后台执行定时检查。已有管理员的安装无需重复初始化；忘记密码时，在同一容器的交互终端执行 `sitewatcher password`。

Web 端口默认 `18080`，可在安装或参数设置中调整。端口仅发布到宿主机 `127.0.0.1`，可使用 SSH 隧道访问：

```sh
ssh -N -L 18080:127.0.0.1:18080 your-server
```

随后在浏览器打开 `http://127.0.0.1:18080`；修改端口后请相应调整隧道。直接通过 HTTP 访问时，**HTTPS Cookie** 和 **信任代理头** 保持 `0`。

通过 HTTPS 反向代理访问时，在 **允许访问的主机** 中填写实际域名或 IP，多个值用逗号分隔，不含协议、端口、路径或 `*`。本机主机地址始终保留，供健康检查及隧道使用。将 **HTTPS Cookie** 设为 `1`；仅在可信代理清除并覆写 `X-Forwarded-Proto` 时，将 **信任代理头** 设为 `1`。TLS 在反向代理终止，Web 容器内部仍使用 HTTP `8080`。代理可通过 `1panel-network` 连接 Web 容器；该网络中的其他容器也能访问内部端口，因此应限制能够连接应用的容器。不要将应用端口直接公开后信任客户端提供的代理头。 私有状态页链接包含访问令牌；请配置反向代理日志跳过 `/status/` 路径或屏蔽其中的令牌，避免泄露访问凭据。

Web 与 Worker 共用 Docker 命名卷中的 `/data`。数据不在应用安装目录内；备份应用目录不能代替数据备份。完整备份前停止这两个容器，并备份整个命名卷，保留数据库、SQLite 附属文件及私有配置文件，尤其是 `sitewatcher.db.web-secret`。恢复时停止所有写入进程，并恢复匹配的数据库与私有文件及其权限。更新、重建或卸载时，如需保留数据，请保留原命名卷；不要使用会删除数据卷的选项。

[上游使用指南](https://github.com/NikKurkov/sitewatcher/blob/07149a616df17ebfad14b6113b486865258a6e8e/docs/usage.en.md) · [备份与恢复说明](https://github.com/NikKurkov/sitewatcher/blob/07149a616df17ebfad14b6113b486865258a6e8e/docs/operations.md)

<details>
<summary>默认图标许可 / Fallback icon license (MIT)</summary>

Copyright (c) 2026 okxlin

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

</details>
