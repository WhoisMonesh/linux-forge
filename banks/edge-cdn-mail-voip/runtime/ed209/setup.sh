#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/cms.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-cm | edge-cdn-mail-voip/ed209)
hostname: old_relay_target
service: http://127.0.0.1:8822
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
