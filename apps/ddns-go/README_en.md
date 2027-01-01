# ddns-go

## Introduction

ddns-go detects your public IPv4 or IPv6 address and updates a configured DNS service. Its web interface lets you configure the DNS provider and update settings.

## Features

- Detect and update public IPv4 or IPv6 addresses.
- Configure DNS providers, domains, and update options through the web interface.
- Choose between host networking and the 1Panel bridge network.

## Deployment

- Fixed version `7.0.7` and `latest` use host networking. `latest-bridge` uses the external `1panel-network`.
- In host-network versions, `PANEL_APP_PORT_HTTP` sets the process listen port directly on the host; Docker does not publish a separate port mapping. Ensure that the host port is available and allowed by the host firewall.
- `latest-bridge` maps the configured host port to port `9876` inside the container.
- Category: Tools. Supported architecture: amd64.

## Port

| Variable | Description | Default | Host network | Bridge |
| --- | --- | --- | --- | --- |
| PANEL_APP_PORT_HTTP | Web interface port | 9876 | Process listen port | Host published port |

## Persistent data

| Variable | Description | Default | Required |
| --- | --- | --- | --- |
| DATA_PATH | ddns-go configuration and state directory | `./data` | Yes |

## Upgrade notes for existing users

- Upgrades continue using the existing `DATA_PATH`; the app package does not migrate or replace ddns-go configuration and state in that directory. Back up the directory in 1Panel before upgrading.
- Host-network versions `7.0.7` and `latest` now pass the existing `PANEL_APP_PORT_HTTP` value to ddns-go as its listen port. Previously, host-network versions always listened on `9876`; if the existing `.env` contains another port, upgrading switches the listen port to that value. Before upgrading, check port availability, firewall rules, and reverse-proxy settings. The default `9876` is unchanged.
- `latest-bridge` continues mapping the configured host port to container port `9876`, with the existing data path unchanged.

## Usage

After installation, check the application status, port, and logs in 1Panel. Configure the DNS provider and domain in the web interface. Host-network mode listens directly on the host, so configure the host firewall or reverse proxy as needed.

## Reference

- [ddns-go on GitHub](https://github.com/jeessy2/ddns-go)
