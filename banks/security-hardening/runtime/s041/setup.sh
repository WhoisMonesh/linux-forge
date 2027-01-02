#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s041: Block Insecure RDP (3389/tcp) via UFW
mkdir -p /etc/ufw
