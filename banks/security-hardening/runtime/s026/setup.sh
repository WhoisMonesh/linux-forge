#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s026: Block Insecure FTP (21/tcp) via UFW
mkdir -p /etc/ufw
