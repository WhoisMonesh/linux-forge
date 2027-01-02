#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s046: Block Insecure Unauth Elastic (9200/tcp) via UFW
mkdir -p /etc/ufw
