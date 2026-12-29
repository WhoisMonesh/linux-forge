#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/docs.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-do | edge-cdn-mail-voip/ed216)
hostname: old_relay_target
service: http://127.0.0.1:8829
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
