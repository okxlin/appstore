#!/bin/bash
set -eu
export LC_ALL=C

fail() { printf '%s\n' "$1" >&2; exit 1; }
APP_ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
ENV_FILE="$APP_ROOT/.env"
COMPOSE_FILE="$APP_ROOT/docker-compose.yml"
for file in "$ENV_FILE" "$COMPOSE_FILE"; do
    [[ -f "$file" && ! -L "$file" ]] || fail 'Expected a regular, non-symlink app configuration file.'
done

password=''
ipv6=true
password_seen=0
ipv6_seen=0
while IFS= read -r line || [[ -n "$line" ]]; do
    [[ "$line" == *=* ]] || continue
    key=${line%%=*}
    key=${key#"${key%%[![:space:]]*}"}
    key=${key%"${key##*[![:space:]]}"}
    [[ ! "$key" =~ ^export[[:space:]]+(WGREST_PASSWORD|WGREST_IPV6)$ ]] || fail 'Unsupported app configuration key syntax.'
    case "$key" in
        WGREST_PASSWORD)
            [[ "$password_seen" == 0 ]] || fail 'Duplicate WGREST_PASSWORD configuration.'
            password_seen=1
            ;;
        WGREST_IPV6)
            [[ "$ipv6_seen" == 0 ]] || fail 'Duplicate WGREST_IPV6 configuration.'
            ipv6_seen=1
            ;;
        *) continue ;;
    esac
    value=${line#*=}
    if [[ "${value:0:1}" == '"' || "${value:0:1}" == "'" ]]; then
        [[ "${#value}" -ge 2 && "${value:0:1}" == "${value: -1}" ]] || fail 'Unsupported app configuration quoting.'
        value=${value:1:-1}
    fi
    case "$key" in
        WGREST_PASSWORD) password=$value ;;
        WGREST_IPV6) ipv6=$value ;;
    esac
done < "$ENV_FILE"
[[ "$password_seen" == 1 && "${#password}" -ge 12 && "${#password}" -le 128 ]] || fail 'Initial password must contain 12 to 128 ASCII characters.'
[[ "$password" =~ ^[A-Za-z0-9][A-Za-z0-9.%@!~_-]*[A-Za-z0-9]$ ]] || fail 'Initial password has unsupported characters.'
[[ "$ipv6" == true || "$ipv6" == false ]] || fail 'WGREST_IPV6 must be true or false.'
unset password value line

temporary=''
trap '[[ -z "$temporary" ]] || rm -f -- "$temporary"' EXIT
if [[ "$ipv6" == false ]]; then
    temporary=$(mktemp "$APP_ROOT/.docker-compose.XXXXXX")
    awk '
        /^[[:space:]]*net\.ipv4\.ip_forward:[[:space:]]*"1"[[:space:]]*$/ { ipv4++ }
        /^[[:space:]]*net\.ipv6\.conf\.all\.disable_ipv6:/ {
            disabled++
            if ($0 !~ /^[[:space:]]*net\.ipv6\.conf\.all\.disable_ipv6:[[:space:]]*"0"[[:space:]]*$/) bad=1
            next
        }
        /^[[:space:]]*net\.ipv6\.conf\.all\.forwarding:/ {
            forwarded++
            if ($0 !~ /^[[:space:]]*net\.ipv6\.conf\.all\.forwarding:[[:space:]]*"1"[[:space:]]*$/) bad=1
            next
        }
        { print }
        END { if (bad || ipv4 != 1 || !((disabled == 1 && forwarded == 1) || (disabled == 0 && forwarded == 0))) exit 1 }
    ' "$COMPOSE_FILE" > "$temporary" || fail 'Unexpected WireGuard sysctl configuration.'
    chmod --reference="$COMPOSE_FILE" "$temporary"
fi
for file in "$ENV_FILE" "$COMPOSE_FILE"; do
    [[ -f "$file" && ! -L "$file" ]] || fail 'App configuration changed during initialization.'
done
chmod 600 -- "$ENV_FILE"
if [[ -n "$temporary" ]]; then
    mv -- "$temporary" "$COMPOSE_FILE"
    temporary=''
fi
