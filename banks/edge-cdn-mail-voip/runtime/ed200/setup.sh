#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/bus.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-bu | edge-cdn-mail-voip/ed200)
hostname: old_relay_target
service: http://127.0.0.1:8813
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
