#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/gw.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-gw | edge-cdn-mail-voip/ed232)
hostname: LEGACY_DRIFT_ED232
service: http://127.0.0.1:8845
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
