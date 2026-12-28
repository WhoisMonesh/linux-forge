#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/mesh.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-me | edge-cdn-mail-voip/ed247)
hostname: LEGACY_DRIFT_ED247
service: http://127.0.0.1:8860
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
