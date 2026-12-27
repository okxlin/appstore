# SillyTavern

## Introduction

SillyTavern provides ai character chat interface.

## Features

- Connect model providers and chat with characters
- Chat history, character cards and prompt configuration
- Plugins and extensions

## Usage

Sign in using the installation username and password, then configure a model provider in the interface. Back up config, data, plugins and extensions together before upgrading.

## Links

- [Website](https://github.com/SillyTavern/SillyTavern)
- [Documentation](https://github.com/SillyTavern/SillyTavern/blob/591f1ebe607ef8939317be695b4c6235b98ae4fc/docker/docker-compose.yml)
- [Source](https://github.com/SillyTavern/SillyTavern)

This package enables HTTP Basic authentication for remote access and disables the upstream IP whitelist mode. Configure HTTPS through a 1Panel reverse proxy to protect credentials in transit.

The upstream image still contains High severity dependency vulnerabilities. Restrict the management port to trusted networks and keep the image updated through 1Panel.
