# Wallos

## 产品介绍

Wallos 是开源的个人订阅管理应用，可记录定期付款并查看支出信息。

## 主要功能

- 管理订阅、付款周期、分类和付款方式。
- 支持多币种和汇率换算。
- 通过 Web 界面管理账单和提醒设置。
- 6.3.2 修复上传图片文件名冲突，避免不同账户上传的图片互相覆盖。

## 部署说明

- 固定版本为 `6.3.2`，另提供 `latest`。
- Web 服务容器端口为 `80`，宿主机端口由 `PANEL_APP_PORT_HTTP` 设置。
- `TIME_ZONE` 设置容器时区。

## 端口

| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| PANEL_APP_PORT_HTTP | Web 管理界面端口 | 40212 | 是 |

## 数据持久化

| 宿主机路径 | 容器路径 | 数据 |
| --- | --- | --- |
| `./data/db` | `/var/www/html/db` | Wallos 数据库和设置 |
| `./data/logos` | `/var/www/html/images/uploads/logos` | 上传的图片 |

## 老用户升级

- 从 `6.3.0` 升级时，保留现有 `PANEL_APP_PORT_HTTP` 和 `TIME_ZONE`。升级前后继续使用相同的数据库和图片挂载点。
- 本次更新只更换 Wallos 镜像并将固定版本目录改为 `6.3.2`，没有改变 Compose 挂载或表单变量。升级前请在 1Panel 备份数据库和图片目录。

## 使用说明

安装后在 1Panel 应用页面查看运行状态、端口和日志。首次访问时创建 Wallos 账户，并在 Web 界面配置订阅和提醒。

## 参考资料

- [Wallos 官方项目](https://github.com/ellite/Wallos)
- [Wallos 6.3.2 发布说明](https://github.com/ellite/Wallos/releases/tag/v6.3.2)
