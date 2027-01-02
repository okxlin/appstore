#!/bin/bash
set -euo pipefail

# 1Panel may render the target Compose file with the old .env before this hook.
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd -P)"
ENV_FILE="$ROOT_DIR/.env"

if [[ -f "$ENV_FILE" ]]; then
  if [[ -L "$ENV_FILE" ]]; then
    echo "Refusing to migrate a symbolic-link .env file" >&2
    exit 1
  fi

  read_env_value() {
    local key="$1"
    local value
    value="$(sed -n "s/^${key}=//p" "$ENV_FILE" | tail -n 1)"
    case "$value" in
      \"*) value="${value#\"}"; value="${value%\"}" ;;
      \'*) value="${value#\'}"; value="${value%\'}" ;;
    esac
    printf '%s\n' "$value"
  }

  legacy_port="$(read_env_value OPENCLAW_BRIDGE_PORT)"
  current_port="$(read_env_value PANEL_APP_PORT_BRIDGE)"
  if [[ -n "$legacy_port" ]]; then
    if [[ ! "$legacy_port" =~ ^[0-9]{1,5}$ ]]; then
      echo "Legacy OPENCLAW_BRIDGE_PORT must be a numeric port; refusing to replace it" >&2
      exit 1
    fi
    legacy_port_number=$((10#$legacy_port))
    if (( legacy_port_number < 1 || legacy_port_number > 65535 )); then
      echo "Legacy OPENCLAW_BRIDGE_PORT is outside the valid port range" >&2
      exit 1
    fi

    if [[ -n "$current_port" && "$current_port" != 18790 && "$current_port" != "$legacy_port" ]]; then
      echo "Preserving the existing PANEL_APP_PORT_BRIDGE value"
    elif [[ "$current_port" != "$legacy_port" ]]; then
      tmp_file="$(mktemp "$ROOT_DIR/.env.upgrade.XXXXXX")"
      cleanup() {
        if [[ -n "${tmp_file:-}" && -f "$tmp_file" ]]; then
          rm -f -- "$tmp_file"
        fi
      }
      trap cleanup EXIT

      awk -v port="$legacy_port_number" '
        BEGIN { replaced = 0 }
        /^PANEL_APP_PORT_BRIDGE=/ {
          if (!replaced) print "PANEL_APP_PORT_BRIDGE=" port
          replaced = 1
          next
        }
        { print }
        END {
          if (!replaced) print "PANEL_APP_PORT_BRIDGE=" port
        }
      ' "$ENV_FILE" > "$tmp_file"
      chmod --reference="$ENV_FILE" "$tmp_file"
      chown --reference="$ENV_FILE" "$tmp_file"
      mv -f -- "$tmp_file" "$ENV_FILE"
      tmp_file=""
      trap - EXIT
      echo "Migrated OPENCLAW_BRIDGE_PORT to PANEL_APP_PORT_BRIDGE while preserving the configured port"
    fi
  fi
fi

exec bash "$ROOT_DIR/scripts/init.sh"
