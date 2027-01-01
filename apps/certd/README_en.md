# Certd

## Introduction

Certd is an open-source SSL certificate management tool for automated issuance, deployment, and renewal.

## Features

- Manage certificate issuance, deployment, and renewal workflows.
- Review certificate status and configure automated jobs.
- Choose a pinned version, the rolling `latest` version, or the separate PostgreSQL deployment variant.

## Persistent data and upgrades

The SQLite deployment mounts the `DATA_PATH` form value at `/app/data`. The 1.48.0 to 1.49.0 image update keeps this mount unchanged. Back up the directory selected by `DATA_PATH` before upgrading, then upgrade the existing 1Panel installation in place and keep its current custom path. After the upgrade, confirm that you can sign in and that the existing certificates and jobs are present.

`latest-postgres` is a separate deployment variant that requires an external PostgreSQL service. Keep the existing database variant and connection settings when upgrading; do not switch between the PostgreSQL and SQLite variants as part of a version update.

## Usage

The default username is `admin` and the default password is `123456`. Change the password immediately after the first login.

## References

- Project: <https://github.com/certd/certd>
- Documentation: <https://certd.docmirror.cn>
