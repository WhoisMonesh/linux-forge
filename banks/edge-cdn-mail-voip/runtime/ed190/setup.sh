#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/api.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ap | edge-cdn-mail-voip/ed190)
hostname: LEGACY_DRIFT_ED190
service: http://127.0.0.1:8803
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
