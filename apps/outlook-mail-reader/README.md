# Outlook Mail Reader

## 产品介绍

集中管理 Outlook 与其他 IMAP 邮箱，阅读邮件并维护账号授权状态。

## 主要功能

- 多邮箱账号分组与邮件阅读
- 授权令牌刷新策略与任务记录
- 邮件分享、账号导入导出与临时邮箱管理

## 访问说明

使用安装表单中的登录密码进入 Web 界面，再添加自己的邮箱凭据。登录密码只在首次初始化时写入数据库，之后在界面修改。持久加密密钥用于会话和敏感数据加密，必须保持不变并与 data 目录一起备份；data 还保存皮肤和数据库。邮箱拉信、授权刷新与第三方临时邮箱服务需要有效账号、服务凭据和网络连接。此包采用官方单服务 Docker 部署方案，通过 1Panel 更新镜像；界面内 Docker 自更新关闭。上游 README 声明 MIT 许可，部署说明见下方链接。

## 相关链接

- [Website](https://github.com/assast/outlookEmail)
- [Documentation](https://github.com/assast/outlookEmail/blob/a1dddc722e8f7c967846984fa680b69f3e19e09e/docs/deployment.md)
- [Source](https://github.com/assast/outlookEmail)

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

上游镜像仍有 High 级别依赖漏洞。请将管理端口限制在可信网络内，并通过 1Panel 及时更新镜像。
