#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
ENV_FILE="${ENV_FILE:-$ROOT_DIR/.env}"

read_env_value() {
  local key="$1"
  local value
  [[ -f "$ENV_FILE" ]] || return 0
  value="$(sed -n "s/^${key}=//p" "$ENV_FILE" | tail -n 1)"
  value="${value%$'\r'}"
  case "$value" in
    \"*\") value="${value#\"}"; value="${value%\"}" ;;
    \'*\') value="${value#\'}"; value="${value%\'}" ;;
  esac
  printf '%s\n' "$value"
}

resolve_app_path() {
  local key="$1"
  local raw="$2"
  local clean candidate resolved current part
  local -a parts=()
  case "$raw" in
    ""|/*|.|..|../*|*/../*|*/..) echo "unsafe ${key} path" >&2; return 1 ;;
  esac
  if [[ "$raw" =~ [[:cntrl:]] ]]; then
    echo "unsafe ${key} path" >&2
    return 1
  fi
  clean="${raw#./}"
  [[ -n "$clean" ]] || { echo "unsafe ${key} path" >&2; return 1; }
  command -v realpath >/dev/null 2>&1 || { echo "realpath is required" >&2; return 1; }
  candidate="$ROOT_DIR/$clean"
  resolved="$(realpath -m -- "$candidate")" || { echo "unsafe ${key} path" >&2; return 1; }
  case "$resolved" in
    "$ROOT_DIR"/*) ;;
    *) echo "unsafe ${key} path" >&2; return 1 ;;
  esac
  current="$ROOT_DIR"
  IFS='/' read -r -a parts <<< "$clean"
  for part in "${parts[@]}"; do
    [[ -z "$part" || "$part" == "." ]] && continue
    current="$current/$part"
    if [[ -L "$current" ]]; then
      echo "unsafe ${key} path" >&2
      return 1
    fi
  done
  printf '%s\n' "$resolved"
}

DATA_DIR="${APP_DATA_DIR:-}"
if test -z "$DATA_DIR"; then
  DATA_DIR="$(read_env_value APP_DATA_DIR)"
fi
DATA_DIR="${DATA_DIR:-./data}"
APP_ROOT_DIR="$ROOT_DIR"
ABSOLUTE_DATA_DIR=0
if test "$DATA_DIR" != "${DATA_DIR#/}"; then
  ABSOLUTE_DATA_DIR=1
  DATA_DIR="${DATA_DIR#/}"
  ROOT_DIR=""
fi
RESOLVED_DATA_DIR="$(resolve_app_path APP_DATA_DIR "$DATA_DIR")"
ROOT_DIR="$APP_ROOT_DIR"

if [[ "$ABSOLUTE_DATA_DIR" == 1 ]]; then
  [[ -d "$RESOLVED_DATA_DIR" ]] || {
    printf 'Absolute APP_DATA_DIR must be an existing directory\n' >&2
    exit 1
  }
  [[ "$(stat -c '%u:%g' -- "$RESOLVED_DATA_DIR")" == '1000:1000' ]] || {
    printf 'Absolute APP_DATA_DIR must be owned by UID/GID 1000:1000\n' >&2
    exit 1
  }
else
  CLEAN_DATA_DIR="${DATA_DIR#./}"
  if test "$CLEAN_DATA_DIR" != "${CLEAN_DATA_DIR%/*}"; then
    [[ -d "$RESOLVED_DATA_DIR" ]] || {
      printf 'Nested relative APP_DATA_DIR must already exist and be owned by UID/GID 1000:1000\n' >&2
      exit 1
    }
    [[ "$(stat -c '%u:%g' -- "$RESOLVED_DATA_DIR")" == '1000:1000' ]] || {
      printf 'Nested relative APP_DATA_DIR must be owned by UID/GID 1000:1000\n' >&2
      exit 1
    }
  else
    [[ "$(resolve_app_path APP_DATA_DIR "$DATA_DIR")" == "$RESOLVED_DATA_DIR" ]] || {
      printf 'APP_DATA_DIR changed during initialization\n' >&2
      exit 1
    }
    install -d -m 0750 -- "$RESOLVED_DATA_DIR"
    if [[ "$(id -u)" -eq 0 ]]; then
      chown 1000:1000 -- "$RESOLVED_DATA_DIR"
    fi
    [[ "$(stat -c '%u:%g' -- "$RESOLVED_DATA_DIR")" == '1000:1000' ]] || {
      printf 'APP_DATA_DIR must be owned by UID/GID 1000:1000\n' >&2
      exit 1
    }
  fi
fi
