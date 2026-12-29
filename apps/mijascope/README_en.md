## Introduction

**MijaScope** is an open-source (MIT) dashboard tool, a light alternative to Metabase. It reads data in MySQL, MariaDB, PostgreSQL or SQLite, turns it into charts and dashboards, and never changes it. It is one container that keeps its own data in a SQLite file, so it needs no other database.

The image is an 18 MB download and uses about 16 MB of memory at rest. [How this was measured, and where Metabase does more](https://mijascope.pages.dev/metabase/).

## Features

- Ask with SQL, or pick tables, filters and groups in the visual builder on MySQL and MariaDB.
- Turn answers into charts, put them on dashboards and link them with filters.
- The interface comes in ten languages, Simplified Chinese included.
- Roles decide who can view, ask or write SQL and, on MySQL and MariaDB, which tables and columns they see.

## Access

1. **Address people open** is the address in the browser, with `http://` or `https://` and the port, such as `http://203.0.113.10:8080` or `https://bi.example.com`. Sign-in works at this address only. Change it in the app's parameters when you add a reverse proxy or change the domain or port.
2. The first visit creates the admin account. **Until then, anyone who can open the page can create it**, so do it right after installing, or limit access first. Use HTTPS when others will use it.
3. The screens say Mijhar, the project's original name.

## Connect a database

Use a database user that can only read.

- **MySQL, MariaDB**: select "Add database" in the app and enter the connection. For a database installed in 1Panel, the host is its container name and the port is `3306`.
- **PostgreSQL**: first fill in "PostgreSQL connection URL" in the app's parameters, such as `postgres://reader:password@container-name:5432/sales`. Then choose PostgreSQL in the app, enter `POSTGRES_DB_URL` as the environment variable name, and the schema name, usually `public`. Special characters in the password have to be URL-encoded.
- **SQLite**: the file has to be mounted into the container. See the [install guide](https://github.com/XJOC/mijhar/blob/main/docs/deploy/install.md#11-sqlite-databases).

## Data and backup

Everything is in the `data` folder of the app's directory. `mijhar.db` holds the dashboards, questions and accounts, and `secret.key` opens the saved database passwords. Back them up together. Without `secret.key`, those passwords have to be entered again.
