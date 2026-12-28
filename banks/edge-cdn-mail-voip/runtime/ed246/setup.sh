#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/map.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ma | edge-cdn-mail-voip/ed246)
hostname: LEGACY_DRIFT_ED246
service: http://127.0.0.1:8859
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
