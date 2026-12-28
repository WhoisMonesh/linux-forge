#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/log.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-lo | edge-cdn-mail-voip/ed244)
hostname: LEGACY_DRIFT_ED244
service: http://127.0.0.1:8857
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
