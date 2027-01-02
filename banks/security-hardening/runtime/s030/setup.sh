#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s030: Block Insecure MSRPC (135/tcp) via UFW
mkdir -p /etc/ufw
