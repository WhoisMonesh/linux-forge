#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s040: Block Insecure External MySQL (3306/tcp) via UFW
mkdir -p /etc/ufw
