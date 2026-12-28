#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/cart.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ca | edge-cdn-mail-voip/ed203)
hostname: LEGACY_DRIFT_ED203
service: http://127.0.0.1:8816
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
