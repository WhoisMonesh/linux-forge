#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/exp.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ex | edge-cdn-mail-voip/ed220)
hostname: LEGACY_DRIFT_ED220
service: http://127.0.0.1:8833
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
