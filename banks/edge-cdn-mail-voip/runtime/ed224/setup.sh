#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/flag.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-fl | edge-cdn-mail-voip/ed224)
hostname: LEGACY_DRIFT_ED224
service: http://127.0.0.1:8837
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
