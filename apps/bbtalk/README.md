## 产品介绍

**BBTalk** 是一款开源（MIT）、私密、可自托管的个人微博与碎碎念记录应用，提供官方 **Web / Windows / iOS / Android** 全端体验与单容器开箱即用部署。

## 主要功能

- **防偷窥锁屏 + 锁定态直接速记**：无操作超时（默认 5 分钟，可配置 1–60 分钟）自动模糊历史内容，刷新仍保持锁定；模糊状态下顶部输入框依然可以直接打字发布，无需解锁曝光历史记录。
- **官方全端覆盖**：
  - Web 端：React 18 + TypeScript + Vite，支持 IndexedDB 本地草稿保存与日历热力图；
  - Windows 桌面端（已上架 Microsoft Store）：系统托盘与全局快捷键轻量速记；
  - iOS 原生端（已上架 App Store）：Face ID 解锁、锁屏/桌面小组件、系统分享扩展、录音与离线缓存；
  - Android 原生端：支持录音、生物识别解锁与离线缓存队列。
- **数据自主与单容器部署**：支持 SQLite（默认）/ PostgreSQL / MySQL；内置本地存储 ↔ S3 兼容存储在线迁移；支持 JSON 与含附件完整 ZIP 导出、校验和恢复。
- **安全默认配置**：默认关闭自助注册，内置登录/注册限流；首次启动自动生成随机管理员密码并写入容器内 `/app/data/credentials/initial-admin.json`。

## 初始管理员凭据查看

部署完成后如未自定义 `ADMIN_PASSWORD`，可通过容器命令查看初始管理员密码：

```bash
docker exec <容器名> cat /app/data/credentials/initial-admin.json
```
