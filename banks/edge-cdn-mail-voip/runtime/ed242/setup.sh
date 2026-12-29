#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/key.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ke | edge-cdn-mail-voip/ed242)
hostname: old_relay_target
service: http://127.0.0.1:8855
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
