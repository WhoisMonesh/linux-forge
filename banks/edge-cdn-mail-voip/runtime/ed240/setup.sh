#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/inv.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-in | edge-cdn-mail-voip/ed240)
hostname: old_relay_target
service: http://127.0.0.1:8853
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
