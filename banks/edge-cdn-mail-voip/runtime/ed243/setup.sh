#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/kiosk.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ki | edge-cdn-mail-voip/ed243)
hostname: LEGACY_DRIFT_ED243
service: http://127.0.0.1:8856
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
