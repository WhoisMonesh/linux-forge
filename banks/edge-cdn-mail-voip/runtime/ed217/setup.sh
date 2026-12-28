#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/edge.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ed | edge-cdn-mail-voip/ed217)
hostname: LEGACY_DRIFT_ED217
service: http://127.0.0.1:8830
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
