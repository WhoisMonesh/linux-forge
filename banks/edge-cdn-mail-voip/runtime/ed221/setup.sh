#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/fed.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-fe | edge-cdn-mail-voip/ed221)
hostname: old_relay_target
service: http://127.0.0.1:8834
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
