#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/core.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-co | edge-cdn-mail-voip/ed210)
hostname: LEGACY_DRIFT_ED210
service: http://127.0.0.1:8823
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
