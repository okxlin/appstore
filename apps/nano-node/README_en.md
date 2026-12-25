# Nano Node

## Introduction

Nano Node runs the official Nano (XNO) full node from the `nanocurrency/nano` Docker image. Nano is a feeless, block-lattice cryptocurrency. A node keeps its own copy of the ledger, takes part in the peer-to-peer network, and serves an RPC API and a WebSocket feed that wallets, payment backends and explorers can use.

## Features

- Official `nanocurrency/nano` image, pinned to release V28.2
- Peering port (7075/TCP) published so other nodes can reach yours
- RPC (7076) and WebSocket (7078) published on `127.0.0.1` only, as in the official Docker guide
- Node data, ledger and configuration persisted in the data directory

## Usage

After installation the node starts syncing the ledger. Check progress in the container log or with a local RPC call:

```bash
curl -s -d '{"action":"block_count"}' http://127.0.0.1:7076
```

The image enables RPC with control actions turned off (`enable_control = false`) and enables the WebSocket server. `config-node.toml` and `config-rpc.toml` are created in the data directory under `Nano/` on first start; edit them there and restart the app. Keep the container-side ports unchanged and change only the host ports in the form, as the official guide advises.

## Data and resources

The data directory is mounted at `/root` in the container and holds `Nano/data.ldb`, the configuration files and logs. The official minimum for a non-voting node is 8 GB RAM, a quad-core CPU, 250 Mbps bandwidth (4 TB or more a month) and an SSD with 400 GB+ of free space; the ledger grows over time. Back up the data directory before upgrades or removal.

## Security

RPC and WebSocket are bound to `127.0.0.1` on the host. Do not publish them on a public address: even without control actions, an open RPC lets anyone use your node's resources. Reach them through an SSH tunnel or an authenticated reverse proxy. Only the peering port should be reachable from the internet.

## References

- Source and license (BSD-3-Clause): <https://github.com/nanocurrency/nano-node>
- Docker guide: <https://docs.nano.org/running-a-node/docker-management/>
- Node overview and hardware: <https://docs.nano.org/running-a-node/overview/>
- RPC reference: <https://docs.nano.org/commands/rpc-protocol/>
