# bili-sync

## 产品介绍

bili-sync：哔哩哔哩视频同步工具。

## 主要功能

- 收藏夹、合集与 UP 主投稿订阅
- 按视频质量与编码偏好同步下载
- NFO、封面、弹幕与 UP 主头像管理

## 访问说明

请先准备已有的媒体目录，并在安装表单填写宿主机目录的绝对路径。首次启动从应用日志获取认证令牌，在 Web 设置页认证后配置 B 站凭据。将下载位置设为 /media；头像位置为 /app/.config/bili-sync/upper_face。备份 data 目录与媒体文件。

## 相关链接

- [Website](https://github.com/amtoaer/bili-sync)
- [Documentation](https://github.com/amtoaer/bili-sync/blob/c7540b725bdf87d0a728068c1d491c2710f2d9d8/docs/quick-start.md)
- [Source](https://github.com/amtoaer/bili-sync)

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

UP 主头像默认保存在应用配置目录中。需要与 Emby/Jellyfin 共享头像时，可在安装表单的可选头像目录中填写其 metadata/people 宿主机目录，并在应用设置中填写对应的容器路径。

上游镜像仍有 High 级别依赖漏洞。请将管理端口限制在可信网络内，并通过 1Panel 及时更新镜像。
