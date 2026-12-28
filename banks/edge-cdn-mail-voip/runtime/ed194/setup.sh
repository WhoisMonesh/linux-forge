#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/auto.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-au | edge-cdn-mail-voip/ed194)
hostname: LEGACY_DRIFT_ED194
service: http://127.0.0.1:8807
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
