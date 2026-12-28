#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/etl.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-et | edge-cdn-mail-voip/ed218)
hostname: LEGACY_DRIFT_ED218
service: http://127.0.0.1:8831
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
