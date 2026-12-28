#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/meta.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-me | edge-cdn-mail-voip/ed248)
hostname: LEGACY_DRIFT_ED248
service: http://127.0.0.1:8861
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
