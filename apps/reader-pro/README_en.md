# Reader Pro

## Introduction

Reader Pro provides self-hosted book and media library.

## Features

- Read EPUB, TXT, Kindle books and comics
- Libraries for movies, music and audiobooks
- Separate accounts, shelves, notes and synchronized progress

## Usage

Prepare an existing media or books directory and enter its absolute host path in the installation form. The first registered account becomes the administrator. Books are mounted read-only at /books; accounts, indexes and progress are stored in data. Mount additional media directories before adding them in Administration. This package is Reader Pro; follow upstream guidance when migrating from the earlier Reader.

## Links

- [Website](https://github.com/hectorqin/reader)
- [Documentation](https://github.com/hectorqin/reader/blob/152bb768539599694f18cc21073e9de8aa615146/docker-compose.yml)
- [Source](https://github.com/hectorqin/reader)

The upstream image still contains High severity dependency vulnerabilities. Restrict the management port to trusted networks and keep the image updated through 1Panel.
