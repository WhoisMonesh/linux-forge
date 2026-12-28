#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/geo.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ge | edge-cdn-mail-voip/ed228)
hostname: LEGACY_DRIFT_ED228
service: http://127.0.0.1:8841
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
