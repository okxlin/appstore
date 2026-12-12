## 产品介绍

**TSBot（NeteaseTSBot）** 是一款基于 Rust、FastAPI 与 Vue 3 构建的开源自托管 **TeamSpeak 3 / 6 与 Discord 多平台音乐机器人**，通过聊天指令或现代 Web 控制台在语音频道中实时点播与共享音乐。

## 主要功能

- **多平台语音驱动**：内置原生 Rust `voice-service` 直连 TeamSpeak 3 / 6 频道播放立体声 Opus 音频，亦可在安装时一键切换为支持强制 DAVE 端到端语音加密的 Discord 语音驱动（`discord-voice`）。
- **六大通用与国内音源**：内建 `yt-dlp`（YouTube / SoundCloud 等千余站点与歌单）、HTTP/HTTPS 直链与网络电台（默认启用 SSRF 防护）、本地音频库（支持同名 `.lrc` 歌词）、QQ 音乐与 Bilibili 音频（多 P / 合集 / 收藏夹 / AI 字幕），并可选外接 `NeteaseCloudMusicApi`。
- **全景播放页与主题系统**：提供 5 套独立可切换全屏布局（逐字流体 AMLL / 黑胶唱机 / Hi-Fi 磁带机 / 经典两栏 / 居中画板）、4 种 WebGL/Canvas 动态氛围背景、OKLab 封面取色、16 套 WCAG 对比度校验主题与实时立体声输出音效。
- **完整中英双语界面**：Web 控制台支持一键切换中英文（`?lang=en|zh`），所有服务器与音源参数均可在后台可视化配置与热生效。
- **首次登录说明**：安装启动后，在应用目录 `./data/logs/initial-admin-password.txt` 查看一次性初始 `admin` 密码，登录后修改密码即可在系统配置中接入语音频道。

## v1.4.0 升级提醒

从 v1.3.1 升级前，请先备份应用数据目录，尤其是 `data/app/tsbot.db`、`data/logs` 和身份文件。升级时保留原来的 `TSBOT_COOKIE_KEY`，否则数据库内已保存的平台 Cookie 将无法解密。v1.4.0 会自动添加队列清单所需的数据库表和默认配置；应用数据仍挂载在同一安装目录。后端、Web 和所选语音驱动镜像会一并升级到 v1.4.0，以保持服务版本一致。
