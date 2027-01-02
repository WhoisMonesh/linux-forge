#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s034: Block Insecure rlogin (513/tcp) via UFW
mkdir -p /etc/ufw
