#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/cli.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-cl | edge-cdn-mail-voip/ed208)
hostname: old_relay_target
service: http://127.0.0.1:8821
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
