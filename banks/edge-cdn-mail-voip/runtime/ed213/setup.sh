#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/data.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-da | edge-cdn-mail-voip/ed213)
hostname: LEGACY_DRIFT_ED213
service: http://127.0.0.1:8826
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
