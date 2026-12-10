#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
ENV_FILE="${ENV_FILE:-$ROOT_DIR/.env}"

DATA_DIR="${APP_DATA_DIR:-}"
if [[ -z "$DATA_DIR" && -f "$ENV_FILE" ]]; then
  DATA_DIR="$(sed -n 's/^APP_DATA_DIR=//p' "$ENV_FILE" | tail -n 1)"
  case "$DATA_DIR" in
    \"*\") DATA_DIR="${DATA_DIR#\"}"; DATA_DIR="${DATA_DIR%\"}" ;;
    \'*\') DATA_DIR="${DATA_DIR#\'}"; DATA_DIR="${DATA_DIR%\'}" ;;
  esac
fi
DATA_DIR="${DATA_DIR:-./data}"

case "$DATA_DIR" in
  /*) TARGET_DIR="$DATA_DIR" ;;
  *) TARGET_DIR="$ROOT_DIR/${DATA_DIR#./}" ;;
esac

mkdir -p "$TARGET_DIR"
chown -R 1001:1001 "$TARGET_DIR"
