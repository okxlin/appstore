#!/usr/bin/env bash
set -euo pipefail

# The container runs as 10001:10001, and a folder that Docker makes belongs to root.
cd "$(dirname "${BASH_SOURCE[0]}")/.."
mkdir -p data
chown -R 10001:10001 data
