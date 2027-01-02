#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s043: Block Insecure VNC (5900/tcp) via UFW
mkdir -p /etc/ufw
