#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s048: Block Insecure Memcached (11211/tcp) via UFW
mkdir -p /etc/ufw
