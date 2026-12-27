# BiliBiliToolPro

## Introduction

BiliBiliToolPro provides bilibili task automation.

## Features

- QR-code login and multiple accounts
- Schedule daily, live-room and manga activities
- Web configuration, execution logs and notifications

## Usage

Follow the Web interface instructions to add a Bilibili account. The daily schedule uses Quartz Cron and defaults to 15:00 each day. Persistent configuration is stored in config and logs in Logs.

## Links

- [Website](https://github.com/RayWangQvQ/BiliBiliToolPro)
- [Documentation](https://github.com/RayWangQvQ/BiliBiliToolPro/blob/610243ae8658d5c6bf28b80ec052091a01120bec/platforms/docker/sample/docker-compose.yml)
- [Source](https://github.com/RayWangQvQ/BiliBiliToolPro)

The upstream image still contains High severity dependency vulnerabilities. Restrict the management port to trusted networks and keep the image updated through 1Panel.
