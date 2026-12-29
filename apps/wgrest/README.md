# wgrest

## 产品介绍

wgrest 提供网页界面和 REST API，用于管理自己服务器上的 WireGuard VPN，无需数据库。网页界面为英文。

## 主要功能

- 添加、暂停和移除设备，下载 WireGuard 配置或使用二维码连接。
- 查看设备在线状态与流量，设置设备到期时间。
- 通过 REST API 管理网络和设备，导出加密备份。

## 访问说明

安装时填写初始管理员密码：12–128 个 ASCII 字符，首尾为字母或数字，中间可使用字母、数字及 `.%@!~_-`。通过 `https://服务器地址:HTTPS端口` 访问，默认 HTTPS 端口为 `444`，避免与已有 OpenResty 的 `443` 冲突。首次证书为自签名证书，确认服务器和证书指纹后再继续。

使用 `admin` 和安装密码登录，随后按页面要求设置自己的密码。初始密码在启动后 24 小时内有效；如果首次设置中断，可重启应用再试。设置自己的密码后，安装密码不再作为登录密码。整个首登流程无需终端命令。

仅使用 IPv4 时，首次登录并设置自己的密码后，先在 wgrest 的 `Settings` → `IPv6` 中选择 `Off` 并保存，再设置客户端连接的公网地址或域名并添加设备。

在 wgrest 页面设置客户端连接的公网地址或域名，再添加设备。WireGuard UDP 端口首次同时用于容器监听和主机映射，默认 `51820`；远端客户端连接时，需在面板安装高级选项中开启“端口外部访问”，并在服务器防火墙、云安全组及路由器放行。首次网络参数写入持久配置后，后续调整应在 wgrest 页面进行，并同步修改 Docker 端口映射。

主机需要已启用 WireGuard 内核模块和 `/dev/net/tun`。安装表单中的“主机 IPv6 支持”默认 `true`，保留上游 IPv6 sysctl；主机不支持 IPv6 时选择 `false`，安装检查仅移除 `net.ipv6.conf.all.disable_ipv6` 和 `net.ipv6.conf.all.forwarding` 两条 sysctl。此选项只影响安装时的容器配置。wgrest 原生 IPv6 设置通过页面单独管理。

配置、密钥和证书保存在挂载到 `/data` 的 Docker 命名卷中。重启或替换容器会保留数据，卸载也保留该卷；备份和恢复可使用 wgrest 的加密备份功能。修改 HTTPS 映射端口可在面板进行。wgrest 自带的 Let's Encrypt 证书功能要求公网 TCP `443`，默认主机端口 `444` 不满足此条件。

## 安全与部署风险

`NET_ADMIN` 用于管理容器网络中的 WireGuard 接口、路由和防火墙，`/dev/net/tun` 是上游容器要求的网络设备。应用具有容器内的网络管理权限；管理界面应仅向可信来源开放。容器采用 bridge 网络，不要求 privileged、host 网络或 Docker socket。主机和云平台防火墙仍由管理员管理。

[官方仓库](https://github.com/suquant/wgrest) · [安装文档](https://github.com/suquant/wgrest/blob/master/docs/install.md#container)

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
