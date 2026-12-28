#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/form.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-fo | edge-cdn-mail-voip/ed226)
hostname: LEGACY_DRIFT_ED226
service: http://127.0.0.1:8839
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
