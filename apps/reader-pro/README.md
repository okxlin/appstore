# Reader Pro

## 产品介绍

Reader Pro：自托管图书与媒体库。

## 主要功能

- EPUB、TXT、Kindle 与漫画阅读
- 电影、音乐和有声书媒体库
- 独立账号、书架、笔记与阅读进度同步

## 访问说明

请先准备已有的媒体或图书目录，并在安装表单填写宿主机目录的绝对路径。第一个注册账号成为管理员。图书目录以只读方式挂载到 /books，账户、索引和阅读进度保存在 data。媒体目录需要先挂载，再在管理界面添加库。此包为 Reader Pro，旧 Reader 数据迁移需按上游说明处理。

## 相关链接

- [Website](https://github.com/hectorqin/reader)
- [Documentation](https://github.com/hectorqin/reader/blob/152bb768539599694f18cc21073e9de8aa615146/docker-compose.yml)
- [Source](https://github.com/hectorqin/reader)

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
