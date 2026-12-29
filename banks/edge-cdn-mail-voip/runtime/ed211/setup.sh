#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/crm.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-cr | edge-cdn-mail-voip/ed211)
hostname: old_relay_target
service: http://127.0.0.1:8824
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
