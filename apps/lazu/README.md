## 产品介绍

[Lazu](https://lazu.ai)（[lazu-ai/lazu](https://github.com/lazu-ai/lazu)，AGPL-3.0）是一个用 Go 编写的开源 AI 网关与计费账本，专为编程 Agent（Claude Code、Codex、OpenCode）、多模态模型与自动化流水线设计。

## 主要功能

- **一把 Key 原生提供四条协议**：Anthropic Messages（`/v1/messages`）、OpenAI Responses（`/v1/responses`）、OpenAI Chat Completions 与 Gemini，拒绝静默丢参数。
- **按 Key / 项目硬预算上限**：预算耗尽返回带 `x-should-retry: false` 的 `402` / `429`，防止无人值守 Agent 死循环重试。
- **双式账本与逐次调用明细**：完整记录每次请求的输入、缓存读写、输出 Token 与费用明细。
- **文本、图像与异步视频统一入口**：支持 Claude、GPT、Gemini、DeepSeek 及异步视频生成模型，异步任务失败自动退差。
- **线路亲和保 Prompt Cache**：通过会话亲和保持同一任务命中上游缓存。

## 首次使用

1. 部署完成后，通过 `http://<服务器IP>:<端口>` 打开 Lazu 控制台。
2. 使用安装时设置的 `ROOT_USERNAME`（默认 `root`）与 `ROOT_PASSWORD` 登录，添加上游渠道并签发业务 API Key。
3. 如绑定 HTTPS 域名，请同步将环境变量 `FRONTEND_BASE_URL` 更新为 `https://<你的域名>` 后重建容器。

> 说明：官方 `ghcr.io/lazu-ai/lazu/*` 镜像目前提供 `linux/amd64` 架构。
