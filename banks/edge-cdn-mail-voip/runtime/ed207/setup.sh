#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/ci.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ci | edge-cdn-mail-voip/ed207)
hostname: LEGACY_DRIFT_ED207
service: http://127.0.0.1:8820
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
