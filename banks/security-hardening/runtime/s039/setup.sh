#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s039: Block Insecure Unencrypted Docker API (2375/tcp) via UFW
mkdir -p /etc/ufw
