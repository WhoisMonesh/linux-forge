#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/hr.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-hr | edge-cdn-mail-voip/ed235)
hostname: LEGACY_DRIFT_ED235
service: http://127.0.0.1:8848
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
