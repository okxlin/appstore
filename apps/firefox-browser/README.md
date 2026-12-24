# Firefox Browser

## 应用简介
一个免费的开源网络浏览器。

英文说明：A free and open-source web browser.

## 部署说明
- 本应用使用 Docker Compose 在 1Panel 中部署。
- 应用分类：工具。
- 支持架构：amd64、arm64。
- 可选版本：`latest`；固定版本以应用商店当前版本目录和安装表单为准。
- 安装后按应用表单中的端口访问 Web UI、SSH 或对应服务。

## 端口
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| PANEL_APP_PORT_HTTP | HTTP端口 | 40089 | 是 |
| PANEL_APP_PORT_HTTPS | HTTPS端口 | 40090 | 是 |

## 数据持久化
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| DATA_PATH | 数据文件夹路径 | ./data | 是 |

升级或迁移前，请在 1Panel 中备份上述数据目录。

## 配置项
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| HTTP_USER | 访问用户 | user | 是 |
| HTTP_PWD | 访问密码 | 首次安装时随机生成 | 是 |
| MEM_USE | 共享内存占用(1gb) | 512m | 是 |
| FIREFOX_CLI | 启动 URL 或 CLI 参数 | https://www.linuxserver.io/ | 否 |
| TITLE | 浏览器页面标题 | Firefox | 否 |
| SELKIES_UI_TITLE | 侧边栏标题 | Selkies | 否 |
| DASHBOARD | 仪表盘界面，可选 selkies-dashboard、selkies-dashboard-zinc、selkies-dashboard-wish | selkies-dashboard | 否 |
| LC_ALL | 桌面语言区域，例如 zh_CN.UTF-8 | zh_CN.UTF-8 | 否 |

## 使用说明
- 安装完成后，在 1Panel 应用页面查看运行状态、端口和日志。
- 首次启用前，请按安装表单填写域名、账号、密码、Token、数据目录等参数。
- 如需对外开放访问，请同步检查防火墙、安全组和反向代理配置。

## 参考资料
- 官网: <https://www.mozilla.org/>
