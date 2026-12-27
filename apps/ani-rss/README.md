# ANI-RSS

## 产品介绍

ANI-RSS：动漫 RSS 订阅与自动下载。

## 主要功能

- 动漫 RSS 订阅与自动下载
- 与 qBittorrent 或 Transmission 对接
- 刮削、剧集整理与版本替换

## 访问说明

请先准备已有的媒体目录，并在安装表单填写宿主机目录的绝对路径。首次登录后修改管理员凭据，在界面连接已有的 qBittorrent 或 Transmission。媒体目录在本应用与下载器中都须映射为 /Media。备份 config 和媒体文件。应用使用主机网络，端口由安装表单设置。

## 相关链接

- [Website](https://github.com/wushuo894/ani-rss)
- [Documentation](https://docs.wushuo.top/deploy/docker)
- [Source](https://github.com/wushuo894/ani-rss)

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

## 安全与部署风险

主机网络用于连接下载器，应用直接使用宿主机监听端口。请限制管理端口的访问来源，并修改首次登录凭据。

上游镜像仍有 High 级别依赖漏洞。请将管理端口限制在可信网络内，并通过 1Panel 及时更新镜像。

连接当前 qBittorrent 时，在其 WebUI 设置中创建 API Key，并将 qbt_ 开头的密钥填入 ANI-RSS 的下载器配置。
