#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/app.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ap | edge-cdn-mail-voip/ed191)
hostname: LEGACY_DRIFT_ED191
service: http://127.0.0.1:8804
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
