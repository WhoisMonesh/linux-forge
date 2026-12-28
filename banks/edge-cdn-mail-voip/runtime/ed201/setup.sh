#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/cache.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ca | edge-cdn-mail-voip/ed201)
hostname: LEGACY_DRIFT_ED201
service: http://127.0.0.1:8814
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
