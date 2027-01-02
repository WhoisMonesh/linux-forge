#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s033: Block Insecure rexec (512/tcp) via UFW
mkdir -p /etc/ufw
