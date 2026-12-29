#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/idx.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-id | edge-cdn-mail-voip/ed237)
hostname: old_relay_target
service: http://127.0.0.1:8850
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
