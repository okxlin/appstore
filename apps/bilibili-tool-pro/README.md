# BiliBiliToolPro

## 产品介绍

BiliBiliToolPro：哔哩哔哩自动化任务。

## 主要功能

- 二维码登录与多账号管理
- 每日任务、直播与漫画等活动调度
- Web 配置、执行日志与通知

## 访问说明

打开 Web 界面后按指引添加 B 站账号。每日任务计划使用 Quartz Cron 格式，默认每天 15:00。持久数据保存在 config，日志保存在 Logs。

## 相关链接

- [Website](https://github.com/RayWangQvQ/BiliBiliToolPro)
- [Documentation](https://github.com/RayWangQvQ/BiliBiliToolPro/blob/610243ae8658d5c6bf28b80ec052091a01120bec/platforms/docker/sample/docker-compose.yml)
- [Source](https://github.com/RayWangQvQ/BiliBiliToolPro)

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

上游镜像仍有 High 级别依赖漏洞。请将管理端口限制在可信网络内，并通过 1Panel 及时更新镜像。
