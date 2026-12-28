#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/evt.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ev | edge-cdn-mail-voip/ed219)
hostname: LEGACY_DRIFT_ED219
service: http://127.0.0.1:8832
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
