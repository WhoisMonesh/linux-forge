#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s027: Block Insecure Telnet (23/tcp) via UFW
mkdir -p /etc/ufw
