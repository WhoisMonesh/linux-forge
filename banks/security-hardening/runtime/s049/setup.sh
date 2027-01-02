#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s049: Block Insecure Unauth MongoDB (27017/tcp) via UFW
mkdir -p /etc/ufw
