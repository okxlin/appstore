## Introduction

SiteWatcher monitors website availability, response times, certificate and domain expiry. Its dashboard shows monitoring history and status pages.

## Features

- HTTP status, response time, page keywords, content changes, certificate and domain checks.
- Scheduled checks, monitoring history, site groups, and public or private status pages.
- Email and Telegram notifications, plus external checks that require API keys, configured in the application settings.

## Usage

After installation, find the application's Web container in the 1Panel container list, open an interactive terminal and run:

```sh
sitewatcher setup
```

Enter a username and enter the password twice. Password input is hidden. Use at least eight characters and avoid common or entirely numeric passwords. Then open `/login/`, sign in and choose **Add domain**. The Worker runs scheduled checks in the background. An existing administrator does not need setup again. For password recovery, run `sitewatcher password` in the same container's interactive terminal.

The Web port defaults to `18080` and can be changed during installation or in the application parameters. It is published only on the host's `127.0.0.1`. For remote access, use an SSH tunnel:

```sh
ssh -N -L 18080:127.0.0.1:18080 your-server
```

Open `http://127.0.0.1:18080` in your browser. Adjust the tunnel if you change the port. For direct HTTP access, leave **HTTPS cookies** and **Trust proxy headers** at `0`.

For an HTTPS reverse proxy, enter the actual domains or IPs in **Allowed hosts**, separated by commas, without a scheme, port, path or `*`. Loopback hosts remain allowed for health checks and tunnels. Set **HTTPS cookies** to `1`. Set **Trust proxy headers** to `1` only when the trusted proxy strips and rewrites `X-Forwarded-Proto`. TLS terminates at the reverse proxy; the Web container still serves HTTP on port `8080`. The proxy can reach the Web container through `1panel-network`. Other containers on that network can also reach its internal port, so restrict which containers can connect to the application. Keep the application port private when trusting proxy headers. Private status-page links contain access tokens; configure reverse-proxy logs to omit `/status/` paths or mask their tokens so access credentials are not recorded.

Web and Worker share `/data` in a Docker named volume. Data is outside the application installation directory; backing up that directory does not back up the volume. For a complete backup, stop both containers and back up the entire named volume, keeping the database, SQLite sidecars and private configuration files, especially `sitewatcher.db.web-secret`. Restore matching database and private files with their permissions while all writers are stopped. Preserve the original named volume during updates, rebuilds or uninstall if you need to retain the data. Avoid options that delete data volumes.

[Upstream user guide](https://github.com/NikKurkov/sitewatcher/blob/07149a616df17ebfad14b6113b486865258a6e8e/docs/usage.en.md) · [Backup and recovery](https://github.com/NikKurkov/sitewatcher/blob/07149a616df17ebfad14b6113b486865258a6e8e/docs/operations.md)
