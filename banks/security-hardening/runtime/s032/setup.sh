#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s032: Block Insecure SMB (445/tcp) via UFW
mkdir -p /etc/ufw
