## Introduction

Dory is an open-source SQL client and data analysis workspace. Connect to PostgreSQL, MySQL, ClickHouse, SQLite and other databases from your browser.

## Features

- Explore tables and their relationships.
- Write SQL, run queries and turn results into charts.
- Optionally configure an AI model to help write queries and generate reports.

## Usage

1. Install PostgreSQL in 1Panel and select that service when installing Dory. Use a dedicated database and a separate user for workspace data. Check the privileges of the user created by 1Panel, which may grant superuser access. Dory only needs to manage its own database and objects.
2. The default HTTP port is 3000. Enter the public origin used by your browser, including the scheme and any nonstandard port, e.g. `https://dory.example.com`. Omit the path. Update this value if the domain or port changes.
3. Registration does not require email verification by default. Restrict access and configure HTTPS before signing up. Use least-privilege accounts for external databases.

Back up the PostgreSQL database together with the `dory-localdata` volume mounted at `/app/localdata`. This volume contains `dory.keys`, generated on first start. Losing it prevents Dory from decrypting saved connection credentials. Back up external databases separately.
