#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s045: Block Insecure Unauth Redis (6379/tcp) via UFW
mkdir -p /etc/ufw
