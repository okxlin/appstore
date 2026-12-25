#!/bin/bash
set -e

mkdir -p ./data/files ./data/mysql
chown -R 10001:10001 ./data/files || true
