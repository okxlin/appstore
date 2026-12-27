# Meta Gateway

## 产品介绍

Meta Gateway：统一 AI API 网关。

## 主要功能

- 统一接入多家 AI 服务的 API
- 渠道、路由、下游令牌与访问策略管理
- 控制台、指标、审计与备份

## 访问说明

访问 /console/，以安装时的管理员令牌登录。加密主密钥至少 32 个字符，必须与 data 一起备份并在重启、恢复和升级时保持不变。渠道、路由与下游令牌在控制台配置。

## 相关链接

- [Website](https://github.com/ZiChuanLan/meta-gateway)
- [Documentation](https://github.com/ZiChuanLan/meta-gateway/blob/31f5ddf5657af65a1f7ae599923238e315be6e9f/docs/guide/quickstart-docker.md)
- [Source](https://github.com/ZiChuanLan/meta-gateway)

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

首次访问按控制台提示完成管理员设置。上游在认领管理员账号后会停止把原始 ADMIN_TOKEN 当作普通登录密码；后续使用控制台中设置的凭据。镜像更新由 1Panel 管理。

上游镜像仍有 High 级别依赖漏洞。请将管理端口限制在可信网络内，并通过 1Panel 及时更新镜像。
