#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s029: Block Insecure RPCBind (111/tcp) via UFW
mkdir -p /etc/ufw
