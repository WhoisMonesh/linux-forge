#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s031: Block Insecure NetBIOS (139/tcp) via UFW
mkdir -p /etc/ufw
