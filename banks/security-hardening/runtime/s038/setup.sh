#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s038: Block Insecure NFS (2049/tcp) via UFW
mkdir -p /etc/ufw
