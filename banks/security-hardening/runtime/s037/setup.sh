#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s037: Block Insecure Oracle (1521/tcp) via UFW
mkdir -p /etc/ufw
