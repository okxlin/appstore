#!/bin/bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
COMPOSE_FILE="$ROOT_DIR/docker-compose.yml"
COMPOSE_CMD=(docker compose -f "$COMPOSE_FILE" --project-directory "$ROOT_DIR")

read_env_value() {
  local key="$1" fallback="$2" line="" value=""
  if [ -f "$ROOT_DIR/.env" ]; then
    while IFS= read -r line || [ -n "$line" ]; do
      case "$line" in
        "$key"=*) value="${line#*=}"; break ;;
      esac
    done < "$ROOT_DIR/.env"
  fi
  value="${value%$'\r'}"
  case "$value" in
    \"*\") value="${value:1:-1}" ;;
    \'*\') value="${value:1:-1}" ;;
  esac
  printf '%s' "${value:-$fallback}"
}

resolve_path() {
  case "$1" in
    /*) printf '%s' "$1" ;;
    *) printf '%s/%s' "$ROOT_DIR" "${1#./}" ;;
  esac
}

CONFIG_DIR="$(resolve_path "$(read_env_value OPENCLAW_CONFIG_DIR ./data/conf)")"
WORKSPACE_DIR="$(resolve_path "$(read_env_value OPENCLAW_WORKSPACE_DIR ./data/workspace)")"
BIND="$(read_env_value OPENCLAW_GATEWAY_BIND lan)"
CONFIG_FILE="$CONFIG_DIR/openclaw.json"

mkdir -p "$CONFIG_DIR" "$WORKSPACE_DIR"
chown -R 1000:1000 "$CONFIG_DIR"
chown 1000:1000 "$WORKSPACE_DIR"

if [ ! -s "$CONFIG_FILE" ]; then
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

  echo "==> Initialize missing OpenClaw configuration"
  "${COMPOSE_CMD[@]}" run --rm "$SERVICE_NAME" \
    node dist/index.js onboard --mode local --no-install-daemon --non-interactive --accept-risk --auth-choice skip --skip-health
  "${COMPOSE_CMD[@]}" run --rm "$SERVICE_NAME" \
    node dist/index.js config set gateway.mode local
  "${COMPOSE_CMD[@]}" run --rm "$SERVICE_NAME" \
    node dist/index.js config set gateway.bind "$BIND"

  if grep -q "DOCKER_SOCK_PATH" "$COMPOSE_FILE"; then
    "${COMPOSE_CMD[@]}" run --rm "$SERVICE_NAME" \
      node dist/index.js config set agents.defaults.sandbox.mode non-main
    "${COMPOSE_CMD[@]}" run --rm "$SERVICE_NAME" \
      node dist/index.js config set agents.defaults.sandbox.scope agent
    "${COMPOSE_CMD[@]}" run --rm "$SERVICE_NAME" \
      node dist/index.js config set agents.defaults.sandbox.workspaceAccess none
  fi
fi
