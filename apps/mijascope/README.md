## 产品介绍

**MijaScope** 是一款开源（MIT）的数据看板工具，可作为 Metabase 的轻量替代。它读取 MySQL、MariaDB、PostgreSQL 或 SQLite 中的数据，生成图表和看板，不会修改这些数据。只有一个容器，自身数据保存在 SQLite 文件中，无需另装数据库。

镜像下载约 18 MB，空闲时占用内存约 16 MB。测量方法以及 Metabase 更强的地方，见[对比说明](https://mijascope.pages.dev/metabase/)。

## 主要功能

- 用 SQL 提问，或在 MySQL 和 MariaDB 上用可视化编辑器选表、筛选和分组。
- 把结果做成图表，放进看板，并用筛选器联动。
- 界面支持十种语言，包括简体中文。
- 按角色控制谁可以查看、提问或编写 SQL；对 MySQL 和 MariaDB，还可以控制能看到哪些表和列。

## 访问说明

1. **浏览器访问地址**请填写实际使用的地址，包含 `http://` 或 `https://` 以及端口，例如 `http://203.0.113.10:8080` 或 `https://bi.example.com`。只有通过该地址才能登录。配置反向代理、更换域名或端口后，请在应用参数中同步修改。
2. 首次打开时会创建管理员账号。**在此之前，任何能打开页面的人都可以抢先创建**，请安装后立即完成，或先限制访问。对外提供服务时建议使用 HTTPS。
3. 界面中的名称是 Mijhar，即项目的原名。

## 连接数据库

请使用只有读取权限的数据库用户。

- **MySQL、MariaDB**：在应用内点击“添加数据库”并填写连接信息。连接 1Panel 中安装的数据库时，主机填写其容器名，端口填写 `3306`。
- **PostgreSQL**：先在应用参数中填写“PostgreSQL 连接 URL”，例如 `postgres://reader:password@容器名:5432/sales`，再在应用内选择 PostgreSQL，环境变量名称填写 `POSTGRES_DB_URL`，模式名称通常为 `public`。密码中的特殊字符需要先做 URL 编码。
- **SQLite**：需要把文件挂载到容器，步骤见[安装文档](https://github.com/XJOC/mijhar/blob/main/docs/deploy/install.md#11-sqlite-databases)。

## 数据与备份

所有数据都在应用目录的 `data` 文件夹中：`mijhar.db` 保存看板、问题和账号，`secret.key` 用于解密已保存的数据库密码。请一起备份，丢失 `secret.key` 后需要重新填写这些密码。
