# wgrest

## Introduction

wgrest provides a web interface and REST API to manage WireGuard VPNs on your own server, without a database. Its web interface is in English.

## Features

- Add, pause and remove devices; download WireGuard configurations or connect with a QR code.
- View device connectivity and traffic, and set expiry dates.
- Manage networks and devices through the REST API, and export encrypted backups.

## Usage

Enter an initial administrator password during installation: 12–128 ASCII characters, starting and ending with a letter or digit; the middle may contain letters, digits and `.%@!~_-`. Open `https://server-address:HTTPS-port`. The default host HTTPS port is `444`, to avoid an existing OpenResty listener on `443`. The first certificate is self-signed; verify the server and certificate fingerprint before proceeding.

Sign in as `admin` with the installation password, then follow the page to set your own password. The initial password is valid for 24 hours after startup; restart the app if initial setup was interrupted. After you set your own password, the installation password is no longer a login password. Initial login needs no shell commands.

For IPv4-only operation, after the first login and setting your own password, select `Off` under `Settings` → `IPv6` in wgrest and save it before setting the public address or domain for clients or adding devices.

Set the public address or domain that clients will use in the wgrest page before adding devices. At first installation, the WireGuard UDP port controls both the container listener and host mapping; its default is `51820`. For remote clients, enable external port access in the panel installation advanced options, and allow the port in the host firewall, cloud security group and router. After initial network settings are persisted, make later changes in wgrest and update the Docker port mapping to match.

The host needs a loaded WireGuard kernel module and `/dev/net/tun`. Host IPv6 support defaults to `true` in the installation form, preserving the upstream IPv6 sysctls. If the host lacks IPv6 support, select `false`; the install check only removes `net.ipv6.conf.all.disable_ipv6` and `net.ipv6.conf.all.forwarding`. This option only affects the container configuration at installation. Manage wgrest's native IPv6 setting separately in its page.

Configuration, keys and certificates reside in a Docker named volume mounted at `/data`. Restarting or replacing the container preserves it; uninstall also retains the volume. Use wgrest's encrypted backup feature for backup and restore. The HTTPS mapping can be changed in the panel. wgrest's built-in Let's Encrypt feature requires public TCP port `443`; the default host port `444` does not meet that requirement.

## Security and Deployment Risks

`NET_ADMIN` lets wgrest manage WireGuard interfaces, routes and firewall rules inside the container network. `/dev/net/tun` is required by the upstream container contract. The app has network administration rights inside its container; restrict administration access to trusted sources. It uses bridge networking and does not require privileged mode, host networking or the Docker socket. Administrators remain responsible for host and cloud firewalls.

[Official repository](https://github.com/suquant/wgrest) · [Installation guide](https://github.com/suquant/wgrest/blob/master/docs/install.md#container)
