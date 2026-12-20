# Audiobookshelf

## 应用简介
一个自托管有声读物和播客服务器。

英文说明：A Self-hosted audiobook and podcast server.

## 部署说明
- 本应用使用 Docker Compose 在 1Panel 中部署。
- 应用分类：媒体。
- 支持架构：amd64。
- 可选版本：`latest`；固定版本以应用商店当前版本目录和安装表单为准。
- 安装后按应用表单中的端口访问 Web UI、SSH 或对应服务。

## 端口
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| PANEL_APP_PORT_HTTP | 端口 | 40096 | 是 |

## 数据持久化
| 变量 | 说明 | 默认值 | 必填 |
| --- | --- | --- | --- |
| DATA_PATH | 数据文件夹路径 | ./data/config | 是 |
| DATA_PATH1 | audiobooks 文件夹路径 | ./data/audiobooks | 是 |
| DATA_PATH2 | podcasts 文件夹路径 | ./data/podcasts | 是 |
| DATA_PATH3 | metadata 文件夹路径 | ./data/metadata | 是 |

升级或迁移前，请在 1Panel 中备份上述数据目录。

## v3.0.0 升级提醒
v3.0.0 移除了旧版认证 token。仍依赖旧 token 的第三方客户端需要先升级到支持新版 JWT 刷新流程的版本；用于脚本和自动化的集成请按 [上游认证说明](https://github.com/advplyr/audiobookshelf/discussions/4460) 迁移。升级前请备份上述数据目录；升级后旧客户端无法登录时，请重新登录或改用兼容新版认证的客户端。

## 使用说明
- 安装完成后，在 1Panel 应用页面查看运行状态、端口和日志。
- 首次访问 Web UI 时，在服务界面创建或使用账号；端口和数据目录由 1Panel 应用表单配置。
- 如需对外开放访问，请同步检查防火墙、安全组和反向代理配置。

## 参考资料
- 官网: <https://www.audiobookshelf.org/>
- 文档: <https://www.audiobookshelf.org/docs>
- 源码: <https://github.com/advplyr/audiobookshelf>
