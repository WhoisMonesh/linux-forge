#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/bill.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-bi | edge-cdn-mail-voip/ed197)
hostname: old_relay_target
service: http://127.0.0.1:8810
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
