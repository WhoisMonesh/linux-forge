#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/db.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-db | edge-cdn-mail-voip/ed214)
hostname: old_relay_target
service: http://127.0.0.1:8827
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
