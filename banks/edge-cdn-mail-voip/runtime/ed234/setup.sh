#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/hook.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ho | edge-cdn-mail-voip/ed234)
hostname: old_relay_target
service: http://127.0.0.1:8847
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
