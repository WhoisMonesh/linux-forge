#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s036: Block Insecure MSSQL (1433/tcp) via UFW
mkdir -p /etc/ufw
