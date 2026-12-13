# FlexGet

## Introduction
FlexGet is a multipurpose automation tool for media processing.

## Features
- Configure plugins to create, filter, and process task entries.
- Run scheduled tasks in daemon mode.

## Usage
- This app is deployed with Docker Compose through 1Panel. The Web UI listens on container port `5050`; set the host port in the 1Panel form.
- Configuration and downloaded data persist in `./data/config` and `DATA_PATH` (default `./data/data`, mounted at `/data`). Back up both directories before upgrading or migrating.
- For a new installation, the 1Panel form appends random characters to the `flexget` password prefix. Existing saved passwords are not rotated during updates. If an existing installation still uses the legacy default `flexget` or another weak password, set a strong `WEB_PASSWORD` in 1Panel before upgrading; the current image may reject weak passwords and fail to start. Changing the password does not reset data in `DATA_PATH`.

## References
- Website: <https://flexget.com>
- Source: <https://github.com/Flexget/Flexget>
- Plugin documentation: <https://www.flexget.com/en/Plugins>
