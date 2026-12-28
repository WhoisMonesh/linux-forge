#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/ing.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-in | edge-cdn-mail-voip/ed239)
hostname: LEGACY_DRIFT_ED239
service: http://127.0.0.1:8852
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
