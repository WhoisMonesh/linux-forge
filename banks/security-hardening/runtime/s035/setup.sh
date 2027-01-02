#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s035: Block Insecure rsh (514/tcp) via UFW
mkdir -p /etc/ufw
