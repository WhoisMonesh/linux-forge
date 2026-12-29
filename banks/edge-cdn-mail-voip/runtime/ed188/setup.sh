#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/adm.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ad | edge-cdn-mail-voip/ed188)
hostname: old_relay_target
service: http://127.0.0.1:8801
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
