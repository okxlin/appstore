# Music Tag Web

## Introduction

Music Tag Web is a web application for editing song metadata such as title, album, artist, lyrics, and cover art.

## Features

- Edit song titles, albums, artists, lyrics, and cover art.
- Access the management interface in a browser.

## Persistent data and upgrades

The `DATA_PATH` form value is mounted at `/app/media`. The application also stores configuration in the `config` directory beside the Compose file, mounted at `/app/data`. Before upgrading, back up both the directory selected by `DATA_PATH` and the `config` directory in the current 1Panel installation. Upgrade the existing installation in place and keep its install directory and form paths; do not uninstall and reinstall to upgrade. Afterward, confirm that both the song files and application settings are available.

## Usage

The default username and password are both `admin`. Change the password immediately after the first login. The default HTTP port is `40129` and can be changed in the install form.

## References

- Project: <https://github.com/xhongc/music-tag-web>
