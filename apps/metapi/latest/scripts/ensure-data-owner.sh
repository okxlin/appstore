#!/usr/bin/env bash
set -euo pipefail

fail() {
  printf '%s\n' "$1" >&2
  exit 1
}

[[ "$(id -u)" == "0" ]] || fail "APP_DATA_DIR ownership setup must run as root"
APP_DATA_DIR="${APP_DATA_DIR:-./data}"
[[ -n "$APP_DATA_DIR" ]] || fail "APP_DATA_DIR must not be empty"

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
APP_VERSION_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd -P)"
mkdir -p -- "$APP_DATA_DIR"
APP_DATA_DIR="$(cd -- "$APP_DATA_DIR" && pwd -P)"
CURRENT_DIR="$(pwd -P)"

case "$APP_DATA_DIR" in
  /|/bin|/boot|/dev|/etc|/home|/home/*|/lib|/lib64|/media|/mnt|/opt|/proc|/root|/root/*|/run|/sbin|/srv|/sys|/tmp|/usr|/var|/workspace)
    fail "APP_DATA_DIR must name a dedicated application data directory"
    ;;
esac
case "$CURRENT_DIR" in
  "$APP_DATA_DIR"|"$APP_DATA_DIR"/*)
    fail "APP_DATA_DIR must not be the current directory or one of its parents"
    ;;
esac
case "$APP_VERSION_DIR" in
  "$APP_DATA_DIR"|"$APP_DATA_DIR"/*)
    fail "APP_DATA_DIR must not contain application files"
    ;;
esac

find "$APP_DATA_DIR" -xdev -exec chown -h 1000:1000 {} +
