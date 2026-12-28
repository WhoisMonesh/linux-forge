#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/cert.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ce | edge-cdn-mail-voip/ed205)
hostname: LEGACY_DRIFT_ED205
service: http://127.0.0.1:8818
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
