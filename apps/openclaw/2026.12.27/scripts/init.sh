#!/bin/bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
COMPOSE_FILE="$ROOT_DIR/docker-compose.yml"
COMPOSE_CMD=(docker compose -f "$COMPOSE_FILE" --project-directory "$ROOT_DIR")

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

# Resolve the service key because 1Panel may rename Compose services on install.
SERVICES="$("${COMPOSE_CMD[@]}" config --services)"
SERVICE_NAME=""
SERVICE_COUNT=0
while IFS= read -r COMPOSE_SERVICE; do
  [ -n "$COMPOSE_SERVICE" ] || continue
  SERVICE_NAME="$COMPOSE_SERVICE"
  SERVICE_COUNT=$((SERVICE_COUNT + 1))
done <<< "$SERVICES"
if [ "$SERVICE_COUNT" -ne 1 ]; then
  echo "Expected exactly one Compose service, found ${SERVICE_COUNT}" >&2
  exit 1
fi

# 读取环境变量并提供默认值（与 docker-compose/.env 保持一致）
CONFIG_DIR_RAW="${OPENCLAW_CONFIG_DIR:-./data/conf}"
WORKSPACE_DIR_RAW="${OPENCLAW_WORKSPACE_DIR:-./data/workspace}"
BIND="${OPENCLAW_GATEWAY_BIND:-lan}"
PORT="${PANEL_APP_PORT_HTTP:-${OPENCLAW_GATEWAY_PORT:-18789}}"

# Keep existing absolute custom paths in place. The init hook only creates and
# changes ownership for package-local paths that pass the generated resolver.
if printf '%s\n' "$CONFIG_DIR_RAW" | grep -Eq '^/'; then
  if test -d "$CONFIG_DIR_RAW"; then
    :
  else
    echo "Configured OPENCLAW_CONFIG_DIR absolute path must already exist" >&2
    exit 1
  fi
else
  CONFIG_DIR="$(resolve_app_path OPENCLAW_CONFIG_DIR "$CONFIG_DIR_RAW")"
  mkdir -p -- "$CONFIG_DIR"
  chown 1000:1000 -- "$CONFIG_DIR"
fi

if printf '%s\n' "$WORKSPACE_DIR_RAW" | grep -Eq '^/'; then
  if test -d "$WORKSPACE_DIR_RAW"; then
    :
  else
    echo "Configured OPENCLAW_WORKSPACE_DIR absolute path must already exist" >&2
    exit 1
  fi
else
  WORKSPACE_DIR="$(resolve_app_path OPENCLAW_WORKSPACE_DIR "$WORKSPACE_DIR_RAW")"
  mkdir -p -- "$WORKSPACE_DIR"
  chown 1000:1000 -- "$WORKSPACE_DIR"
fi

echo "==> 准备数据目录"

echo "==> 执行 onboard 初始化"
"${COMPOSE_CMD[@]}" run --rm "$SERVICE_NAME" \
  node dist/index.js onboard --mode local --no-install-daemon --non-interactive --accept-risk --auth-choice skip --skip-health

echo "==> 初始化 gateway.mode / gateway.bind"
"${COMPOSE_CMD[@]}" run --rm "$SERVICE_NAME" \
  node dist/index.js config set gateway.mode local
"${COMPOSE_CMD[@]}" run --rm "$SERVICE_NAME" \
  node dist/index.js config set gateway.bind "$BIND"

echo "==> 初始化完成"
