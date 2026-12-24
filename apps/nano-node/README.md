# Nano Node

## 产品介绍

Nano Node 使用官方 `nanocurrency/nano` Docker 镜像运行 Nano (XNO) 全节点。Nano 是一种无手续费、采用区块格（block-lattice）结构的加密货币。节点保存自己的账本副本，参与点对点网络，并提供 RPC API 和 WebSocket 推送，可供钱包、支付后端和区块浏览器使用。

## 主要功能

- 官方 `nanocurrency/nano` 镜像，固定为 V28.2 版本
- 公开节点通信端口（7075/TCP），以便其他节点连接
- RPC（7076）和 WebSocket（7078）仅发布在 `127.0.0.1`，与官方 Docker 指南一致
- 节点数据、账本和配置持久化保存在数据目录中

## 使用说明

安装后节点会开始同步账本。可在容器日志中查看进度，或在本机调用 RPC：

```bash
curl -s -d '{"action":"block_count"}' http://127.0.0.1:7076
```

镜像默认启用 RPC（关闭控制类操作，`enable_control = false`）并启用 WebSocket 服务。首次启动时会在数据目录的 `Nano/` 下生成 `config-node.toml` 和 `config-rpc.toml`，修改后重启应用即可。按照官方指南，请勿修改容器内端口，只在表单中修改宿主机端口。

## 数据与资源

数据目录挂载到容器的 `/root`，其中包含 `Nano/data.ldb`、配置文件和日志。官方对非投票节点的最低建议为：8 GB 内存、四核 CPU、250 Mbps 带宽（每月 4 TB 以上流量）以及 400 GB 以上可用空间的 SSD；账本会持续增长。升级或卸载前请备份数据目录。

## 安全

RPC 和 WebSocket 绑定在宿主机的 `127.0.0.1`。请勿将其发布到公网地址：即使关闭了控制类操作，开放的 RPC 也会让任何人消耗您节点的资源。请通过 SSH 隧道或带认证的反向代理访问。只有节点通信端口需要对公网开放。

## 参考

- 源码与许可证（BSD-3-Clause）：<https://github.com/nanocurrency/nano-node>
- Docker 指南：<https://docs.nano.org/running-a-node/docker-management/>
- 节点概览与硬件要求：<https://docs.nano.org/running-a-node/overview/>
- RPC 文档：<https://docs.nano.org/commands/rpc-protocol/>
