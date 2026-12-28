#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/batch.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ba | edge-cdn-mail-voip/ed196)
hostname: LEGACY_DRIFT_ED196
service: http://127.0.0.1:8809
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
