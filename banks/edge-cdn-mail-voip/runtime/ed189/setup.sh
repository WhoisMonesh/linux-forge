#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/alert.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-al | edge-cdn-mail-voip/ed189)
hostname: LEGACY_DRIFT_ED189
service: http://127.0.0.1:8802
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
