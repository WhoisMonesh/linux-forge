#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/img.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-im | edge-cdn-mail-voip/ed238)
hostname: LEGACY_DRIFT_ED238
service: http://127.0.0.1:8851
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
