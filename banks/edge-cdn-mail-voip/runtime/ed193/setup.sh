#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/auth.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-au | edge-cdn-mail-voip/ed193)
hostname: LEGACY_DRIFT_ED193
service: http://127.0.0.1:8806
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
