#!/usr/bin/env bash
set -euo pipefail
# Greenfield firewall/hardening setup for s047: Block Insecure Public Kubelet (10250/tcp) via UFW
mkdir -p /etc/ufw
