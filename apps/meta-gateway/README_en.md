# Meta Gateway

## Introduction

Meta Gateway provides unified ai api gateway.

## Features

- Unified API access to multiple AI providers
- Manage channels, routes, downstream tokens and access policies
- Console, metrics, auditing and backups

## Usage

Open /console/ and sign in with the installation administrator token. The encryption master key must contain at least 32 characters; back it up with data and retain it across restarts, restores and upgrades. Configure channels, routes and downstream tokens in the console.

## Links

- [Website](https://github.com/ZiChuanLan/meta-gateway)
- [Documentation](https://github.com/ZiChuanLan/meta-gateway/blob/31f5ddf5657af65a1f7ae599923238e315be6e9f/docs/guide/quickstart-docker.md)
- [Source](https://github.com/ZiChuanLan/meta-gateway)

Follow the console prompts to claim the administrator account on first access. After an owner credential is claimed, upstream stops accepting the original ADMIN_TOKEN as a normal login password; use the credentials configured in the console. Manage image updates in 1Panel.

The upstream image still contains High severity dependency vulnerabilities. Restrict the management port to trusted networks and keep the image updated through 1Panel.
