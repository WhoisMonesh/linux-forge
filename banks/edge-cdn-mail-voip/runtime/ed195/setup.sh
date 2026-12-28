#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/bak.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ba | edge-cdn-mail-voip/ed195)
hostname: LEGACY_DRIFT_ED195
service: http://127.0.0.1:8808
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
