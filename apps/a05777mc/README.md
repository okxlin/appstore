## 产品介绍

**a05777MC** 是一款使用 **Rust** 语言编写、采用 **AGPL-3.0** 协议开源的轻量级多版本 Minecraft 起床战争独立服务端，无需安装 Java，适合在低配云服务器（256MB–2GB 内存）上开箱即用。

## 主要功能

- **免 Java 与极低内存占用**：纯原生编译核心，无需 JVM 虚拟机，低配 1核1G / 2核2G 服务器即可流畅运行。
- **原生全版本跨版本同服**：内置边缘协议翻译层，支持 Minecraft Java 版 `1.8.9–26.4.1+` 客户端直连同局游玩（无需 ViaVersion），高版本自动适配 1.8.9 战斗手感。
- **开箱即用**：内置主城大厅、18 张原创起床战争地图（36 个模式配置）、完整商店/升级/陷阱系统、离线登录验证、皮肤修复以及预测反作弊 v2。
- **中英文双语与持久化**：可通过环境变量 `A05777MC_LANG` 切换简体中文（`zh`）或英文（`en`）。1Panel 会把应用目录下的 `data/` 挂载到容器的 `/data`，用于持久化配置与数据。

## 使用说明与局限

- 安装完成后，请在云服务器安全组/防火墙中放行对应 TCP 端口（默认 `25565`），客户端使用任意 Java `1.8.9–26.4.1+` 版本直连 `<服务器 IP>:<端口>` 即可进入大厅游玩。
- 首次启动会在数据目录生成全中文注释的 `server.toml`（默认离线模式 `online_mode = false` 方便局域网/好友开黑，公网部署如需正版验证可改为 `true` 并重启容器）。
- **注意**：本服务端为 Rust 原生自研小游戏核心，**不是**传统 Java / Paper / Spigot 服务端，**不支持加载传统的 `.jar` 插件或 Mod**，也不适用于原版生存服。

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
