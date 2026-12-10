# Jackett

## Introduction

Jackett is a torrent indexer proxy that provides media management tools with a unified tracker search interface.

## Features

- Connects multiple trackers and forwards index searches through one interface.
- Provides a web interface for configuring and managing indexers.

## Usage

- Open the web interface on the HTTP port configured in the app form; the default is `9117`.
- `CONFIG_PATH` stores Jackett configuration, and `DOWNLOAD_PATH` is used as the blackhole download directory. Back up both directories before upgrading.
- See the [Jackett documentation](https://docs.linuxserver.io/images/docker-jackett/) and [upstream project](https://github.com/Jackett/Jackett).
