#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/fw.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-fw | edge-cdn-mail-voip/ed227)
hostname: LEGACY_DRIFT_ED227
service: http://127.0.0.1:8840
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
