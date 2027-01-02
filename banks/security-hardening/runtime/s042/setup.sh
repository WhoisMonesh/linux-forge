#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s042: Block Insecure Public Postgres (5432/tcp) via UFW
mkdir -p /etc/ufw
