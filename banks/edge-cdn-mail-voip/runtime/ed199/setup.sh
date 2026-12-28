#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/boot.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-bo | edge-cdn-mail-voip/ed199)
hostname: LEGACY_DRIFT_ED199
service: http://127.0.0.1:8812
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
