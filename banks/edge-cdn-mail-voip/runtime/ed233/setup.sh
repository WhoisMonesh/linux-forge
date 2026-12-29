#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/ha.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ha | edge-cdn-mail-voip/ed233)
hostname: old_relay_target
service: http://127.0.0.1:8846
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
