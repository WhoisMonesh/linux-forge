#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/blob.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-bl | edge-cdn-mail-voip/ed198)
hostname: LEGACY_DRIFT_ED198
service: http://127.0.0.1:8811
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
