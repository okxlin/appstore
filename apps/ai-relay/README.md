## 产品介绍

轻量、开箱即用的个人多中转 AI API 网关，专为 Claude Code、Codex、Antigravity、Cursor 与 Cherry Studio 打造。

## 主要功能

- **三协议原生互通**：同时提供 OpenAI（`/v1/chat/completions`、`/v1/responses`）、Claude（`/v1/messages`）与 Gemini 原生（`/v1beta`）端点。
- **多中转站分级聚合**：聚合官方接口与第三方 NewAPI / OneAPI 站点，支持 Tier 1→2→3 优先级路由、`429` 指数退避冷却、`402/401` 密钥隔离与 Webhook 告警。
- **可视化管理后台**：启动后直接访问 `http://<IP>:<端口>/admin` 即可完成初始化、密钥管理、余额探测与实时日志查看，单容器持久化至数据目录，无需外接数据库。
- **免登录在线演示**：https://airelay.moyuday.com/demo

## 数据目录

`APP_DATA_DIR` 必须是应用安装目录内的相对路径，默认 `./data`。绝对路径、包含 `..` 路径片段的路径，以及会通过符号链接越出应用目录的路径会被拒绝。
