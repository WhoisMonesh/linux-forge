#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/cdn.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-cd | edge-cdn-mail-voip/ed204)
hostname: old_relay_target
service: http://127.0.0.1:8817
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
