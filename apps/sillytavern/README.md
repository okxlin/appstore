# SillyTavern

## 产品介绍

SillyTavern：AI 角色聊天界面。

## 主要功能

- 多模型服务连接与角色聊天
- 聊天历史、角色卡与提示词配置
- 插件与扩展管理

## 访问说明

使用安装表单中的用户名和密码访问。随后在界面配置模型服务。config、data、plugins、extensions 分别保存配置、聊天数据、插件和扩展；升级前一起备份。

## 相关链接

- [Website](https://github.com/SillyTavern/SillyTavern)
- [Documentation](https://github.com/SillyTavern/SillyTavern/blob/591f1ebe607ef8939317be695b4c6235b98ae4fc/docker/docker-compose.yml)
- [Source](https://github.com/SillyTavern/SillyTavern)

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

本包使用 HTTP Basic 认证供远程访问，并关闭上游 IP 白名单模式。通过 1Panel 反向代理配置 HTTPS，避免在明文连接中传输登录凭据。

上游镜像仍有 High 级别依赖漏洞。请将管理端口限制在可信网络内，并通过 1Panel 及时更新镜像。
