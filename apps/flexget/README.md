# FlexGet

## 产品介绍
FlexGet 是一款面向媒体内容处理的多用途自动化工具。

## 主要功能
- 通过插件按配置创建、筛选和处理任务条目。
- 支持守护进程按计划执行任务。

## 访问说明
- 本应用通过 Docker Compose 在 1Panel 中部署。Web UI 容器端口为 `5050`，请在 1Panel 表单中设置主机端口，并通过 `http://<服务器地址>:<PANEL_APP_PORT_HTTP>/` 访问。

| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| PANEL_APP_PORT_HTTP | Web UI 端口 | 40112 | 是 |

配置和下载数据分别持久化到 `./data/config` 与 `DATA_PATH`（默认 `./data/data`，容器内路径为 `/data`）。升级或迁移前，请在 1Panel 中备份这些目录。

| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| TIME_ZONE | 时区 | Asia/Shanghai | 是 |
| WEB_PASSWORD | 网页访问密码 | flexget_六位随机字符 | 是 |

新安装时，1Panel 表单会在 `flexget` 后追加随机字符。旧安装保存的密码不会随更新自动更换；如果仍使用旧默认值 `flexget` 或其他弱密码，请在升级前于 1Panel 应用参数中设置强密码。当前镜像可能拒绝弱密码并导致服务无法启动。修改密码不会重置 `DATA_PATH` 中的数据。

## 参考资料
- 官网: <https://flexget.com>
- 源码: <https://github.com/Flexget/Flexget>
- 插件说明: <https://www.flexget.com/en/Plugins>
