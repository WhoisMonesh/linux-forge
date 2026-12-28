#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/fin.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-fi | edge-cdn-mail-voip/ed223)
hostname: LEGACY_DRIFT_ED223
service: http://127.0.0.1:8836
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
