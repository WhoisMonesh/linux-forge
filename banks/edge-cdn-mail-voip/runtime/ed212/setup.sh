#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/cron.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-cr | edge-cdn-mail-voip/ed212)
hostname: LEGACY_DRIFT_ED212
service: http://127.0.0.1:8825
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
