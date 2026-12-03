# HitKeep

## Introduction

HitKeep is a privacy-first web and product analytics platform. It combines its dashboard, DuckDB storage, and event queue in a single container without requiring a separate database or cache service.

## Features

- Cookie-free pageview, visitor, event, conversion, and acquisition analytics
- Multi-site dashboards, goals, funnels, UTM reporting, and Web Vitals
- Team permissions, share links, API clients, and a read-only MCP endpoint
- Embedded DuckDB stored in persistent storage, with archives and backups under the configured data directory

Open HitKeep on the configured port after installation and create the first administrator account. The public URL must match the protocol, host, and port used by browsers; use the external HTTPS URL when deploying behind a reverse proxy. Keep the JWT secret unchanged across upgrades and restarts.

## Upgrade notes

Starting with 2.20.2, the DuckDB database is stored in `HITKEEP_DATA_DIR/database`. Older images stored it in a Docker anonymous volume. The upgrade hook migrates a uniquely identified legacy volume while the app is stopped and keeps the original volume for recovery. If multiple candidate volumes are found, the upgrade stops; enter the correct volume name in `HITKEEP_LEGACY_VOLUME` and retry. Before upgrading, back up the full `HITKEEP_DATA_DIR` and the database volume separately. To roll back to 2.20.1, keep the old volume and `HITKEEP_JWT_SECRET`, and add `"${HITKEEP_DATA_DIR}/database:/var/lib/hitkeep/data"` to the old Compose service's `volumes` before starting it; otherwise 1Panel will attach a new empty anonymous volume when it recreates the container.
