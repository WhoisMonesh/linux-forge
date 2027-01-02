#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s050: Block Insecure Mongo Web (28017/tcp) via UFW
mkdir -p /etc/ufw
