#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/acct.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ac | edge-cdn-mail-voip/ed187)
hostname: old_relay_target
service: http://127.0.0.1:8800
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
