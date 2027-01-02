#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s028: Block Insecure TFTP (69/udp) via UFW
mkdir -p /etc/ufw
