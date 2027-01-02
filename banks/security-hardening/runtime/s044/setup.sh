#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s044: Block Insecure WinRM HTTP (5985/tcp) via UFW
mkdir -p /etc/ufw
